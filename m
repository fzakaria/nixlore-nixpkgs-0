From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python313Packages.pypdfium2: ignore beta releases
Date: Sun, 09 Nov 2025 07:53:23 +0000
Message-ID: <459995.patch.71a478fb6e80@nixpkgs.nixlore.dev>
In-Reply-To: <459995@nixpkgs.nixlore.dev>
References: <459995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459995/commits/71a478fb6e8056c90a209e62092ae9a306bb4e6b
X-GitHub-Login: val-mzn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypdfium2/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
index 66cdf166a6fb..8a566a791873 100644
--- a/pkgs/development/python-modules/pypdfium2/default.nix
+++ b/pkgs/development/python-modules/pypdfium2/default.nix
@@ -5,6 +5,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchgit,
+  gitUpdater,
   setuptools-scm,
   pdfium-binaries,
   numpy,
@@ -133,6 +134,12 @@ buildPythonPackage rec {
     "pypdfium2"
   ];
 
+  passthru = {
+    updateScript = gitUpdater {
+      allowedVersions = "^[.0-9]+$";
+    };
+  };
+
   meta = {
     changelog = "https://github.com/pypdfium2-team/pypdfium2/releases/tag/${version}";
     description = "Python bindings to PDFium";
