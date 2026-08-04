From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.streamdeck: migrate to pyproject
Date: Tue, 04 Aug 2026 17:10:21 +0000
Message-ID: <549217.patch.84afb7657d3d@nixpkgs.nixlore.dev>
In-Reply-To: <549217@nixpkgs.nixlore.dev>
References: <549217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549217/commits/84afb7657d3d0366e83d4807564511efc338fa62
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/streamdeck/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/streamdeck/default.nix b/pkgs/development/python-modules/streamdeck/default.nix
index 609130d91d32..cf6774305cfb 100644
--- a/pkgs/development/python-modules/streamdeck/default.nix
+++ b/pkgs/development/python-modules/streamdeck/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   replaceVars,
   pkgs,
 }:
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "streamdeck";
   version = "0.9.8";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -24,6 +25,8 @@ buildPythonPackage rec {
     })
   ];
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "StreamDeck" ];
   doCheck = false;
 
