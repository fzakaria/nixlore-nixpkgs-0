From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.datasets: 4.0.0 -> 4.4.2
Date: Fri, 09 Jan 2026 02:53:03 +0000
Message-ID: <478270.patch.9fd076f8542f@nixpkgs.nixlore.dev>
In-Reply-To: <478270@nixpkgs.nixlore.dev>
References: <478270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478270/commits/9fd076f8542fe4ad8c9dfdbac947d367668b1f98
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes formal Python 3.14 support

CHANGELOG: https://github.com/huggingface/datasets/releases/tag/4.4.2
DIFF: https://github.com/huggingface/datasets/compare/4.0.0...4.4.2
---
 pkgs/development/python-modules/datasets/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datasets/default.nix b/pkgs/development/python-modules/datasets/default.nix
index 06b2d92b6908..b1a2c23c1630 100644
--- a/pkgs/development/python-modules/datasets/default.nix
+++ b/pkgs/development/python-modules/datasets/default.nix
@@ -5,6 +5,7 @@
   dill,
   fetchFromGitHub,
   fsspec,
+  httpx,
   huggingface-hub,
   multiprocess,
   numpy,
@@ -19,14 +20,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "datasets";
-  version = "4.0.0";
+  version = "4.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "datasets";
     tag = finalAttrs.version;
-    hash = "sha256-Cr25PgLNGX/KcFZE5h1oiaDW9J50ccMqA5z3q4sITus=";
+    hash = "sha256-4lJ3j9Eg4Xi8Pp6J3cqz8+JNiybPqHLUpqVCIwskaM8=";
   };
 
   build-system = [
@@ -37,6 +38,7 @@ buildPythonPackage (finalAttrs: {
     aiohttp
     dill
     fsspec
+    httpx
     huggingface-hub
     multiprocess
     numpy
