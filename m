From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/65] python3Packages.signedjson: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:56:04 +0000
Message-ID: <481065.patch.8c37b070f75d@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/8c37b070f75df2ff411632872f5bfac263a9e956
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/signedjson/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/signedjson/default.nix b/pkgs/development/python-modules/signedjson/default.nix
index efcbb87009e8..a7f31be0f5f3 100644
--- a/pkgs/development/python-modules/signedjson/default.nix
+++ b/pkgs/development/python-modules/signedjson/default.nix
@@ -3,12 +3,9 @@
   buildPythonPackage,
   canonicaljson,
   fetchPypi,
-  importlib-metadata,
   pynacl,
   pytestCheckHook,
-  pythonOlder,
   setuptools-scm,
-  typing-extensions,
   unpaddedbase64,
 }:
 
@@ -28,10 +25,6 @@ buildPythonPackage rec {
     canonicaljson
     unpaddedbase64
     pynacl
-  ]
-  ++ lib.optionals (pythonOlder "3.8") [
-    importlib-metadata
-    typing-extensions
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
