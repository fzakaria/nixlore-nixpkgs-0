From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuspell: 5.1.6 -> 5.1.7
Date: Thu, 27 Nov 2025 21:22:06 +0000
Message-ID: <465742.patch.db0939f55c18@nixpkgs.nixlore.dev>
In-Reply-To: <465742@nixpkgs.nixlore.dev>
References: <465742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465742/commits/db0939f55c185b56f11c3644487d790ac8dd9aee
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/nuspell/nuspell/releases/tag/v5.1.7
---
 pkgs/by-name/nu/nuspell/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/nuspell/package.nix b/pkgs/by-name/nu/nuspell/package.nix
index bff48444c8b8..b21bc87e06ec 100644
--- a/pkgs/by-name/nu/nuspell/package.nix
+++ b/pkgs/by-name/nu/nuspell/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   cmake,
   ctestCheckHook,
+  doxygen,
   buildPackages,
   pkg-config,
   icu,
@@ -15,17 +16,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nuspell";
-  version = "5.1.6";
+  version = "5.1.7";
 
   src = fetchFromGitHub {
     owner = "nuspell";
     repo = "nuspell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U/lHSxpKsBnamf4ikE2aIjEPSU5fxjtuSmhZR0jxMAI=";
+    hash = "sha256-CAyM3bzIP0aYNEu94I7I1qlglPx9HJSnEkgEfjNGfvc=";
   };
 
   nativeBuildInputs = [
     cmake
+    doxygen
     pkg-config
   ]
   ++ lib.optional enableManpages buildPackages.pandoc;
