From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eggnog-mapper: fix build on darwin
Date: Sun, 20 Sep 2026 20:47:28 +0000
Message-ID: <565338.patch.d9483d1f8a03@nixpkgs.nixlore.dev>
In-Reply-To: <565338@nixpkgs.nixlore.dev>
References: <565338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565338/commits/d9483d1f8a039727c55200862c09014c754c0ced
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eg/eggnog-mapper/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/eg/eggnog-mapper/package.nix b/pkgs/by-name/eg/eggnog-mapper/package.nix
index 704794daac0c..bf4a776fd426 100644
--- a/pkgs/by-name/eg/eggnog-mapper/package.nix
+++ b/pkgs/by-name/eg/eggnog-mapper/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch2,
   python3Packages,
+  stdenv,
   wget,
   zlib,
 }:
@@ -29,7 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     })
   ];
 
-  nativeBuildInputs = [
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook
   ];
 
