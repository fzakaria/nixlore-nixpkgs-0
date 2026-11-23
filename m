From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] home-assistant-custom-lovelace-modules.kiosk-mode: 15.0.0 -> 16.0.0
Date: Mon, 23 Nov 2026 23:07:54 +0000
Message-ID: <592317.patch.de943198ab15@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/de943198ab15e8cbe7d706a66ec89759688c1cc9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nemesisre/kiosk-mode/compare/v15.0.0...v16.0.0
---
 .../custom-lovelace-modules/kiosk-mode/package.nix   | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix
index de806c44ec75..d3b3c29a61d0 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix
@@ -4,28 +4,28 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_10,
+  pnpm_12,
   nodejs,
 }:
 let
-  pnpm = pnpm_10;
+  pnpm = pnpm_12;
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kiosk-mode";
-  version = "15.0.0";
+  version = "16.0.0";
 
   src = fetchFromGitHub {
     owner = "nemesisre";
     repo = "kiosk-mode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pEOtM/zScNkS5day3/+NLnlDKBz/wclQFn1BgFLjzfw=";
+    hash = "sha256-s+P1WL/tPZY6+I04NNV37VPhOVBrlS+QN+eRXbbXkFc=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    fetcherVersion = 3;
-    hash = "sha256-uqYPEFOyjTiswG8jJeB4zm72SxF+slQOutCTcwNCCxw=";
+    fetcherVersion = 5;
+    hash = "sha256-t/p33sHSC6Fe7wF7PDipuucjCQzfLUDHGsWa9NJ42C8=";
   };
 
   nativeBuildInputs = [
