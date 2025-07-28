From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjpeg: 2.5.2 -> 2.5.3
Date: Mon, 28 Jul 2025 05:54:54 +0000
Message-ID: <428996.patch.3377f3a242ff@nixpkgs.nixlore.dev>
In-Reply-To: <428996@nixpkgs.nixlore.dev>
References: <428996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428996/commits/3377f3a242fffc06ae016c84eefb9857c22d6e5d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://www.openjpeg.org/2024/12/09/OpenJPEG-2.5.3-released
---
 pkgs/by-name/op/openjpeg/package.nix | 26 +++++---------------------
 1 file changed, 5 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/op/openjpeg/package.nix b/pkgs/by-name/op/openjpeg/package.nix
index e747f18bc11d..e14c2d128dee 100644
--- a/pkgs/by-name/op/openjpeg/package.nix
+++ b/pkgs/by-name/op/openjpeg/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   libpng,
@@ -34,36 +33,21 @@ let
   test-data = fetchFromGitHub {
     owner = "uclouvain";
     repo = "openjpeg-data";
-    rev = "a428429db695fccfc6d698bd13b6937dffd9d005";
-    hash = "sha256-udUi7sPNQJ5uCIAM8SqMGee6vRj1QbF9pLjdpNTQE5k=";
+    rev = "39524bd3a601d90ed8e0177559400d23945f96a9";
+    hash = "sha256-ckZHCZV5UJicVUoi/mZDwvCJneXC3X+NA8Byp6GLE0w=";
   };
 in
 stdenv.mkDerivation rec {
   pname = "openjpeg";
-  version = "2.5.2";
+  version = "2.5.3";
 
   src = fetchFromGitHub {
     owner = "uclouvain";
     repo = "openjpeg";
     rev = "v${version}";
-    hash = "sha256-mQ9B3MJY2/bg0yY/7jUJrAXM6ozAHT5fmwES5Q1SGxw=";
+    hash = "sha256-ONPahcQ80e3ahYRQU+Tu8Z7ZTARjRlpXqPAYpUlX5sY=";
   };
 
-  patches = [
-    (fetchpatch {
-      # https://github.com/uclouvain/openjpeg/issues/1564
-      name = "CVE-2024-56826_ISSUE1564.patch";
-      url = "https://github.com/uclouvain/openjpeg/commit/e492644fbded4c820ca55b5e50e598d346e850e8.patch";
-      hash = "sha256-v+odu4/MXRA+RKOlPO+m/Xk66BMH6mOcEN4ScHn3VAo=";
-    })
-    (fetchpatch {
-      # https://github.com/uclouvain/openjpeg/issues/1563
-      name = "CVE-2024-56826_ISSUE1563.patch";
-      url = "https://github.com/uclouvain/openjpeg/commit/98592ee6d6904f1b48e8207238779b89a63befa2.patch";
-      hash = "sha256-1ScnEZAPuvclyRME5kbeo7dBMG31Njs5CaYC4sGyx08=";
-    })
-  ];
-
   outputs = [
     "out"
     "dev"
@@ -96,7 +80,7 @@ stdenv.mkDerivation rec {
     curl
     fcgi
   ]
-  ++ lib.optional (jpipLibSupport) jdk;
+  ++ lib.optional jpipLibSupport jdk;
 
   # tests did fail on powerpc64
   doCheck = !stdenv.hostPlatform.isPower64 && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
