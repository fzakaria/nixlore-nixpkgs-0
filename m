From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythpn3Packages.pyannote-metrics: migrate to finalAttrs
Date: Mon, 09 Nov 2026 09:36:01 +0000
Message-ID: <585339.patch.64a0ffdcbfe4@nixpkgs.nixlore.dev>
In-Reply-To: <585339@nixpkgs.nixlore.dev>
References: <585339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585339/commits/64a0ffdcbfe45ad7ff20d98b8113eb3d22a9a872
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyannote-metrics/default.nix        | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyannote-metrics/default.nix b/pkgs/development/python-modules/pyannote-metrics/default.nix
index 9b8c586efba7..ec1cd3acdee5 100644
--- a/pkgs/development/python-modules/pyannote-metrics/default.nix
+++ b/pkgs/development/python-modules/pyannote-metrics/default.nix
@@ -24,7 +24,7 @@
   versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyannote-metrics";
   version = "4.2.0";
   pyproject = true;
@@ -32,15 +32,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pyannote";
     repo = "pyannote-metrics";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-q2ScNFy0D2XZAri5xWPpBmBZswicUOtzIokBAxTuu9M=";
   };
 
   postPatch = ''
     substituteInPlace src/pyannote/metrics/cli.py \
-      --replace-fail \
-        'version="Evaluation"' \
-        'version="${version}"'
+      --replace-fail 'version="Evaluation"' 'version="${finalAttrs.version}"'
   '';
 
   build-system = [
@@ -77,4 +75,4 @@ buildPythonPackage rec {
     maintainers = [ ];
     mainProgram = "pyannote-metrics";
   };
-}
+})
