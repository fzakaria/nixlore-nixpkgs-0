From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] phpPackages.box: don't use versioned php attribute
Date: Sun, 18 Oct 2026 21:40:48 +0000
Message-ID: <575757.patch.a5b8a7d1534c@nixpkgs.nixlore.dev>
In-Reply-To: <575757@nixpkgs.nixlore.dev>
References: <575757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575757/commits/a5b8a7d1534cf3782561fb67f65160b301f36851
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes zero sense since that's instantiated in a per-interpreter
attribute-set.
---
 pkgs/development/php-packages/box/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/box/default.nix b/pkgs/development/php-packages/box/default.nix
index addd8b7bcd9f..067e6a995265 100644
--- a/pkgs/development/php-packages/box/default.nix
+++ b/pkgs/development/php-packages/box/default.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  php82,
+  buildComposerProject2,
   fetchFromGitHub,
   versionCheckHook,
 }:
 
-php82.buildComposerProject2 (finalAttrs: {
+buildComposerProject2 (finalAttrs: {
   pname = "box";
   version = "4.6.6";
 
