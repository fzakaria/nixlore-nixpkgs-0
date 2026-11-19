From: "Romain Gautier" <mail@romain.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php86: 8.6.0RC4 -> 8.6.0
Date: Thu, 19 Nov 2026 14:26:00 +0000
Message-ID: <590480.patch.8bc720b3e59e@nixpkgs.nixlore.dev>
In-Reply-To: <590480@nixpkgs.nixlore.dev>
References: <590480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590480/commits/8bc720b3e59ef61161835a961492af1ec0725338
X-GitHub-Login: mykiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/php/php-src/blob/php-8.6.0/NEWS

Also updates the bundled uriparser to 1.0.3 (CVE-2026-48841), from RC5.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/interpreters/php/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index ee827b531dae..33748f55d7cb 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   callPackage,
-  fetchurl,
   stdenv,
   llvmPackages,
   pcre2,
@@ -88,11 +87,8 @@ in
     version = "8.5.12";
     hash = "sha256-/7YO3EN87WO1E35JhNs3moERxQBJxxFRDYuVgnfvwag=";
   };
-  php86 = mkPhp rec {
-    version = "8.6.0RC4";
-    phpSrc = fetchurl {
-      url = "https://downloads.php.net/~mbeccati/php-${version}.tar.xz";
-      hash = "sha256-k/II2prgWb9oY7Dh0QHmxkdaew8Ky/bAhJUKtSL1FNg=";
-    };
+  php86 = mkPhp {
+    version = "8.6.0";
+    hash = "sha256-niM+OJmaifNRozrmpydtHK9a3cuhHgnju+Oo0l9BH/E=";
   };
 }
