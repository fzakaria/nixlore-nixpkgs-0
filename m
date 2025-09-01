From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stdenv: Address comments by @ConnorBaker
Date: Mon, 01 Sep 2025 06:01:27 +0000
Message-ID: <439074.patch.5e1eee582748@nixpkgs.nixlore.dev>
In-Reply-To: <439074@nixpkgs.nixlore.dev>
References: <439074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439074/commits/5e1eee582748866a51ca8f780829c3b2cf523fc3
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index b3c04f85fdf8..d8f519b0f185 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -584,8 +584,20 @@ let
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
@@ -693,9 +705,9 @@ let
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
