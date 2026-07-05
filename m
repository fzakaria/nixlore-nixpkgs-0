From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.peakrdl-rust: cleanup
Date: Sun, 05 Jul 2026 21:23:02 +0000
Message-ID: <538786.patch.62f48359cb62@nixpkgs.nixlore.dev>
In-Reply-To: <538786@nixpkgs.nixlore.dev>
References: <538786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538786/commits/62f48359cb62278fcf620eb8ab51e859a5fd498c
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove unused dependency and switch to finalAttrs-style package definition.
---
 pkgs/development/python-modules/peakrdl-rust/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/peakrdl-rust/default.nix b/pkgs/development/python-modules/peakrdl-rust/default.nix
index a13ed8a20b49..31e0d933844f 100644
--- a/pkgs/development/python-modules/peakrdl-rust/default.nix
+++ b/pkgs/development/python-modules/peakrdl-rust/default.nix
@@ -4,12 +4,11 @@
   fetchFromGitHub,
   jinja2,
   lib,
-  peakrdl,
   systemrdl-compiler,
   uv-build,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "peakrdl-rust";
   version = "0.7.3";
 
@@ -18,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "darsor";
     repo = "PeakRDL-rust";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-1rdTz3w1SEDFWpTjKIk9eLgj3F09lDOMqqdUf8iDd7g=";
   };
 
@@ -27,7 +26,6 @@ buildPythonPackage rec {
   dependencies = [
     case-converter
     jinja2
-    peakrdl
     systemrdl-compiler
   ];
 
@@ -37,4 +35,4 @@ buildPythonPackage rec {
     license = lib.licenses.lgpl21Only;
     maintainers = [ lib.maintainers.jmbaur ];
   };
-}
+})
