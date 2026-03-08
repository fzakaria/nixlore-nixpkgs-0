From: "locnide" <locnide@alpaga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hvplot: fix build by changing build system
Date: Sun, 08 Mar 2026 14:55:04 +0000
Message-ID: <497925.patch.f2e02b281c30@nixpkgs.nixlore.dev>
In-Reply-To: <497925@nixpkgs.nixlore.dev>
References: <497925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497925/commits/f2e02b281c3070f88e3d06a352d6f9688fd2ab57
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build system has been changed to hatchling in hvplot 0.12.
---
 pkgs/development/python-modules/hvplot/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hvplot/default.nix b/pkgs/development/python-modules/hvplot/default.nix
index 1b3fa147f489..2dd4ef7e7b55 100644
--- a/pkgs/development/python-modules/hvplot/default.nix
+++ b/pkgs/development/python-modules/hvplot/default.nix
@@ -4,7 +4,8 @@
   fetchFromGitHub,
 
   # build-system
-  setuptools-scm,
+  hatch-vcs,
+  hatchling,
 
   # dependencies
   bokeh,
@@ -37,7 +38,8 @@ buildPythonPackage rec {
   };
 
   build-system = [
-    setuptools-scm
+    hatch-vcs
+    hatchling
   ];
 
   dependencies = [
