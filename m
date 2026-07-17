From: =?utf-8?q?Ga=C3=ABl_James?= <gael.james@aisin-europe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isponsorblocktv: 2.6.1 -> 2.10.0
Date: Fri, 17 Jul 2026 17:50:32 +0000
Message-ID: <543006.patch.f90532cae4fd@nixpkgs.nixlore.dev>
In-Reply-To: <543006@nixpkgs.nixlore.dev>
References: <543006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543006/commits/f90532cae4fd234b97913b10a1d4fe5511eaf903
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isponsorblocktv/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/is/isponsorblocktv/package.nix b/pkgs/by-name/is/isponsorblocktv/package.nix
index ac2a8fbd573b..3f4fc03b94ec 100644
--- a/pkgs/by-name/is/isponsorblocktv/package.nix
+++ b/pkgs/by-name/is/isponsorblocktv/package.nix
@@ -1,30 +1,21 @@
 {
   fetchFromGitHub,
-  fetchpatch,
   lib,
   python3Packages,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "isponsorblocktv";
-  version = "2.6.1";
+  version = "2.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dmunozv04";
     repo = "iSponsorBlockTV";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AGjLehhGYz8FyojSFmSYKLCkHAExtpQiukQnTNt1YoY=";
+    hash = "sha256-DxSrvUT1Ga8XwbPTZxMY4ZUBL4Tnhy9ZD0iuT+8NweE=";
   };
 
-  patches = [
-    # Port iSponsorBlockTV to pyytlounge v3
-    (fetchpatch {
-      url = "https://github.com/ameertaweel/iSponsorBlockTV/commit/1809ca5a0d561bc9326a51e82118f290423ed3e6.patch";
-      hash = "sha256-v5YXfKUPTzpZPIkVSQF2VUe9EvclAH+kJyiiyUEe/HM=";
-    })
-  ];
-
   build-system = with python3Packages; [
     hatchling
     hatch-requirements-txt
@@ -34,6 +25,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     aiohttp
     appdirs
     async-cache
+    pychromecast
     pyytlounge
     rich-click
     rich
@@ -41,6 +33,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     textual-slider
     textual
     xmltodict
+    zeroconf
   ];
 
   # all dependencies are pinned to exact version numbers
