From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scrounge-ntfs: fix build
Date: Thu, 28 Aug 2025 00:46:05 +0000
Message-ID: <437735.patch.c9ffcb161e86@nixpkgs.nixlore.dev>
In-Reply-To: <437735@nixpkgs.nixlore.dev>
References: <437735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437735/commits/c9ffcb161e8668e40347df7d6a1d4a67bad9e631
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scrounge-ntfs/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sc/scrounge-ntfs/package.nix b/pkgs/by-name/sc/scrounge-ntfs/package.nix
index 25523e6d971d..0a3b9d094493 100644
--- a/pkgs/by-name/sc/scrounge-ntfs/package.nix
+++ b/pkgs/by-name/sc/scrounge-ntfs/package.nix
@@ -13,6 +13,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-HYrMIMTRPmgAac/vaZ1jaUFchyAl5B0quxgHH0DHJ84=";
   };
 
+  env.NIX_CFLAGS_COMPILE = "-D_FILE_OFFSET_BITS=64";
+
+  postPatch = ''
+    substituteInPlace src/{list,ntfsx,scrounge}.c \
+      --replace-fail "lseek64" "lseek"
+  '';
+
   patches = [
     ./darwin.diff
   ];
