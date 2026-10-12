From: "Johan Larsson" <johan@jolars.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomat: enable support for darwin
Date: Mon, 12 Oct 2026 20:14:28 +0000
Message-ID: <573348.patch.2df70e1020f9@nixpkgs.nixlore.dev>
In-Reply-To: <573348@nixpkgs.nixlore.dev>
References: <573348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573348/commits/2df70e1020f98db9ca3ddbb3950a78cc2c14302b
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomat/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tomat/package.nix b/pkgs/by-name/to/tomat/package.nix
index 37b2c558fa16..df7a58dbd5f4 100644
--- a/pkgs/by-name/to/tomat/package.nix
+++ b/pkgs/by-name/to/tomat/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
@@ -25,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
   ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
   ];
 
@@ -34,6 +35,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=timer::tests::test_icon_path_creation"
     "--skip=timer::tests::test_notification_icon_config"
     "--skip=integration::"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Apple's plutil is unavailable in the Nix build sandbox.
+    "--skip=service::tests::launchd_service_is_a_valid_plist"
   ];
 
   postInstall = ''
@@ -52,6 +57,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jolars ];
     mainProgram = "tomat";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
