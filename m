From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opendal: fix build with system aws-lc
Date: Tue, 10 Nov 2026 23:44:17 +0000
Message-ID: <586473.patch.c3c88bf1b5cf@nixpkgs.nixlore.dev>
In-Reply-To: <586473@nixpkgs.nixlore.dev>
References: <586473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586473/commits/c3c88bf1b5cfd55bdbd87d6d036bf48791a66f6c
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opendal/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/opendal/default.nix b/pkgs/development/python-modules/opendal/default.nix
index 815de45dba3d..ea1e93b32402 100644
--- a/pkgs/development/python-modules/opendal/default.nix
+++ b/pkgs/development/python-modules/opendal/default.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  aws-lc,
   buildPythonPackage,
   fetchFromGitHub,
+  pkg-config,
   rustPlatform,
 
   # tests
@@ -42,6 +44,10 @@ buildPythonPackage (finalAttrs: {
     rustPlatform.maturinBuildHook
   ];
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
   pythonImportsCheck = [ "opendal" ];
 
   nativeCheckInputs = [
