From: "poach3r" <poacherGoneWild@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/widevine-cdm: init
Date: Sat, 22 Aug 2026 20:21:10 +0000
Message-ID: <555497.patch.d6012e552b22@nixpkgs.nixlore.dev>
In-Reply-To: <555497@nixpkgs.nixlore.dev>
References: <555497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555497/commits/d6012e552b22f481073d3a40d5f55b296d247292
X-GitHub-Login: poach3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a module that patches Chromium-family browsers with the Widevine
CDM.
---
 nixos/modules/module-list.nix           |  1 +
 nixos/modules/programs/widevine-cdm.nix | 58 +++++++++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 nixos/modules/programs/widevine-cdm.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3f6378485322..ff9cf0468ae5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -376,6 +376,7 @@
   ./programs/wayland/wayvnc.nix
   ./programs/weylus.nix
   ./programs/whois.nix
+  ./programs/widevine-cdm.nix
   ./programs/winbox.nix
   ./programs/wireshark.nix
   ./programs/wshowkeys.nix
diff --git a/nixos/modules/programs/widevine-cdm.nix b/nixos/modules/programs/widevine-cdm.nix
new file mode 100644
index 000000000000..ff0340f0aab1
--- /dev/null
+++ b/nixos/modules/programs/widevine-cdm.nix
@@ -0,0 +1,58 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.widevine-cdm;
+
+  # `chromium` and `ungoogled-chromium` are patched via their native
+  # `enableWideVine` flag. Every other fork is patched by copying the CDM next
+  # to its real executable
+  wrapBrowser =
+    browser:
+    let
+      pname = lib.getName browser;
+      binaryName = browser.meta.mainProgram or pname;
+    in
+    if pname == "chromium" || pname == "ungoogled-chromium" then
+      browser.override { enableWideVine = true; }
+    else
+      browser.overrideAttrs (old: {
+        postInstall = (old.postInstall or "") + ''
+          exe=$(find "$out" -type f -name '${lib.escapeShellArg binaryName}' -executable -not -path '*/bin/*' | head -n1)
+          if [ -n "$exe" ]; then
+            dir=$(dirname "$exe")
+          else
+            dir="$out"
+          fi
+          mkdir -p "$dir"
+          cp -a "${pkgs.widevine-cdm}/share/google/chrome/WidevineCdm" "$dir/WidevineCdm"
+        '';
+      });
+in
+{
+  options.programs.widevine-cdm = {
+    enable = lib.mkEnableOption "Widevine CDM support in Chromium-family browsers";
+
+    browsers = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      example = lib.literalExpression ''
+        [
+          pkgs.chromium
+          pkgs.ungoogled-chromium
+        ]
+      '';
+      description = ''
+        Chromium-family browsers to patch with the Widevine CDM.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = map wrapBrowser cfg.browsers;
+  };
+}
