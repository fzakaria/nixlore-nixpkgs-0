From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: fix build
Date: Wed, 25 Nov 2026 21:15:57 +0000
Message-ID: <593285.patch.9ec1f0323c5d@nixpkgs.nixlore.dev>
In-Reply-To: <593285@nixpkgs.nixlore.dev>
References: <593285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593285/commits/9ec1f0323c5d6020bac68a6cc5ab685e3120333b
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #592922
---
 pkgs/by-name/di/diffoscope/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index add26ed73411..1cbad9609c6a 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -23,6 +23,7 @@
   e2fsprogs,
   enableBloat ? true,
   enjarify,
+  fetchpatch,
   fetchurl,
   ffmpeg,
   file,
@@ -127,6 +128,11 @@ python.pkgs.buildPythonApplication rec {
 
   patches = [
     ./ignore_links.patch
+    (fetchpatch {
+      name = "Handle-GHC-snapshot-versions-correctly.patch";
+      url = "https://salsa.debian.org/reproducible-builds/diffoscope/-/commit/33826eb6d0cbc4bec0b6aa53b1d2f041fb54a51f.patch";
+      hash = "sha256-lqZLUq/U6/5qaRT1tkHS21qZ5m2Zv7waDZY9fwsMV1A=";
+    })
   ];
 
   postPatch = ''
