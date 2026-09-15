From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] python3Packages.langchain-protocol: 0.0.18 -> 0.0.19
Date: Tue, 15 Sep 2026 21:51:19 +0000
Message-ID: <563722.patch.c9cb78f47082@nixpkgs.nixlore.dev>
In-Reply-To: <563722@nixpkgs.nixlore.dev>
References: <563722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563722/commits/c9cb78f47082c0c8c65c93e0b97e425988563416
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langchain-protocol/default.nix            | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-protocol/default.nix b/pkgs/development/python-modules/langchain-protocol/default.nix
index 9a028ecdd2bc..c952473f1b96 100644
--- a/pkgs/development/python-modules/langchain-protocol/default.nix
+++ b/pkgs/development/python-modules/langchain-protocol/default.nix
@@ -1,24 +1,32 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hatchling,
   typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-protocol";
-  version = "0.0.18";
+  version = "0.0.19";
   pyproject = true;
   __structuredAttrs = true;
 
   # Not available vis Github yet; required by langchain-core
-  src = fetchPypi {
-    pname = "langchain_protocol";
-    inherit (finalAttrs) version;
-    hash = "sha256-7D4ReC8e0MnbOOWp7QGw56DT+6QG+qiu9llLc8VqY+Y=";
+  src = fetchFromGitHub {
+    owner = "langchain-ai";
+    repo = "agent-protocol";
+    tag = "langchain-protocol==${finalAttrs.version}";
+    hash = "sha256-RiTuadwE3IMhlsFzEZkVlIKMU8/c9uTTDWrXpptriGI=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/streaming/py";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling>=1.26,<1.30" "hatchling"
+  '';
+
   build-system = [
     hatchling
   ];
