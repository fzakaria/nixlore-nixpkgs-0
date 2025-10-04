From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php84: 8.4.12 -> 8.4.13
Date: Sat, 04 Oct 2025 08:01:16 +0000
Message-ID: <448463.patch.294a9fcbfb83@nixpkgs.nixlore.dev>
In-Reply-To: <448463@nixpkgs.nixlore.dev>
References: <448463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448463/commits/294a9fcbfb83f9eeb50d6b6988b3839a3a4c5f48
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://www.php.net/ChangeLog-8.php#8.4.13
(cherry picked from commit 9fefb7cdc44667d1eaa639b271c59b3edeeea2bd)
---
 pkgs/development/interpreters/php/8.4.nix | 4 ++--
 pkgs/top-level/php-packages.nix           | 9 +++++++++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/8.4.nix b/pkgs/development/interpreters/php/8.4.nix
index 3f45bf634d80..87784a47966a 100644
--- a/pkgs/development/interpreters/php/8.4.nix
+++ b/pkgs/development/interpreters/php/8.4.nix
@@ -4,8 +4,8 @@ let
   base = callPackage ./generic.nix (
     _args
     // {
-      version = "8.4.12";
-      hash = "sha256-Lr1TgusJDWAwh9pkntId5ksHlha8mgKrvFMribF+NGg=";
+      version = "8.4.13";
+      hash = "sha256-hRgd3Kez4D8UhSGwQ71iQRlQ1GjGZ9tkAEefGxCBIZQ=";
     }
   );
 in
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index c66e68551605..ddecc10b0d0d 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  fetchpatch,
   config,
   callPackages,
   lib,
@@ -445,6 +446,14 @@ lib.makeScope pkgs.newScope (
               configureFlags = [
                 "--enable-dom"
               ];
+              patches = lib.optionals (lib.versionAtLeast php.version "8.4") [
+                # Fix build of ext-dom.
+                # https://github.com/php/php-src/pull/20023 (will be part of 8.4.14)
+                (fetchpatch {
+                  url = "https://github.com/php/php-src/commit/4fe040290da2822c70d3b60d30a2c1256264735d.patch";
+                  hash = "sha256-hCs59X5gCApXMjU9dKEtgdTJBHYq3BcKr9tlQjRCTIA=";
+                })
+              ];
             }
             {
               name = "enchant";
