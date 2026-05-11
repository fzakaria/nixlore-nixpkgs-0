From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.highdicom: backport series_time validation fix
Date: Mon, 11 May 2026 14:24:19 +0000
Message-ID: <519038.patch.4cbc234b10b5@nixpkgs.nixlore.dev>
In-Reply-To: <519038@nixpkgs.nixlore.dev>
References: <519038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519038/commits/4cbc234b10b56772b9fbc1b3d5335d01ef4d6011
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/highdicom/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/highdicom/default.nix b/pkgs/development/python-modules/highdicom/default.nix
index bc0d93d35fd1..08422adc1f49 100644
--- a/pkgs/development/python-modules/highdicom/default.nix
+++ b/pkgs/development/python-modules/highdicom/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   pytestCheckHook,
   numpy,
   pillow,
@@ -26,6 +27,14 @@ buildPythonPackage rec {
     hash = "sha256-Tfy7u5MVapRE24CZLFzTnYChnH9JJ9V7FuUhDoktBFc=";
   };
 
+  patches = [
+    # Fix time-of-day-dependent failure in series_time validation.
+    (fetchpatch2 {
+      url = "https://github.com/ImagingDataCommons/highdicom/commit/e9e3f2514a74b0d4be736cff222c934ef66d67ff.patch";
+      hash = "sha256-48dJAimxXYG0FQouquY5TLXi+3HarS8yx9HoLXiFymM=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
