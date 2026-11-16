From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3: add withZlib flag
Date: Mon, 16 Nov 2026 08:24:29 +0000
Message-ID: <588926.patch.e8aadfeba3e9@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/e8aadfeba3e988148364111c3faed9039551e6c2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zlib is a dependency of pypaInstallHook and therefore required for
actually building most packages.
Offer a flag to allow enabling it independently of withMinimalDeps.
---
 pkgs/development/interpreters/python/cpython/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 81d7d51857f3..d2d2a0ed0dd4 100644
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
@@ -274,7 +275,6 @@ let
       libuuid
       ncurses
       xz
-      zlib
     ]
     ++ optionals withLibxcrypt [
       libxcrypt
@@ -291,6 +291,9 @@ let
     ++ optionals withExpat [
       expat
     ]
+    ++ optionals withZlib [
+      zlib
+    ]
     ++ optionals (withZstd && passthru.pythonAtLeast "3.14") [
       zstd
     ]
