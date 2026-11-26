From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: fix build
Date: Thu, 26 Nov 2026 17:09:16 +0000
Message-ID: <593722.patch.5f89db9341b8@nixpkgs.nixlore.dev>
In-Reply-To: <593722@nixpkgs.nixlore.dev>
References: <593722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593722/commits/5f89db9341b8f72c83a3286a15ea5b89fdf5271e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #592922

(cherry picked from commit 9ec1f0323c5d6020bac68a6cc5ab685e3120333b)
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
