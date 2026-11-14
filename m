From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umami: 3.4.1 -> 3.5.0
Date: Sat, 14 Nov 2026 00:21:02 +0000
Message-ID: <587905.patch.bec0d67509a8@nixpkgs.nixlore.dev>
In-Reply-To: <587905@nixpkgs.nixlore.dev>
References: <587905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587905/commits/bec0d67509a8167b75d23ab915f832628c1d34b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/umami-software/umami/releases/tag/v3.5.0

(cherry picked from commit b0291fcaa7d8883576612349d29ff5b8a1cfe1df)
---
 pkgs/by-name/um/umami/package.nix  | 8 ++++----
 pkgs/by-name/um/umami/sources.json | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index f46c33a1ff30..21d5492b6a50 100644
--- a/pkgs/by-name/um/umami/package.nix
+++ b/pkgs/by-name/um/umami/package.nix
@@ -88,7 +88,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "umami";
-  version = "3.4.1";
+  version = "3.5.0";
 
   nativeBuildInputs = [
     makeWrapper
@@ -101,7 +101,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "umami-software";
     repo = "umami";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qPW4xZXNeYY6VxsU4pG0qqYKfpT56b9clVaGaY/X0Rk=";
+    hash = "sha256-W3y4o5Jre/3VjhxRD2UJHSaLrBlEji9slhL732MEiOE=";
   };
 
   postPatch = ''
@@ -116,7 +116,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Biome executable needs to be patched to run, but we don't need to format code anyway, so just skip it.
     # Also, increase test timeout as some tests may take longer on resource-constrained machines.
     substituteInPlace ./package.json \
-      --replace-fail ' && biome format --write src/tracker/index.d.ts' ''' \
+      --replace-fail ' && biome format --write src/tracker/index.d.ts src/tracker/errors.d.ts src/tracker/error-utils.d.ts"' '"' \
       --replace-fail '"vitest run"' '"vitest run --test-timeout=10000"'
     substituteInPlace ./scripts/generate-api-client.ts \
       --replace-fail 'await format(written);' ""
@@ -130,7 +130,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-cd0r/fVYdRY1FfsiC0sCMRiEfm6cY8yI+Y9JJ17XmyY=";
+    hash = "sha256-oVHfFS1LQSnUm2z2STz6IjPnIfwsAjrud85/9w0l08w=";
   };
 
   env.NODE_ENV = "production";
diff --git a/pkgs/by-name/um/umami/sources.json b/pkgs/by-name/um/umami/sources.json
index 331051fe7c21..0690464df373 100644
--- a/pkgs/by-name/um/umami/sources.json
+++ b/pkgs/by-name/um/umami/sources.json
@@ -1,7 +1,7 @@
 {
   "geocities": {
-    "rev": "81f14c5454d1c798400e917d71e269946a27cb1a",
-    "date": "2026-10-22",
-    "hash": "sha256-tGs6kU4B7/cwLooqpzn00kzhte+Y2rFqdfoPksua5bg="
+    "rev": "7bb50366d6668c3cd2d97ad0a519f70247d65dff",
+    "date": "2026-11-12",
+    "hash": "sha256-uVk286ePZKwGJUa0TNFbSPUqTXDknzLPk5Gmj0Jas6U="
   }
 }
