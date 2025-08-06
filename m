From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/75] python3Packages.axis: 64 -> 65
Date: Wed, 06 Aug 2025 20:29:25 +0000
Message-ID: <431577.patch.98f97fcfc1d3@nixpkgs.nixlore.dev>
In-Reply-To: <431577@nixpkgs.nixlore.dev>
References: <431577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431577/commits/98f97fcfc1d37bd190627ab314755e206ed20491
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Kane610/axis/releases/tag/v65
---
 pkgs/development/python-modules/axis/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/axis/default.nix b/pkgs/development/python-modules/axis/default.nix
index c141ef5c3551..3b5481bdb9a5 100644
--- a/pkgs/development/python-modules/axis/default.nix
+++ b/pkgs/development/python-modules/axis/default.nix
@@ -3,6 +3,7 @@
   async-timeout,
   attrs,
   buildPythonPackage,
+  faust-cchardet,
   fetchFromGitHub,
   httpx,
   orjson,
@@ -15,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "axis";
-  version = "64";
+  version = "65";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -24,13 +25,13 @@ buildPythonPackage rec {
     owner = "Kane610";
     repo = "axis";
     tag = "v${version}";
-    hash = "sha256-6g4Dqk+oGlEcqlNuMiwep+NCVFmwRZjKgEZC1OzmKw0=";
+    hash = "sha256-65njqnnahpYhx5CShjWOuNlkckQbt8tMjKf8OUCrmbw=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==75.6.0" "setuptools" \
-      --replace-fail "wheel==0.45.1" "wheel"
+      --replace-fail "setuptools==80.9.0" "setuptools" \
+      --replace-fail "wheel==0.46.1" "wheel"
   '';
 
   build-system = [ setuptools ];
@@ -38,6 +39,7 @@ buildPythonPackage rec {
   dependencies = [
     async-timeout
     attrs
+    faust-cchardet
     httpx
     orjson
     packaging
