From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] eslint: add passthru.updateScript
Date: Fri, 28 Nov 2025 15:58:48 +0000
Message-ID: <465969.patch.462048bc9c50@nixpkgs.nixlore.dev>
In-Reply-To: <465969@nixpkgs.nixlore.dev>
References: <465969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465969/commits/462048bc9c502ff8dfeb074c4d5ee2541b8bb21d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4ba29133ad782fdf0704c5cdd2a014c3e2efe9d)
---
 pkgs/by-name/es/eslint/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/es/eslint/package.nix b/pkgs/by-name/es/eslint/package.nix
index b7df7fd54c26..64caf4364f63 100644
--- a/pkgs/by-name/es/eslint/package.nix
+++ b/pkgs/by-name/es/eslint/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
 }:
 buildNpmPackage rec {
   pname = "eslint";
@@ -29,6 +30,10 @@ buildNpmPackage rec {
   dontNpmBuild = true;
   dontNpmPrune = true;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--generate-lockfile" ];
+  };
+
   meta = {
     description = "Find and fix problems in your JavaScript code";
     homepage = "https://eslint.org";
