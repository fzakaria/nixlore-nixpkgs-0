From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] uutils-findutils: fix build
Date: Sun, 08 Nov 2026 17:02:25 +0000
Message-ID: <585005.patch.c60a3be5fec3@nixpkgs.nixlore.dev>
In-Reply-To: <585005@nixpkgs.nixlore.dev>
References: <585005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585005/commits/c60a3be5fec3e752b82d14e47e91e22addac8052
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-findutils/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uu/uutils-findutils/package.nix b/pkgs/by-name/uu/uutils-findutils/package.nix
index 6511f9d8b131..700fc620db5e 100644
--- a/pkgs/by-name/uu/uutils-findutils/package.nix
+++ b/pkgs/by-name/uu/uutils-findutils/package.nix
@@ -2,8 +2,10 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  nix-update-script,
+  pkg-config,
+  oniguruma,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,6 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-6M3kLNtvZ1nsCAkVJExQBWV72Bf9Kq5iei7SVpYsYio=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ oniguruma ];
+
   postInstall = ''
     rm $out/bin/testing-commandline
   '';
