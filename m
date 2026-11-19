From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/37] php.extensions.opentelemetry: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:40 +0000
Message-ID: <590531.patch.cf51397755c7@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/cf51397755c7079b0a7e93126b6d672c0b79525c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/opentelemetry/default.nix        | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/php-packages/opentelemetry/default.nix b/pkgs/development/php-packages/opentelemetry/default.nix
index 033a02f5ad48..db6f878d7004 100644
--- a/pkgs/development/php-packages/opentelemetry/default.nix
+++ b/pkgs/development/php-packages/opentelemetry/default.nix
@@ -4,31 +4,28 @@
   fetchFromGitHub,
 }:
 
-let
-  version = "1.4.2";
-in
-buildPecl rec {
-  inherit version;
+buildPecl (finalAttrs: {
   pname = "opentelemetry";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "opentelemetry-php-instrumentation";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-5ixWposR7ES2UN4fapCTizQgqHzcbdCHTgXjFAzlxyM=";
   };
 
-  sourceRoot = "${src.name}/ext";
+  sourceRoot = "${finalAttrs.src.name}/ext";
 
   env.NIX_CFLAGS_COMPILE = "-Wno-parentheses-equality";
 
   doCheck = true;
 
   meta = {
-    changelog = "https://github.com/open-telemetry/opentelemetry-php-instrumentation/releases/tag/${version}";
+    changelog = "https://github.com/open-telemetry/opentelemetry-php-instrumentation/releases/tag/${finalAttrs.version}";
     description = "OpenTelemetry PHP auto-instrumentation extension";
     homepage = "https://opentelemetry.io/";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
