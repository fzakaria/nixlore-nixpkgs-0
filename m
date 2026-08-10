From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mdbook-rss-feed: allow to override build features
Date: Mon, 10 Aug 2026 16:22:36 +0000
Message-ID: <551187.patch.d60040c2b089@nixpkgs.nixlore.dev>
In-Reply-To: <551187@nixpkgs.nixlore.dev>
References: <551187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551187/commits/d60040c2b08963500e4ed2534584c0ea3f0ac793
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-rss-feed/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/md/mdbook-rss-feed/package.nix b/pkgs/by-name/md/mdbook-rss-feed/package.nix
index f13fb87b1f7e..b81570373590 100644
--- a/pkgs/by-name/md/mdbook-rss-feed/package.nix
+++ b/pkgs/by-name/md/mdbook-rss-feed/package.nix
@@ -3,6 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
+  withAtom ? false,
+  withJsonFeed ? false,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,6 +21,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-UkoNcwEq2Ga3PEF04Xly++VdBekdCBKSHggIGXjTMXU=";
 
+  buildFeatures = lib.optional withAtom [ "atom" ] ++ lib.optional withJsonFeed [ "json-feed" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
