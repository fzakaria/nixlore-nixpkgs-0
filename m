From: "mmkaram" <mahdykaram@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prisma-language-server: remove buildNpmPackage boilerplate, remove unused build inputs
Date: Sun, 21 Sep 2025 00:55:23 +0000
Message-ID: <444820.patch.c92bcc41f1d3@nixpkgs.nixlore.dev>
In-Reply-To: <444820@nixpkgs.nixlore.dev>
References: <444820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444820/commits/c92bcc41f1d3876c65cd1a2036a62ae712de9d27
X-GitHub-Login: mmkaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prisma-language-server/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/pr/prisma-language-server/package.nix b/pkgs/by-name/pr/prisma-language-server/package.nix
index b7cb50fadb81..e49d7d159315 100644
--- a/pkgs/by-name/pr/prisma-language-server/package.nix
+++ b/pkgs/by-name/pr/prisma-language-server/package.nix
@@ -2,8 +2,6 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  pkg-config,
-  libsecret,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -18,16 +16,8 @@ buildNpmPackage (finalAttrs: {
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/language-server";
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libsecret ];
-
   npmDepsHash = "sha256-UAGz/qCYf+jsgCWqvR52mW6Ze3WWP9EHuE4k9wCbnH0=";
 
-  npmPackFlags = [ "--ignore-scripts" ];
-
-  NODE_OPTIONS = "--openssl-legacy-provider";
-
   meta = {
     description = "Language server for Prisma";
     homepage = "https://github.com/prisma/language-tools";
