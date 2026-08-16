From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mdbook-rss-feed: tell the difference with the full package
Date: Sun, 16 Aug 2026 17:06:42 +0000
Message-ID: <553380.patch.014bf43b9436@nixpkgs.nixlore.dev>
In-Reply-To: <553380@nixpkgs.nixlore.dev>
References: <553380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553380/commits/014bf43b9436da0669521689f4ddd42574104521
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-rss-feed/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-rss-feed/package.nix b/pkgs/by-name/md/mdbook-rss-feed/package.nix
index b81570373590..f7ed2edf6d8b 100644
--- a/pkgs/by-name/md/mdbook-rss-feed/package.nix
+++ b/pkgs/by-name/md/mdbook-rss-feed/package.nix
@@ -7,6 +7,11 @@
   withJsonFeed ? false,
 }:
 
+let
+  buildFeatures = lib.optional withAtom "atom" ++ lib.optional withJsonFeed "json-feed";
+  hasOptionalFeatures = buildFeatures != [ ];
+  withOptionalFeatures = lib.optionalString hasOptionalFeatures " with ${lib.strings.concatStringsSep " and " buildFeatures} features";
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdbook-rss-feed";
   version = "1.8.1";
@@ -21,12 +26,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-UkoNcwEq2Ga3PEF04Xly++VdBekdCBKSHggIGXjTMXU=";
 
-  buildFeatures = lib.optional withAtom [ "atom" ] ++ lib.optional withJsonFeed [ "json-feed" ];
+  inherit buildFeatures;
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "mdBook preprocessor that generates a full-content RSS 2.0 feed";
+    description =
+      "mdBook preprocessor that generates a full-content RSS 2.0 feed" + withOptionalFeatures;
     homepage = "https://github.com/saylesss88/mdbook-rss-feed";
     changelog = "https://github.com/saylesss88/mdbook-rss-feed/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
