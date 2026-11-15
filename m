From: =?utf-8?q?Oliver_J=C3=B5gar?= <me@treier.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocp: fix aarch64-linux build
Date: Sun, 15 Nov 2026 19:29:48 +0000
Message-ID: <588711.patch.109f4c3eb9b9@nixpkgs.nixlore.dev>
In-Reply-To: <588711@nixpkgs.nixlore.dev>
References: <588711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588711/commits/109f4c3eb9b901d2983922a1473161faca0cd617
X-GitHub-Login: treierxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/oc/ocp/package.nix b/pkgs/by-name/oc/ocp/package.nix
index aa34b6060202..a38352c9a252 100644
--- a/pkgs/by-name/oc/ocp/package.nix
+++ b/pkgs/by-name/oc/ocp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  buildPackages,
   pkg-config,
   xa,
   perl,
@@ -48,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
   nativeBuildInputs = [
     pkg-config
     xa
