From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3: enable gettext on darwin
Date: Tue, 13 Oct 2026 03:33:02 +0000
Message-ID: <573472.patch.0de0c90b8ad9@nixpkgs.nixlore.dev>
In-Reply-To: <573472@nixpkgs.nixlore.dev>
References: <573472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573472/commits/0de0c90b8ad9c9caf324171308b35bacd22cb151
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glibc and musl provide gettext functions but libSystem on macOS does
not, so we have to add libintl.

Fixes #458783
---
 pkgs/development/interpreters/python/cpython/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 767b4f05a19e..82966f1b48c3 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -36,6 +36,7 @@
 
   # platform-specific dependencies
   bashNonInteractive,
+  gettext,
   windows,
 
   # optional dependencies
@@ -276,6 +277,10 @@ let
       xz
       zlib
     ]
+    # darwin libc does not provide gettext functions
+    ++ optionals (stdenv.hostPlatform.isDarwin && !withMinimalDeps) [
+      gettext
+    ]
     ++ optionals withLibxcrypt [
       libxcrypt
     ]
