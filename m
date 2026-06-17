From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python3Packages.awsiotpythonsdk: fix version in AWSIoTPythonSDK/__init__.py
Date: Wed, 17 Jun 2026 20:51:26 +0000
Message-ID: <532778.patch.70feff954018@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/70feff954018c337a1efd00d0dd6f1c45b3d8265
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awsiotpythonsdk/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/awsiotpythonsdk/default.nix b/pkgs/development/python-modules/awsiotpythonsdk/default.nix
index fa6e8cffbd07..2065675dc226 100644
--- a/pkgs/development/python-modules/awsiotpythonsdk/default.nix
+++ b/pkgs/development/python-modules/awsiotpythonsdk/default.nix
@@ -17,6 +17,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-Jwj07yAl9LrHRy1y3cjipObqEcwP+j+a5dcvXj02kgA=";
   };
 
+  postPatch = ''
+    substituteInPlace AWSIoTPythonSDK/__init__.py \
+      --replace-fail '__version__ = "1.5.4"' '__version__ = "${finalAttrs.version}"'
+  '';
+
   nativeBuildInputs = [ setuptools ];
 
   # Module has no tests
