From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/37] php.extensions.datadog_trace: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:25 +0000
Message-ID: <590531.patch.0e0d15236ee3@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/0e0d15236ee3d42204e0ec6c369ff108cd9c2049
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/php-packages/datadog_trace/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
index d6c5adf8eeaa..8c3185b36933 100644
--- a/pkgs/development/php-packages/datadog_trace/default.nix
+++ b/pkgs/development/php-packages/datadog_trace/default.nix
@@ -17,20 +17,20 @@
   zstd,
 }:
 
-buildPecl rec {
+buildPecl (finalAttrs: {
   pname = "ddtrace";
   version = "1.27.2";
 
   src = fetchFromGitHub {
     owner = "DataDog";
     repo = "dd-trace-php";
-    tag = version;
+    tag = finalAttrs.version;
     fetchSubmodules = true;
     hash = "sha256-g3aqntLmvO6H1UH81zKsFV+a8TT0rcXZjRCm5aAQ4WM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src;
+    inherit (finalAttrs) src;
     hash = "sha256-hOICGQJshjW90c9Vv5kVDocD7Itlqk4dQcJGTCGOuW0=";
   };
 
@@ -70,7 +70,7 @@ buildPecl rec {
 
   meta = {
     broken = lib.versionAtLeast php.version "8.6";
-    changelog = "https://github.com/DataDog/dd-trace-php/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/DataDog/dd-trace-php/blob/${finalAttrs.version}/CHANGELOG.md";
     description = "Datadog Tracing PHP Client";
     homepage = "https://github.com/DataDog/dd-trace-php";
     license = with lib.licenses; [
@@ -79,4 +79,4 @@ buildPecl rec {
     ];
     teams = [ lib.teams.php ];
   };
-}
+})
