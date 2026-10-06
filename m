From: "Jose Garcia" <501jag3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bleur: use libgit2 over vendored version
Date: Tue, 06 Oct 2026 23:30:51 +0000
Message-ID: <571105.patch.125c98586ede@nixpkgs.nixlore.dev>
In-Reply-To: <571105@nixpkgs.nixlore.dev>
References: <571105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571105/commits/125c98586ede2ba9cae5469a544765c4b3ba6a6b
X-GitHub-Login: Joseg313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bleur/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/bleur/package.nix b/pkgs/by-name/bl/bleur/package.nix
index 0192b7765e7a..ecf749b63e5b 100644
--- a/pkgs/by-name/bl/bleur/package.nix
+++ b/pkgs/by-name/bl/bleur/package.nix
@@ -4,6 +4,7 @@
   openssl,
   rustPlatform,
   fetchFromCodeberg,
+  libgit2,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bleur";
@@ -19,9 +20,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-edeegm0QeXqj0E46+BHcmJMU1Ewn6p9hi3WArDtyVnI=";
 
+  env.LIBGIT2_NO_VENDOR = 1;
+
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
-  strictDeps = true;
+  buildInputs = [
+    openssl
+    libgit2
+  ];
 
   meta = {
     description = "Template manager & buddy for bleur templates by Orzklv";
