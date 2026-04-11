From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miranda: use gcc14Stdenv to fix build
Date: Sat, 11 Apr 2026 23:13:22 +0000
Message-ID: <509118.patch.216b4cebaac4@nixpkgs.nixlore.dev>
In-Reply-To: <509118@nixpkgs.nixlore.dev>
References: <509118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509118/commits/216b4cebaac478647bddf667447406d2662e346b
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miranda/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/miranda/package.nix b/pkgs/by-name/mi/miranda/package.nix
index 5fbf4c84ad91..d24c654e22c8 100644
--- a/pkgs/by-name/mi/miranda/package.nix
+++ b/pkgs/by-name/mi/miranda/package.nix
@@ -1,10 +1,13 @@
 {
-  stdenv,
   lib,
   fetchzip,
   fetchpatch,
+  gcc14Stdenv,
 }:
 
+let
+  stdenv = gcc14Stdenv;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "miranda";
   version = "2.066";
