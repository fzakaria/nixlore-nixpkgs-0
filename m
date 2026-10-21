From: "aki05162525" <akihiro05162525@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: fix build on darwin
Date: Wed, 21 Oct 2026 10:16:22 +0000
Message-ID: <576768.patch.960345223bf4@nixpkgs.nixlore.dev>
In-Reply-To: <576768@nixpkgs.nixlore.dev>
References: <576768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576768/commits/960345223bf4014b6325fd9f1fa2219146230360
X-GitHub-Login: aki05162525
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mise/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 8d4a298d7378..08f9dae1c78b 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -35,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-gkCta9qiXKUmUnp6FfLStE5IM6ax/nmjMzQ+SDNg77U=";
 
   nativeBuildInputs = [
+    cmake
     installShellFiles
     pkg-config
   ];
@@ -75,7 +76,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [
     cacert
-    cmake
     coreutils
     # gix spawns git-upload-pack by name in file:// clone tests.
     git
