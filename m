From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] egui-pinentry: add pinentry symlink
Date: Thu, 12 Nov 2026 08:35:58 +0000
Message-ID: <587064.patch.00908a0a639e@nixpkgs.nixlore.dev>
In-Reply-To: <587064@nixpkgs.nixlore.dev>
References: <587064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587064/commits/00908a0a639e643186f4fa678c1e7f5f51a56cef
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinentry-egui/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pi/pinentry-egui/package.nix b/pkgs/by-name/pi/pinentry-egui/package.nix
index 916ff8448c73..16233258d191 100644
--- a/pkgs/by-name/pi/pinentry-egui/package.nix
+++ b/pkgs/by-name/pi/pinentry-egui/package.nix
@@ -18,18 +18,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pinentry-egui";
-  version = "0-unstable-2026-07-10";
+  version = "0.2.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dsociative";
     repo = "pinentry-egui";
-    rev = "c81bf237048f5b296488751467bb2975982d05af";
-    hash = "sha256-xUhPaXiysXbOctM3FO6WgafVPUOQ+9lP2d4U9PBxCvk=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-rQqJRhsZXQc7DlpzjAF+r/979bjx1vksPzpjHOYfbjU=";
   };
 
-  __structuredAttrs = true;
+  cargoHash = "sha256-UufCu0MIYEN0ezn7y4OSuutiYwkbiCfx0xAHWnMEm3A=";
 
-  cargoHash = "sha256-81W3NOQ6EOV3bMt7SYtg3AjAgmdHZ81gEtQkaOYVFIk=";
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
@@ -45,6 +47,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxrandr
   ];
 
+  postInstall = ''
+    # This is a requirement for gpg-agent and yubikey-agent.
+    ln -s $out/bin/pinentry-egui $out/bin/pinentry
+  '';
+
   postFixup = ''
     patchelf $out/bin/pinentry-egui \
       --add-rpath ${
