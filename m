From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.obspec: fix pytest-mypy-plugins under sandbox
Date: Sun, 24 May 2026 17:11:52 +0000
Message-ID: <523686.patch.9545cb014661@nixpkgs.nixlore.dev>
In-Reply-To: <523686@nixpkgs.nixlore.dev>
References: <523686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523686/commits/9545cb014661b7d19232493b314a19cfbd9db6dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 83d906581b81dc6b164435e7457ca47765693ae2)
---
 pkgs/development/python-modules/obspec/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/obspec/default.nix b/pkgs/development/python-modules/obspec/default.nix
index a684b0e34537..c0017e5507fc 100644
--- a/pkgs/development/python-modules/obspec/default.nix
+++ b/pkgs/development/python-modules/obspec/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  python,
   pytestCheckHook,
 
   # build system
@@ -44,6 +45,11 @@ buildPythonPackage (finalAttrs: {
     pytest-mypy-plugins
   ];
 
+  # expose the installed package so pytest-mypy-plugins' mypy subprocess can resolve `import obspec`
+  preCheck = ''
+    export MYPYPATH=$out/${python.sitePackages}
+  '';
+
   meta = {
     description = "Object storage interface definitions for Python";
     homepage = "http://developmentseed.org/obspec/";
