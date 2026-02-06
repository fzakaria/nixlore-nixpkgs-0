From: "Bruno Bzeznik" <Bruno.Bzeznik@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irods: workaround for bug https://github.com/irods/irods/issues/8839
Date: Fri, 06 Feb 2026 10:24:36 +0000
Message-ID: <487583.patch.cc95e6c16365@nixpkgs.nixlore.dev>
In-Reply-To: <487583@nixpkgs.nixlore.dev>
References: <487583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487583/commits/cc95e6c163650154897e8724186de58a4493c282
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irods-icommands/package.nix | 6 ++++--
 pkgs/by-name/ir/irods/package.nix           | 6 ++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ir/irods-icommands/package.nix b/pkgs/by-name/ir/irods-icommands/package.nix
index 624986e5d3e4..4e598340c6de 100644
--- a/pkgs/by-name/ir/irods-icommands/package.nix
+++ b/pkgs/by-name/ir/irods-icommands/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  llvmPackages,
+  llvmPackages_19,
   fetchFromGitHub,
   cmake,
   ninja,
@@ -8,7 +8,9 @@
   irods,
 }:
 
-llvmPackages.stdenv.mkDerivation (finalAttrs: {
+# Using clang 19 because of: https://github.com/irods/irods/issues/8839
+# until 5.1 is out
+llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
   pname = "irods-icommands";
   inherit (irods) version;
 
diff --git a/pkgs/by-name/ir/irods/package.nix b/pkgs/by-name/ir/irods/package.nix
index 8c2055ec406e..b13738796cf3 100644
--- a/pkgs/by-name/ir/irods/package.nix
+++ b/pkgs/by-name/ir/irods/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  llvmPackages,
+  llvmPackages_19,
   fetchFromGitHub,
   cmake,
   ninja,
@@ -20,7 +20,9 @@
   spdlog,
 }:
 
-llvmPackages.stdenv.mkDerivation (finalAttrs: {
+# Using clang 19 because of: https://github.com/irods/irods/issues/8839
+# until 5.1 is out
+llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
   pname = "irods";
   version = "5.0.2";
 
