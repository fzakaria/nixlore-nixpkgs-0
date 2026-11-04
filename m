From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vulners: 4.4.0 -> 4.5.0
Date: Wed, 04 Nov 2026 12:10:25 +0000
Message-ID: <583168.patch.f902db7e2606@nixpkgs.nixlore.dev>
In-Reply-To: <583168@nixpkgs.nixlore.dev>
References: <583168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583168/commits/f902db7e26069ee8ce6764e1b979ce5790c935a4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vulnersCom/api/blob/refs/tags/v4.5.0/CHANGELOG.md
---
 pkgs/development/python-modules/vulners/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/vulners/default.nix b/pkgs/development/python-modules/vulners/default.nix
index 757ce480e158..45ea0d4c520b 100644
--- a/pkgs/development/python-modules/vulners/default.nix
+++ b/pkgs/development/python-modules/vulners/default.nix
@@ -24,24 +24,23 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vulners";
-  version = "4.4.0";
+  version = "4.5.0";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "vulnersCom";
     repo = "api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yI8CvSRpxX2O1BWe1rV340xmR8Bmd6Wue2dLj6JaQOA=";
+    hash = "sha256-QA7kcSytvcifF2Tyor4BfcAPGqizP4Fq0s9XDhzYr8k=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.11.29,<0.12" "uv_build"
+      --replace-fail "uv_build>=0.13.1,<0.14" "uv_build"
   '';
 
   pythonRelaxDeps = [
+    "brotli"
     "h2"
     "typing-inspection"
   ];
