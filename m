From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.podcats: modernize
Date: Fri, 20 Mar 2026 18:15:48 +0000
Message-ID: <501694.patch.509366436f9d@nixpkgs.nixlore.dev>
In-Reply-To: <501694@nixpkgs.nixlore.dev>
References: <501694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501694/commits/509366436f9dc5acfb9c93a5d40256501e3cfd39
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- replace `rec` with `finalAttrs`
- sort inputs
- change repository owner to `jkbrzt` since the repository was
  redirecting
---
 .../python-modules/podcats/default.nix        | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/podcats/default.nix b/pkgs/development/python-modules/podcats/default.nix
index 64e9c11c9859..279723394fb8 100644
--- a/pkgs/development/python-modules/podcats/default.nix
+++ b/pkgs/development/python-modules/podcats/default.nix
@@ -1,23 +1,23 @@
 {
-  lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
   flask,
   humanize,
+  lib,
   mutagen,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "podcats";
   version = "0.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jakubroztocil";
+    owner = "jkbrzt";
     repo = "podcats";
-    tag = version;
-    sha256 = "sha256-1Jg9bR/3qMim3q5qVwUVbxeLNaXaCU6SplBUaRXeLpo=";
+    tag = finalAttrs.version;
+    hash = "sha256-1Jg9bR/3qMim3q5qVwUVbxeLNaXaCU6SplBUaRXeLpo=";
   };
 
   build-system = [ setuptools ];
@@ -28,11 +28,14 @@ buildPythonPackage rec {
     mutagen
   ];
 
+  pythonImportsCheck = [ "podcats" ];
+  doCheck = false;
+
   meta = {
-    description = "Application that generates RSS feeds for podcast episodes from local audio files";
+    description = "Generates RSS feeds for podcast episodes from local audio files";
     mainProgram = "podcats";
-    homepage = "https://github.com/jakubroztocil/podcats";
+    homepage = "https://github.com/jkbrzt/podcats";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ drawbu ];
   };
-}
+})
