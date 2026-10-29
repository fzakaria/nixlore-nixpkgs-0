From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prisma-engines_7: fix forced system libraries
Date: Thu, 29 Oct 2026 21:23:57 +0000
Message-ID: <580687.patch.0f94f6965ccd@nixpkgs.nixlore.dev>
In-Reply-To: <580687@nixpkgs.nixlore.dev>
References: <580687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580687/commits/0f94f6965ccde3a29ae36acc568c53908541527f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prisma-engines_7/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prisma-engines_7/package.nix b/pkgs/by-name/pr/prisma-engines_7/package.nix
index c3f9eaa6a3bc..3dcd37eed665 100644
--- a/pkgs/by-name/pr/prisma-engines_7/package.nix
+++ b/pkgs/by-name/pr/prisma-engines_7/package.nix
@@ -2,6 +2,8 @@
   fetchFromGitHub,
   lib,
   openssl,
+  zstd,
+  sqlite,
   pkg-config,
   rustPlatform,
 }:
@@ -27,7 +29,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    zstd
+    sqlite
+  ];
 
   preBuild = ''
     export OPENSSL_DIR=${lib.getDev openssl}
