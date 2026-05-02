From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python3Packages.trackpy: fix tests with numpy 2.5 and pandas 3
Date: Sat, 02 May 2026 12:15:59 +0000
Message-ID: <515858.patch.fec3a3b4a22c@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/fec3a3b4a22cca828cf500101dce2cd5f6cd45bc
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 .../development/python-modules/trackpy/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/trackpy/default.nix b/pkgs/development/python-modules/trackpy/default.nix
index 13031abcd538..a347519e102c 100644
--- a/pkgs/development/python-modules/trackpy/default.nix
+++ b/pkgs/development/python-modules/trackpy/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   setuptools,
   looseversion,
   matplotlib,
@@ -26,6 +27,19 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-3e+gHdn/4n8T78eA3Gjz1TdSI4Hd935U2pqd8wG+U0M=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "fix-complex-eigenvalues-numpy-2.5.patch";
+      url = "https://github.com/soft-matter/trackpy/commit/5c4b5731f2f4695ca31de75f649c8c63b4c01026.patch?full_index=1";
+      hash = "sha256-iMck90NNgNkf7t0Br/PoqnJ8beQIAO6srqhKxfZEeWw=";
+    })
+    (fetchpatch2 {
+      name = "fix-applymap-pandas-2.1.0.patch";
+      url = "https://github.com/soft-matter/trackpy/commit/3c406e9235d4b6293c45add84b45bd83cf18d5ca.patch?full_index=1";
+      hash = "sha256-E59fp296maCVEPctadJLtaCF0O2NJ3b5ztCJd4e7vH4=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
