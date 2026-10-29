From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prisma-engines_6: fix forced system libraries
Date: Thu, 29 Oct 2026 21:23:56 +0000
Message-ID: <580687.patch.d6fe7bd8cb49@nixpkgs.nixlore.dev>
In-Reply-To: <580687@nixpkgs.nixlore.dev>
References: <580687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580687/commits/d6fe7bd8cb491d927a119d8364974278706a3bd3
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prisma-engines_6/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prisma-engines_6/package.nix b/pkgs/by-name/pr/prisma-engines_6/package.nix
index e6fe7957a221..bec7646a98f5 100644
--- a/pkgs/by-name/pr/prisma-engines_6/package.nix
+++ b/pkgs/by-name/pr/prisma-engines_6/package.nix
@@ -2,6 +2,8 @@
   fetchFromGitHub,
   lib,
   openssl,
+  zstd,
+  sqlite,
   pkg-config,
   rustPlatform,
   stdenv,
@@ -32,7 +34,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    zstd
+    sqlite
+  ];
 
   preBuild = ''
     export OPENSSL_DIR=${lib.getDev openssl}
