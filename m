From: "Lily Ballard" <lily@ballards.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yalexs: skip tests on python 3.14
Date: Sun, 17 May 2026 07:54:54 +0000
Message-ID: <521186.patch.45128bdc6802@nixpkgs.nixlore.dev>
In-Reply-To: <521186@nixpkgs.nixlore.dev>
References: <521186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521186/commits/45128bdc68021d3b94fa5699f50a03204a1001e7
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aiounittest is broken on python 3.14, so until upstream drops that
dependency we can't run the test suite on 3.14.
---
 pkgs/development/python-modules/yalexs/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/yalexs/default.nix b/pkgs/development/python-modules/yalexs/default.nix
index e1983ff665ec..ee3f3f587a8a 100644
--- a/pkgs/development/python-modules/yalexs/default.nix
+++ b/pkgs/development/python-modules/yalexs/default.nix
@@ -5,6 +5,7 @@
   aioresponses,
   aiounittest,
   buildPythonPackage,
+  pythonOlder,
   ciso8601,
   fetchFromGitHub,
   freenub,
@@ -64,6 +65,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "yalexs" ];
 
+  # aiounittest doesn't work with python 3.14
+  # https://github.com/Yale-Libs/yalexs/issues/335
+  doCheck = pythonOlder "3.14";
+
   meta = {
     description = "Python API for Yale Access (formerly August) Smart Lock and Doorbell";
     homepage = "https://github.com/bdraco/yalexs";
