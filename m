From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-fhs: support auto-discovery of google-chrome/chromium
Date: Wed, 19 Nov 2025 16:42:06 +0000
Message-ID: <463233.patch.7d433632a78b@nixpkgs.nixlore.dev>
In-Reply-To: <463233@nixpkgs.nixlore.dev>
References: <463233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463233/commits/7d433632a78b011ca7335e78a8263addb5505c1e
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity/package.nix | 26 +++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/by-name/an/antigravity/package.nix b/pkgs/by-name/an/antigravity/package.nix
index 6326a37f26ab..71a39df8384a 100644
--- a/pkgs/by-name/an/antigravity/package.nix
+++ b/pkgs/by-name/an/antigravity/package.nix
@@ -4,6 +4,9 @@
   callPackage,
   vscode-generic,
   fetchurl,
+  buildFHSEnv,
+  writeShellScript,
+  coreutils,
   commandLineArgs ? "",
   useVSCodeRipgrep ? stdenv.hostPlatform.isDarwin,
 }:
@@ -40,6 +43,29 @@ callPackage vscode-generic {
 
   sourceRoot = if hostPlatform.isDarwin then "Antigravity.app" else "Antigravity";
 
+  # When running inside an FHS environment, try linking Google Chrome or Chromium
+  # to the hardcoded Playwright search path: /opt/google/chrome/chrome
+  buildFHSEnv =
+    args:
+    buildFHSEnv (
+      args
+      // {
+        extraBuildCommands = (args.extraBuildCommands or "") + ''
+          mkdir -p "$out/opt/google/chrome"
+        '';
+        extraBwrapArgs = (args.extraBwrapArgs or [ ]) ++ [ "--tmpfs /opt/google/chrome" ];
+        runScript = writeShellScript "antigravity-wrapper" ''
+          for candidate in google-chrome-stable google-chrome chromium-browser chromium; do
+            if target=$(command -v "$candidate"); then
+              ${coreutils}/bin/ln -sf "$target" /opt/google/chrome/chrome
+              break
+            fi
+          done
+          exec ${args.runScript} "$@"
+        '';
+      }
+    );
+
   tests = { };
   updateScript = ./update.sh;
 
