From: "Andreas Wendleder" <andreas.wendleder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magic-vlsi: 8.3.628 -> 8.3.629
Date: Sat, 28 Mar 2026 10:30:32 +0000
Message-ID: <504337.patch.6d5b969281cc@nixpkgs.nixlore.dev>
In-Reply-To: <504337@nixpkgs.nixlore.dev>
References: <504337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504337/commits/6d5b969281cc0f268e4f9d080a822b6a1f3f91db
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove upstreamed patches:
  - fix-buffer-overflow-runstats.patch
  - fix_txinput_termbits.patch
---
 pkgs/by-name/ma/magic-vlsi/package.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
index 81db3ab0532c..aa2989a8d968 100644
--- a/pkgs/by-name/ma/magic-vlsi/package.nix
+++ b/pkgs/by-name/ma/magic-vlsi/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   gitMinimal,
   python3,
   m4,
@@ -20,32 +19,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "magic-vlsi";
-  version = "8.3.628";
+  version = "8.3.629";
 
   src = fetchFromGitHub {
     owner = "RTimothyEdwards";
     repo = "magic";
     tag = finalAttrs.version;
-    hash = "sha256-Zs9M2UgN+tIty7/DwLKVLjrPZxfd0qpM90F9QjUI6wM=";
+    hash = "sha256-K/w2El2jkXN8qIa0kWvN8rCKWzjd8DcM3O6hb5UVQnw=";
     leaveDotGit = true;
   };
 
   hardeningDisable = [ "fortify" ];
 
-  patches = [
-    (fetchpatch {
-      name = "fix-buffer-overflow-runstats.patch";
-      url = "https://github.com/RTimothyEdwards/magic/commit/6a07bc172b4bdae8bc22f51905194cdd427912cc.patch";
-      hash = "sha256-QPVl+SfUWj51u/G+EjTCVQZdG7tTdOlEFN/hS7E1Ojg=";
-    })
-
-    (fetchpatch {
-      name = "fix_txinput_termbits.patch";
-      url = "https://github.com/RTimothyEdwards/magic/commit/790f0196d4fef21dc8a3f5646ccf87a531c4d6aa.patch";
-      hash = "sha256-zpmFT813USxX3PDpi6TGlWpWX4xfdirVrVtAlBtkSF0=";
-    })
-  ];
-
   nativeBuildInputs = [
     python3
     gitMinimal
