From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ent-go: fix tests with go 1.27
Date: Mon, 09 Nov 2026 16:00:41 +0000
Message-ID: <585548.patch.17d40e06327e@nixpkgs.nixlore.dev>
In-Reply-To: <585548@nixpkgs.nixlore.dev>
References: <585548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585548/commits/17d40e06327eda0e2bc7c4edf9f3c081154af830
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/en/ent-go/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/ent-go/package.nix b/pkgs/by-name/en/ent-go/package.nix
index 0600a3bc4fd9..98df8f4c6bc8 100644
--- a/pkgs/by-name/en/ent-go/package.nix
+++ b/pkgs/by-name/en/ent-go/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch2,
   installShellFiles,
   replaceVars,
 }:
@@ -18,9 +19,20 @@ buildGoModule (finalAttrs: {
     sha256 = "sha256-pkD8MYyinvuKCtSpHGfFE9y8GRP40qdeyjhB32yeiK4=";
   };
 
-  vendorHash = "sha256-CCjZv9ef/F+Cx6qmIkG/isX2Dd8WO/1mtjsJ4d8E3m0=";
+  vendorHash = "sha256-FpyDGBT5uu2ibYz9grjmyHjP5GiOAKpnqLW90zf1OE4=";
 
   patches = [
+    # go1.27 support (x/tools update), remove with the next release
+    (fetchpatch2 {
+      url = "https://github.com/ent/ent/commit/8037bc89bcab9a264099afa2672581237a3e079b.patch?full_index=1";
+      hash = "sha256-kTFpsHftoatf0EIPf4HOSttXiTgZWROd0eVdeNnLjAY=";
+      includes = [
+        "go.mod"
+        "go.sum"
+        "dialect/sql/schema/atlas.go"
+        "cmd/internal/base/packages_test.go"
+      ];
+    })
     # patch in version information so we don't get "version = "(devel)";"
     (replaceVars ./ent_version.patch {
       inherit (finalAttrs) version;
