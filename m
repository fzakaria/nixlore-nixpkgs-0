From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wordfreq: 3.0.2 -> 3.2.0
Date: Thu, 16 Jul 2026 10:38:54 +0000
Message-ID: <542527.patch.fd972d00a8e9@nixpkgs.nixlore.dev>
In-Reply-To: <542527@nixpkgs.nixlore.dev>
References: <542527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542527/commits/fd972d00a8e990c28f7e4e5e15b08db92e4f43e7
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rspeer/wordfreq/blob/912caf64b657478d1dff1138efdc078947d54bb1/CHANGELOG.md

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 .../python-modules/wordfreq/default.nix          | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/wordfreq/default.nix b/pkgs/development/python-modules/wordfreq/default.nix
index 391d8de10f29..ed0e5e30a062 100644
--- a/pkgs/development/python-modules/wordfreq/default.nix
+++ b/pkgs/development/python-modules/wordfreq/default.nix
@@ -4,6 +4,7 @@
   poetry-core,
   regex,
   langcodes,
+  locate,
   ftfy,
   msgpack,
   mecab-python3,
@@ -12,16 +13,17 @@
   fetchFromGitHub,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "wordfreq";
-  version = "3.0.2";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rspeer";
     repo = "wordfreq";
-    tag = "v${version}";
-    hash = "sha256-ANOBbQWLB35Vz6oil6QZDpsNpKHeKUJnDKA5Q9JRVdE=";
+    # The v3.2 tag points to the preceding commit before the version bump.
+    rev = "912caf64b657478d1dff1138efdc078947d54bb1";
+    hash = "sha256-Ni93q6557jWTPYpqWCEriFmkJeYtMy9I5A8GLxJ7QfQ=";
   };
 
   nativeBuildInputs = [ poetry-core ];
@@ -29,6 +31,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     regex
     langcodes
+    locate
     ftfy
     msgpack
     mecab-python3
@@ -46,6 +49,7 @@ buildPythonPackage rec {
   meta = {
     description = "Library for looking up the frequencies of words in many languages, based on many sources of data";
     homepage = "https://github.com/rspeer/wordfreq/";
-    license = lib.licenses.mit;
+    changelog = "https://github.com/rspeer/wordfreq/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
   };
-}
+})
