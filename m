From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] python3Packages.firedrake-ufl: init at 2025.3.0
Date: Wed, 13 May 2026 18:17:10 +0000
Message-ID: <519873.patch.b594b57d3792@nixpkgs.nixlore.dev>
In-Reply-To: <519873@nixpkgs.nixlore.dev>
References: <519873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519873/commits/b594b57d3792562068dccb980e0b25cf076462b7
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/FEniCS/ufl/compare/2025.2.1...2025.3.0

Changelog: https://github.com/FEniCS/ufl/releases/tag/2025.3.0
---
 .../python-modules/firedrake-ufl/default.nix         | 12 ++++++++++++
 pkgs/top-level/python-packages.nix                   |  2 ++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/python-modules/firedrake-ufl/default.nix

diff --git a/pkgs/development/python-modules/firedrake-ufl/default.nix b/pkgs/development/python-modules/firedrake-ufl/default.nix
new file mode 100644
index 000000000000..350a12a09274
--- /dev/null
+++ b/pkgs/development/python-modules/firedrake-ufl/default.nix
@@ -0,0 +1,12 @@
+{
+  fenics-ufl,
+}:
+
+fenics-ufl.overrideAttrs (oldAttrs: rec {
+  version = "2025.3.0";
+
+  src = oldAttrs.src.override {
+    tag = version;
+    hash = "sha256-BFeVwurTsFNirpjZlgaABzw/cLzWxXwbCHJQBHrLuOY=";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 93360c36724f..4e17c2f861a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5615,6 +5615,8 @@ self: super: with self; {
 
   firedrake-fiat = callPackage ../development/python-modules/firedrake-fiat { };
 
+  firedrake-ufl = callPackage ../development/python-modules/firedrake-ufl { };
+
   fireflyalgorithm = callPackage ../development/python-modules/fireflyalgorithm { };
 
   firetv = callPackage ../development/python-modules/firetv { };
