From: "Letgamer" <alexstephan005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] username-anarchy: refactor
Date: Thu, 06 Nov 2025 14:01:35 +0000
Message-ID: <459153.patch.d1b09d862ba3@nixpkgs.nixlore.dev>
In-Reply-To: <459153@nixpkgs.nixlore.dev>
References: <459153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459153/commits/d1b09d862ba38606ec5917cc14723889e22d8819
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/username-anarchy/package.nix | 32 ++++++++++++--------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/us/username-anarchy/package.nix b/pkgs/by-name/us/username-anarchy/package.nix
index c93d50c6c04d..7ea9570b8d4d 100644
--- a/pkgs/by-name/us/username-anarchy/package.nix
+++ b/pkgs/by-name/us/username-anarchy/package.nix
@@ -3,38 +3,46 @@
   stdenv,
   fetchFromGitHub,
   ruby,
+  nix-update-script,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "username-anarchy";
   version = "0.6";
 
   src = fetchFromGitHub {
     owner = "urbanadventurer";
     repo = "username-anarchy";
-    tag = "v0.6";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-46hl1ynA/nc2R70VHhOqbux6B2hwiJWs/sf0ZRwNFf0=";
   };
 
   buildInputs = [ ruby ];
 
   preInstall = ''
-    mkdir -p $out/bin
-    install -Dm 555 format-plugins.rb $out/bin/
-    install -Dm 555 username-anarchy $out/bin/
-  '';
+    mkdir -p $out/bin $out/lib
+    install -Dm 555 format-plugins.rb $out/lib/
+    install -Dm 555 username-anarchy $out/lib/
 
-  postPatch = ''
-    # Add shebang line to make the script executable
-      sed -i -e '1i#!/usr/bin/env ruby' format-plugins.rb
+    ln -s $out/lib/username-anarchy $out/bin/username-anarchy
   '';
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
     homepage = "https://github.com/urbanadventurer/username-anarchy/";
     description = "Username generator tool for penetration testing";
+    changelog = "https://github.com/adityatelange/evil-winrm-py/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.akechishiro ];
+    maintainers = with lib.maintainers; [
+      akechishiro
+      letgamer
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "username-anarchy";
   };
-}
+})
