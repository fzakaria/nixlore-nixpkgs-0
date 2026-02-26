From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314.pkgs.guidata: disable due to lack of upstream support
Date: Thu, 26 Feb 2026 16:23:28 +0000
Message-ID: <494421.patch.2f3d6b6d49d7@nixpkgs.nixlore.dev>
In-Reply-To: <494421@nixpkgs.nixlore.dev>
References: <494421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494421/commits/2f3d6b6d49d7c8ecefa9a03c052f47723a3cd9d6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #493550
---
 pkgs/development/python-modules/guidata/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/guidata/default.nix b/pkgs/development/python-modules/guidata/default.nix
index fdb585d700dc..e0466e7b83f8 100644
--- a/pkgs/development/python-modules/guidata/default.nix
+++ b/pkgs/development/python-modules/guidata/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  pythonAtLeast,
   fetchFromGitHub,
 
   # build-system
@@ -40,6 +41,9 @@ buildPythonPackage rec {
     hash = "sha256-iUfZX51Ef1PY7roy9ER8hG34BAhCLs3Sagoasd5BT3E=";
   };
 
+  # https://github.com/PlotPyStack/guidata/issues/97
+  disabled = pythonAtLeast "3.14";
+
   build-system = [
     setuptools
   ];
