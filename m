From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] khard: bring back man page generations with proper upstream fix
Date: Thu, 02 Apr 2026 20:04:45 +0000
Message-ID: <506111.patch.9e1ec59af260@nixpkgs.nixlore.dev>
In-Reply-To: <506111@nixpkgs.nixlore.dev>
References: <506111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506111/commits/9e1ec59af260280c8a667949862a81f8518d1c87
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sort of reverts commit b851c0d7f0d76d0d88b9ae492d9d5815db84677d .
---
 pkgs/by-name/kh/khard/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/kh/khard/package.nix b/pkgs/by-name/kh/khard/package.nix
index df439e3d173c..be52eab3c6d2 100644
--- a/pkgs/by-name/kh/khard/package.nix
+++ b/pkgs/by-name/kh/khard/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   python3,
   fetchFromGitHub,
+  fetchpatch,
   versionCheckHook,
 }:
 
@@ -18,11 +19,24 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-5ZKLOwoAzY36htMzMLpdwn1Xo34rGe56+TFuHRfFB9Q=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/lucc/khard/commit/4e07412b8870f210409077a925d74ae47152a80c.patch";
+      hash = "sha256-tApB1xYLBHV/XQ73ITJjKxCjOz6DNPDsKXn8f7KQZRc=";
+    })
+  ];
+
   build-system = with python3.pkgs; [
     setuptools
     setuptools-scm
+    sphinxHook
+    sphinx-argparse
+    sphinx-autoapi
+    sphinx-autodoc-typehints
   ];
 
+  sphinxBuilders = [ "man" ];
+
   dependencies = with python3.pkgs; [
     configobj
     ruamel-yaml
