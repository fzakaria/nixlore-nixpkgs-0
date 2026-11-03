From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3: add withZlib flag
Date: Tue, 03 Nov 2026 16:16:44 +0000
Message-ID: <582736.patch.17dd5bb84a5e@nixpkgs.nixlore.dev>
In-Reply-To: <582736@nixpkgs.nixlore.dev>
References: <582736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582736/commits/17dd5bb84a5e2bc774919d0ae3c4d69cf6a30428
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zlib is a dependency of pypaInstallHook and therefore required for
actually building most packages.
Offer a flag to allow enabling it independently of withMinimalDeps.
---
 pkgs/development/interpreters/python/cpython/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 81d7d51857f3..7a13070243cc 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -30,6 +30,7 @@
   withSqlite ? !withMinimalDeps,
   sqlite,
   xz,
+  withZlib ? !withMinimalDeps,
   zlib,
   withZstd ? !withMinimalDeps,
   zstd,
@@ -268,13 +269,15 @@ let
       ];
 
   buildInputs = lib.filter (p: p != null) (
-    optionals (!withMinimalDeps) [
+    optionals withZlib [
+      zlib
+    ]
+    ++ optionals (!withMinimalDeps) [
       bzip2
       libffi
       libuuid
       ncurses
       xz
-      zlib
     ]
     ++ optionals withLibxcrypt [
       libxcrypt
