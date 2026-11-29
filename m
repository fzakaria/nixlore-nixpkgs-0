From: =?utf-8?q?Oliver_J=C3=B5gar?= <me@treier.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocp: fix aarch64-linux build
Date: Sun, 29 Nov 2026 09:42:53 +0000
Message-ID: <594963.patch.16af697d8a55@nixpkgs.nixlore.dev>
In-Reply-To: <594963@nixpkgs.nixlore.dev>
References: <594963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594963/commits/16af697d8a557665e971d4814d62a9c99467cb0a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 109f4c3eb9b901d2983922a1473161faca0cd617)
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
