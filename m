From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.peakrdl-regblock: cleanup
Date: Sun, 05 Jul 2026 21:23:01 +0000
Message-ID: <538786.patch.f2630aede95b@nixpkgs.nixlore.dev>
In-Reply-To: <538786@nixpkgs.nixlore.dev>
References: <538786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538786/commits/f2630aede95bef7855bd256d9c1e1e7d5d441a30
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove unused dependency and switch to finalAttrs-style package definition.
---
 .../python-modules/peakrdl-regblock/default.nix           | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/peakrdl-regblock/default.nix b/pkgs/development/python-modules/peakrdl-regblock/default.nix
index 040c768fc1db..bc83640a9a3d 100644
--- a/pkgs/development/python-modules/peakrdl-regblock/default.nix
+++ b/pkgs/development/python-modules/peakrdl-regblock/default.nix
@@ -4,13 +4,12 @@
   gitUpdater,
   jinja2,
   lib,
-  peakrdl,
   setuptools,
   setuptools-scm,
   systemrdl-compiler,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "peakrdl-regblock";
   version = "1.3.1";
 
@@ -19,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "SystemRDL";
     repo = "PeakRDL-regblock";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-UyDM8+hnZP5G9JqprBjVaL1kr5NyJXITaBVCfNEs2Cs=";
   };
 
@@ -30,7 +29,6 @@ buildPythonPackage rec {
 
   dependencies = [
     jinja2
-    peakrdl
     systemrdl-compiler
   ];
 
@@ -42,4 +40,4 @@ buildPythonPackage rec {
     license = lib.licenses.lgpl3;
     maintainers = [ lib.maintainers.jmbaur ];
   };
-}
+})
