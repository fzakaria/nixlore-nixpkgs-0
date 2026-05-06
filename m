From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.jupyter-ydoc: cleanup, relax pycrdt
Date: Wed, 06 May 2026 00:14:27 +0000
Message-ID: <517071.patch.9c029661e32e@nixpkgs.nixlore.dev>
In-Reply-To: <517071@nixpkgs.nixlore.dev>
References: <517071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517071/commits/9c029661e32e5f2a2d520dba93dd8c000e2803fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter-ydoc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/jupyter-ydoc/default.nix b/pkgs/development/python-modules/jupyter-ydoc/default.nix
index 0d7d3581edab..98e99eb297c1 100644
--- a/pkgs/development/python-modules/jupyter-ydoc/default.nix
+++ b/pkgs/development/python-modules/jupyter-ydoc/default.nix
@@ -21,6 +21,7 @@ buildPythonPackage (finalAttrs: {
   pname = "jupyter-ydoc";
   version = "3.4.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jupyter-server";
@@ -34,6 +35,9 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
+  pythonRelaxDeps = [
+    "pycrdt"
+  ];
   dependencies = [
     anyio
     pycrdt
