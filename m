From: "Jared Biel" <jbiel@bushelpowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php86Extensions.datadog_trace: unmark broken
Date: Fri, 20 Nov 2026 22:13:43 +0000
Message-ID: <591032.patch.b1650ce299b6@nixpkgs.nixlore.dev>
In-Reply-To: <591032@nixpkgs.nixlore.dev>
References: <591032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591032/commits/b1650ce299b638e9ff3b891c27acf8f17c7c7292
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PHP 8.6.0 RC3 introduction marked ddtrace broken. Datadog 2.0.0 includes support for the PHP 8.6.0 final ABI and builds against PHP 8.6.0 on x86_64-linux.

https://github.com/DataDog/dd-trace-php/pull/4490

Assisted-by: Codex (GPT-6)
---
 pkgs/development/php-packages/datadog_trace/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
index f74e3e7eca6f..a781b001975c 100644
--- a/pkgs/development/php-packages/datadog_trace/default.nix
+++ b/pkgs/development/php-packages/datadog_trace/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  php,
   stdenv,
   buildPecl,
   cargo,
@@ -69,7 +68,6 @@ buildPecl (finalAttrs: {
   ];
 
   meta = {
-    broken = lib.versionAtLeast php.version "8.6";
     changelog = "https://github.com/DataDog/dd-trace-php/blob/${finalAttrs.version}/CHANGELOG.md";
     description = "Datadog Tracing PHP Client";
     homepage = "https://github.com/DataDog/dd-trace-php";
