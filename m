From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stdenv: Address comments by @ConnorBaker
Date: Fri, 29 Aug 2025 20:55:10 +0000
Message-ID: <438385.patch.4895d6226da2@nixpkgs.nixlore.dev>
In-Reply-To: <438385@nixpkgs.nixlore.dev>
References: <438385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438385/commits/4895d6226da2ac357de9888bebad8ec36009a982
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e1eee582748866a51ca8f780829c3b2cf523fc3)
---
 pkgs/stdenv/generic/check-meta.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 617686b9af49..588ac5a88972 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -572,8 +572,20 @@ let
     in
     (length values == 11) && !any isNull values;
   makeCPE =
-    cpeParts:
-    "cpe:2.3:${cpeParts.part}:${cpeParts.vendor}:${cpeParts.product}:${cpeParts.version}:${cpeParts.update}:${cpeParts.edition}:${cpeParts.sw_edition}:${cpeParts.target_sw}:${cpeParts.target_hw}:${cpeParts.language}:${cpeParts.other}";
+    {
+      part,
+      vendor,
+      product,
+      version,
+      update,
+      edition,
+      sw_edition,
+      target_sw,
+      target_hw,
+      language,
+      other,
+    }:
+    "cpe:2.3:${part}:${vendor}:${product}:${version}:${update}:${edition}:${sw_edition}:${target_sw}:${target_hw}:${language}:${other}";
   possibleCPEPartsFuns = [
     (vendor: version: {
       success = true;
@@ -681,9 +693,9 @@ let
                   # Since we can't split them apart, user overrides don't apply to possibleCPEs.
                   guessedParts = cpeParts // result.value;
                 in
-                optional (result.success && (hasAllCPEParts guessedParts)) {
+                optional (result.success && hasAllCPEParts guessedParts) {
                   cpeParts = guessedParts;
-                  cpe = (makeCPE guessedParts);
+                  cpe = makeCPE guessedParts;
                 }
               ) possibleCPEPartsFuns;
           v1 = {
