From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fenics: hardening enable glibcxxassertions
Date: Sat, 24 Jan 2026 11:08:14 +0000
Message-ID: <483329.patch.a67203fd50fa@nixpkgs.nixlore.dev>
In-Reply-To: <483329@nixpkgs.nixlore.dev>
References: <483329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483329/commits/a67203fd50fa59b1bc2eb24ca1978e37fdcf1a7f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fenics-basix/default.nix   | 2 ++
 pkgs/development/python-modules/fenics-dolfinx/default.nix | 4 ++++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/fenics-basix/default.nix b/pkgs/development/python-modules/fenics-basix/default.nix
index 4f2bc052c21d..8b909afb2967 100644
--- a/pkgs/development/python-modules/fenics-basix/default.nix
+++ b/pkgs/development/python-modules/fenics-basix/default.nix
@@ -30,6 +30,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-iKG6Cs28D0scPEIRKoGk/CgquKzGZvIjf4UIj4MQXHA=";
   };
 
+  hardeningEnable = [ "glibcxxassertions" ];
+
   dontUseCmakeConfigure = true;
 
   build-system = [
diff --git a/pkgs/development/python-modules/fenics-dolfinx/default.nix b/pkgs/development/python-modules/fenics-dolfinx/default.nix
index fac894456263..20cccd4f8d44 100644
--- a/pkgs/development/python-modules/fenics-dolfinx/default.nix
+++ b/pkgs/development/python-modules/fenics-dolfinx/default.nix
@@ -63,6 +63,10 @@ buildPythonPackage (finalAttrs: {
   pname = "fenics-dolfinx";
   pyproject = true;
 
+  hardeningEnable = [ "glibcxxassertions" ];
+
+  pytestFlags = [ "-s" ];
+
   pythonRelaxDeps = [
     "fenics-ufl"
   ];
