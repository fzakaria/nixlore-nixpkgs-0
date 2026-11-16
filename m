From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ulfius: fix build on `aarch64-darwin`
Date: Mon, 16 Nov 2026 08:14:04 +0000
Message-ID: <588923.patch.522ea82eb06d@nixpkgs.nixlore.dev>
In-Reply-To: <588923@nixpkgs.nixlore.dev>
References: <588923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588923/commits/522ea82eb06dcf96728ad74b002afe955cbf9f20
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ulfius/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ul/ulfius/package.nix b/pkgs/by-name/ul/ulfius/package.nix
index 6db5cbc75f7d..6be1c0baa540 100644
--- a/pkgs/by-name/ul/ulfius/package.nix
+++ b/pkgs/by-name/ul/ulfius/package.nix
@@ -40,8 +40,15 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
-  # Fix build w/ glibc-2.44
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+  env.NIX_CFLAGS_COMPILE = builtins.toString (
+    lib.optionals stdenv.cc.isGNU [
+      "-Wno-error=discarded-qualifiers"
+    ]
+    ++ lib.optionals stdenv.cc.isClang [
+      "-Wno-error=incompatible-pointer-types-discards-qualifiers"
+      "-Wno-error=attribute-warning"
+    ]
+  );
 
   propagatedBuildInputs = [
     libmicrohttpd
