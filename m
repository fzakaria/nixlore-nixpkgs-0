From: "Sejder" <mikkel.sejdelin@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: 4.5.7 -> 4.5.9
Date: Sat, 14 Nov 2026 14:31:06 +0000
Message-ID: <588201.patch.05307bdee7d3@nixpkgs.nixlore.dev>
In-Reply-To: <588201@nixpkgs.nixlore.dev>
References: <588201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588201/commits/05307bdee7d366ef7904b9e8c25f0681d15158f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nicolargo/glances/blob/v4.5.9/NEWS.rst

4.5.9 replaces python-jose, which is marked insecure since #584106,
with PyJWT. pysmart is added to the check inputs because a new test
in 4.5.8 monkeypatches pySMART's DeviceList on the smart plugin.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 1ae7f1bd54f9ad49fa71ca69e1a13d511aef01ac)
---
 pkgs/by-name/gl/glances/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glances/package.nix b/pkgs/by-name/gl/glances/package.nix
index dcb185080f13..9fc9da9888eb 100644
--- a/pkgs/by-name/gl/glances/package.nix
+++ b/pkgs/by-name/gl/glances/package.nix
@@ -11,7 +11,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "glances";
-  version = "4.5.7";
+  version = "4.5.9";
   pyproject = true;
 
   disabled = python3Packages.isPyPy;
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "nicolargo";
     repo = "glances";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4SaIrvudjK2NGe13PscO3+5EYr2zgzb1mhRvTlEAZyg=";
+    hash = "sha256-CvT9GQ29xXTVxC7V2nGmfDhHLsAtF61+XMMLG8cmHww=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -50,7 +50,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       uvicorn
       requests
       jinja2
-      python-jose
+      pyjwt
       prometheus-client
       shtab
     ]
@@ -65,6 +65,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     with python3Packages;
     [
       chevron
+      pysmart
       pytestCheckHook
       selenium
     ]
