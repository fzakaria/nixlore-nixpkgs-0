From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oha: use system libs
Date: Sun, 08 Nov 2026 00:07:56 +0000
Message-ID: <584760.patch.b924179fad33@nixpkgs.nixlore.dev>
In-Reply-To: <584760@nixpkgs.nixlore.dev>
References: <584760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584760/commits/b924179fad338daf386d0f28176a003a53e29743
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oha/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oha/package.nix b/pkgs/by-name/oh/oha/package.nix
index 11e6f191e65c..64a14d2cf26d 100644
--- a/pkgs/by-name/oh/oha/package.nix
+++ b/pkgs/by-name/oh/oha/package.nix
@@ -8,6 +8,9 @@
   libredirect,
   pkg-config,
   openssl,
+  aws-lc,
+  sqlite,
+  zstd,
   rust-jemalloc-sys,
   versionCheckHook,
 }:
@@ -32,13 +35,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
     pkg-config
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
     openssl
+    aws-lc
+    sqlite
+    zstd
     rust-jemalloc-sys
   ];
 
