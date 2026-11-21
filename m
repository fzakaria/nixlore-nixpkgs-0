From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sigstore-models: 0.0.6 -> 0.0.8
Date: Sat, 21 Nov 2026 00:25:02 +0000
Message-ID: <591095.patch.3f73de6326f8@nixpkgs.nixlore.dev>
In-Reply-To: <591095@nixpkgs.nixlore.dev>
References: <591095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591095/commits/3f73de6326f8775bf581453ef98b7a9abc844cbd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/astral-sh/sigstore-models/releases/tag/v0.0.8
---
 pkgs/development/python-modules/sigstore-models/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sigstore-models/default.nix b/pkgs/development/python-modules/sigstore-models/default.nix
index 12b67f761300..393484717d85 100644
--- a/pkgs/development/python-modules/sigstore-models/default.nix
+++ b/pkgs/development/python-modules/sigstore-models/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sigstore-models";
-  version = "0.0.6";
+  version = "0.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "sigstore-models";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XuCTS5rADDaCVRZprgEtJVUdGWX3ORij7kXPn87y+m4=";
+    hash = "sha256-3v0dH0cQ4wUAj8saf4JJ9/OBp2imh+ORiMFDlz598W0=";
   };
 
   postPatch = ''
@@ -25,6 +25,8 @@ buildPythonPackage (finalAttrs: {
       "uv_build>=0.9.0,<0.10" "uv_build"
   '';
 
+  pythonRelaxDeps = [ "pydantic" ];
+
   build-system = [ uv-build ];
 
   dependencies = [
