From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix: backport security fixes up until 2026.5.6
Date: Tue, 29 Sep 2026 19:59:42 +0000
Message-ID: <568365.patch.5f1af8ce6357@nixpkgs.nixlore.dev>
In-Reply-To: <568365@nixpkgs.nixlore.dev>
References: <568365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568365/commits/5f1af8ce6357a4431e1cb2fec4ed8520d25309a9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pretix.eu/about/en/blog/20260929-release-2026-7-1/

Fixes:
CVE-2026-101266, CVE-2026-101267, CVE-2026-101268, CVE-2026-101269,
CVE-2026-101270, CVE-2026-10127
---
 pkgs/by-name/pr/pretix/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 4d2a62c6a76b..957dfd9c5110 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -3,6 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   fetchPypi,
+  fetchpatch,
   libredirect,
   nodejs,
   python3,
@@ -87,6 +88,37 @@ python.pkgs.buildPythonApplication rec {
     # Discover pretix.plugin entrypoints during build and add them into
     # INSTALLED_APPS, so that their static files are collected.
     ./plugin-build.patch
+
+    (fetchpatch {
+      name = "CVE-2026-101266.patch";
+      url = "https://github.com/pretix/pretix/commit/a86f6f295d1e02f8f228f00e0892b5c8d56c481e.patch";
+      hash = "sha256-bbQ/+Xq43nDABEuRy0RQojCS96l3+qjNdVeoD3c9+wc=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-101267.patch";
+      url = "https://github.com/pretix/pretix/commit/afe87dcda1a25a8bded9e21dc55e817d6f23ad24.patch";
+      hash = "sha256-6rMJ4uEca0yHbxk5l0Zs//try4b9TOYc+ge++baJnoA=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-101268.patch";
+      url = "https://github.com/pretix/pretix/commit/1b69eebbaa4cce7102c5e220fb1df47db34fa38b.patch";
+      hash = "sha256-f3KuKbGn236bli6Xli2c+EAqvx2eENknzDiZupbokIg=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-101270.patch";
+      url = "https://github.com/pretix/pretix/commit/9a989f2eefccf97bb894469dbbc1d5b0a64331b8.patch";
+      hash = "sha256-uDTvZ3i2l7agEgBv30KlkDUxPApgy9L/o21RoSUDfhA=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-101271.patch";
+      url = "https://github.com/pretix/pretix/commit/d5fe5b49df5ee08196be750467deda21917e2b50.patch";
+      hash = "sha256-2SwL3Ev+mznI7gl2WBdGs3CjUCcShc+yEPiUwxlKUYo=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-101269.patch";
+      url = "https://github.com/pretix/pretix/commit/abeb615d3d093093668ebaaa0966301640b3a88e.patch";
+      hash = "sha256-glYhBPL6pVKYlFDmEoPQrrO2L2SxMQOZ3A1Q20uFiew=";
+    })
   ];
 
   pythonRelaxDeps = [
