From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/onlyoffice: add simple test
Date: Sun, 16 Nov 2025 02:00:50 +0000
Message-ID: <462114.patch.f08e8b3ee980@nixpkgs.nixlore.dev>
In-Reply-To: <462114@nixpkgs.nixlore.dev>
References: <462114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462114/commits/f08e8b3ee9807ca6f59bf52aab03d731cf0d92d3
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/onlyoffice.nix                    | 30 +++++++++++++++++++
 .../on/onlyoffice-documentserver/package.nix  |  2 ++
 3 files changed, 33 insertions(+)
 create mode 100644 nixos/tests/onlyoffice.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3ebcadf90136..ac16eaf315a7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1139,6 +1139,7 @@ in
   ombi = runTest ./ombi.nix;
   omnom = runTest ./omnom;
   oncall = runTest ./web-apps/oncall.nix;
+  onlyoffice = runTest ./onlyoffice.nix;
   open-web-calendar = runTest ./web-apps/open-web-calendar.nix;
   open-webui = runTest ./open-webui.nix;
   openarena = runTest ./openarena.nix;
diff --git a/nixos/tests/onlyoffice.nix b/nixos/tests/onlyoffice.nix
new file mode 100644
index 000000000000..bf0960671247
--- /dev/null
+++ b/nixos/tests/onlyoffice.nix
@@ -0,0 +1,30 @@
+let
+  port = 8000;
+in
+{
+  name = "onlyoffice";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.onlyoffice = {
+        enable = true;
+        inherit port;
+        hostname = "office.example.com";
+        securityNonceFile = "${pkgs.writeText "nixos-test-onlyoffice-nonce.conf" ''
+          set $secure_link_secret "nixostest";
+        ''}";
+      };
+
+      networking.hosts = {
+        "::1" = [ "office.example.com" ];
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("onlyoffice-docservice.service")
+    machine.wait_for_unit("onlyoffice-converter.service")
+    machine.wait_for_open_port(${builtins.toString port})
+    machine.succeed("curl --fail http://office.example.com/healthcheck")
+  '';
+}
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
index 2f36aeebf101..fda9ba6fa8b4 100644
--- a/pkgs/by-name/on/onlyoffice-documentserver/package.nix
+++ b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
@@ -10,6 +10,7 @@
   liberation_ttf_v1,
   writeScript,
   xorg,
+  nixosTests,
 }:
 
 let
@@ -72,6 +73,7 @@ let
     dontStrip = true;
 
     passthru = {
+      tests = nixosTests.onlyoffice;
       fhs = buildFHSEnv {
         name = "onlyoffice-wrapper";
 
