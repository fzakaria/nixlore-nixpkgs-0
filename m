From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickjs-ng: remove unneeded flag
Date: Mon, 24 Nov 2025 19:14:42 +0000
Message-ID: <464658.patch.8b3f52a91f11@nixpkgs.nixlore.dev>
In-Reply-To: <464658@nixpkgs.nixlore.dev>
References: <464658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464658/commits/8b3f52a91f11c3a6053e356e8536ee8fd8d41564
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickjs-ng/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/qu/quickjs-ng/package.nix b/pkgs/by-name/qu/quickjs-ng/package.nix
index a96fd2804048..889c7d2b052b 100644
--- a/pkgs/by-name/qu/quickjs-ng/package.nix
+++ b/pkgs/by-name/qu/quickjs-ng/package.nix
@@ -36,12 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_STATIC_QJS_EXE" stdenv.hostPlatform.isStatic)
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-      "-Wno-error=stringop-overflow"
-    ]
-  );
-
   strictDeps = true;
 
   postBuild = ''
