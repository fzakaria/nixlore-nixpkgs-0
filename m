From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/cockpit: add plugin system
Date: Fri, 28 Nov 2025 15:27:10 +0000
Message-ID: <465963.patch.f8ba1757c62d@nixpkgs.nixlore.dev>
In-Reply-To: <465963@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963/commits/f8ba1757c62df450eacf549740ed8fa5b45de973
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/cockpit.nix | 40 +++++++++--
 nixos/tests/cockpit.nix                       | 69 +++++++++++++++++++
 pkgs/by-name/co/cockpit/package.nix           |  6 +-
 3 files changed, 106 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
index 706574ca8296..8a7192f635eb 100644
--- a/nixos/modules/services/monitoring/cockpit.nix
+++ b/nixos/modules/services/monitoring/cockpit.nix
@@ -25,11 +25,24 @@ in
         default = [ "cockpit" ];
       };
 
+      plugins = lib.mkOption {
+        type = types.listOf types.package;
+        default = [ ];
+        description = ''
+          List of cockpit plugins.
+
+          This add the passthru.cockpitPath of the packages to the systemd cockpit service.
+        '';
+        example = lib.literalExpression ''
+          [
+            pkgs.cockpit-zfs
+          ]
+        '';
+      };
+
       allowed-origins = lib.mkOption {
         type = types.listOf types.str;
-
         default = [ ];
-
         description = ''
           List of allowed origins.
 
@@ -71,11 +84,6 @@ in
   };
 
   config = mkIf cfg.enable {
-    # expose cockpit-bridge system-wide
-    environment.systemPackages = [ cfg.package ];
-
-    # allow cockpit to find its plugins
-    environment.pathsToLink = [ "/share/cockpit" ];
 
     environment.etc = {
       # generate cockpit settings
@@ -90,6 +98,24 @@ in
         enable = cfg.showBanner;
         source = "/run/cockpit/issue";
       };
+
+      # Add plugins in discoverable folder
+      "cockpit/share/cockpit".source = "${
+        pkgs.buildEnv {
+          name = "cockpit-plugins";
+          paths = cfg.plugins ++ [ cfg.package ];
+          pathsToLink = [ "/share/cockpit" ];
+        }
+      }/share/cockpit";
+
+      # Add plugins dependencies
+      "cockpit/bin".source = "${
+        pkgs.buildEnv {
+          name = "cockpit-path";
+          paths = lib.concatMap (p: p.passthru.cockpitPath or [ ]) cfg.plugins;
+          pathsToLink = [ "/bin" ];
+        }
+      }/bin";
     };
 
     security.pam.services.cockpit = {
diff --git a/nixos/tests/cockpit.nix b/nixos/tests/cockpit.nix
index b05c4b4dc93d..6144450d3469 100644
--- a/nixos/tests/cockpit.nix
+++ b/nixos/tests/cockpit.nix
@@ -3,6 +3,63 @@
 let
   user = "alice"; # from ./common/user-account.nix
   password = "foobar"; # from ./common/user-account.nix
+
+  # A minimal Cockpit plugin that runs `hello` and displays the output
+  # This tests that the cockpitPath mechanism works correctly
+  helloPlugin =
+    pkgs.runCommand "cockpit-hello-test" { } ''
+      mkdir -p $out/share/cockpit/hello-test
+
+      cat > $out/share/cockpit/hello-test/manifest.json << 'EOF'
+      {
+        "name": "hello-test",
+        "menu": {
+          "index": {
+            "label": "Hello Test",
+            "order": 100
+          }
+        }
+      }
+      EOF
+
+      cat > $out/share/cockpit/hello-test/index.html << 'EOF'
+      <!DOCTYPE html>
+      <html>
+      <head>
+        <title>Hello Test</title>
+        <meta charset="utf-8">
+        <script src="../base1/cockpit.js"></script>
+      </head>
+      <body>
+        <h1>Hello Test Plugin</h1>
+        <div id="output">Loading...</div>
+        <script src="test.js"></script>
+      </body>
+      </html>
+      EOF
+
+      cat > $out/share/cockpit/hello-test/test.js << 'EOF'
+      (function() {
+        var output = document.getElementById("output");
+
+        if (typeof cockpit === "undefined") {
+          output.innerText = "FAILED: cockpit.js not loaded";
+          return;
+        }
+
+        cockpit.spawn(["hello"], { err: "message" })
+          .then(function(data) {
+            output.innerText = "SUCCESS: " + data;
+          })
+          .catch(function(error) {
+            output.innerText = "FAILED: " + (error ? error.message : "unknown error");
+          });
+      })();
+      EOF
+    ''
+    // {
+      passthru.cockpitPath = [ pkgs.hello ];
+    };
 in
 {
   name = "cockpit";
@@ -22,6 +79,7 @@ in
           enable = true;
           port = 7890;
           openFirewall = true;
+          plugins = [ helloPlugin ];
           allowed-origins = [
             "https://server:${toString config.services.cockpit.port}"
           ];
@@ -129,6 +187,17 @@ in
                   assert '/nonexistent' not in driver.page_source
                   assert len(driver.find_elements(By.CSS_SELECTOR, '#machine-reconnect')) == 0
 
+                  log("Checking plugin path")
+                  driver.get("https://server:7890/hello-test")
+                  sleep(2)
+                  for iframe in driver.find_elements(By.TAG_NAME, "iframe"):
+                      if "hello-test" in (iframe.get_attribute("src") or ""):
+                          driver.switch_to.frame(iframe)
+                          break
+                  text = driver.find_element(By.ID, "output").text
+                  sleep(1)
+                  assert "SUCCESS: Hello, world!" in text, f"Plugin failed: {text}"
+
                   driver.close()
                 '';
           in
diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
index 54dc46b58035..b7e58b076a6e 100644
--- a/pkgs/by-name/co/cockpit/package.nix
+++ b/pkgs/by-name/co/cockpit/package.nix
@@ -36,6 +36,7 @@
   sscg,
   systemd,
   udev,
+  util-linux,
   xmlto,
   # Enables lightweight NixOS branding, replacing the default Cockpit icons
   withBranding ? true,
@@ -167,7 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--enable-prefix-only=yes"
     "--disable-pcp" # TODO: figure out how to package its dependency
-    "--with-default-session-path=/run/wrappers/bin:/run/current-system/sw/bin"
+    "--with-default-session-path=${placeholder "out"}/bin:/etc/cockpit/bin:${util-linux}/bin:/run/wrappers/bin:/run/current-system/sw/bin"
     "--with-admin-group=root" # TODO: really? Maybe "wheel"?
   ];
 
@@ -191,7 +192,8 @@ stdenv.mkDerivation (finalAttrs: {
     for binary in $out/bin/cockpit-bridge $out/libexec/cockpit-askpass; do
       chmod +x $binary
       wrapProgram $binary \
-        --prefix PYTHONPATH : $out/${python3Packages.python.sitePackages}
+        --prefix PYTHONPATH : $out/${python3Packages.python.sitePackages} \
+        --prefix XDG_DATA_DIRS : /etc/cockpit/share # Cockpit apps will be stored at /etc/cockpit/share/cockpit/ (managed by Cockpit nixos service)
     done
 
     patchShebangs $out/share/cockpit/issue/update-issue
