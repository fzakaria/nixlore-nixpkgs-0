From: "Walter McKelvie" <walt@mckelvie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad: fix ARM build on large pagesizes
Date: Thu, 30 Jul 2026 18:46:20 +0000
Message-ID: <547489.patch.e3c89643a14f@nixpkgs.nixlore.dev>
In-Reply-To: <547489@nixpkgs.nixlore.dev>
References: <547489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547489/commits/e3c89643a14f5c47e09349ada05a537262a2d3ea
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mullvad/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
index abb0d78c5703..a98bdb4f9022 100644
--- a/pkgs/by-name/mu/mullvad/package.nix
+++ b/pkgs/by-name/mu/mullvad/package.nix
@@ -31,6 +31,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-zcZjjAPiIfkbU1nKhjdxyWP6PvkLEUCNYwFzIzRXArE=";
 
+  # Upstream sets this in build.sh; needed to make ARM
+  # binary portable for 16K and 64K page sizes.
+  env = lib.optionalAttrs (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) {
+    JEMALLOC_SYS_WITH_LG_PAGE = 16;
+  };
+
   cargoBuildFlags =
     let
       makeTargets =
