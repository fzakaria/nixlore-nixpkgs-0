From: "octvs" <octvs@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arxiv: fix build w/ relaxed deps
Date: Fri, 31 Jul 2026 17:13:24 +0000
Message-ID: <547832.patch.c69ad695b2c4@nixpkgs.nixlore.dev>
In-Reply-To: <547832@nixpkgs.nixlore.dev>
References: <547832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547832/commits/c69ad695b2c49bd64e2e911180acb0e1896f9b2a
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relax `requests` dependency that is currently specified at upstream as
`>=2.32,<2.34` to allow working with the current nixpkgs version `2.34`.
When upstream bumps the version for this dependency the added lines
should be removed.
---
 pkgs/development/python-modules/arxiv/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/arxiv/default.nix b/pkgs/development/python-modules/arxiv/default.nix
index e76c832ac707..680f977061e2 100644
--- a/pkgs/development/python-modules/arxiv/default.nix
+++ b/pkgs/development/python-modules/arxiv/default.nix
@@ -9,6 +9,7 @@
 
   # dependencies
   feedparser,
+  pythonRelaxDepsHook,
   requests,
 
   # tests
@@ -37,6 +38,13 @@ buildPythonPackage rec {
     requests
   ];
 
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  # Until upstream accepts requests >= 2.34
+  pythonRelaxDeps = [ "requests" ];
+
   nativeCheckInputs = [
     pytestCheckHook
     mock
