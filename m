From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] akkoma: use finalAttrs pattern
Date: Sun, 16 Aug 2026 20:24:39 +0000
Message-ID: <553428.patch.11b858ec89d8@nixpkgs.nixlore.dev>
In-Reply-To: <553428@nixpkgs.nixlore.dev>
References: <553428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553428/commits/11b858ec89d8b4c1d4753f967d5554ddf5b79af6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ak/akkoma/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ak/akkoma/package.nix b/pkgs/by-name/ak/akkoma/package.nix
index f5ebc61c42fd..fb9d509cc167 100644
--- a/pkgs/by-name/ak/akkoma/package.nix
+++ b/pkgs/by-name/ak/akkoma/package.nix
@@ -18,7 +18,7 @@ let
     }
   );
 in
-beamPackages.mixRelease rec {
+beamPackages.mixRelease (finalAttrs: {
   pname = "akkoma";
   version = "3.19.0";
 
@@ -26,7 +26,7 @@ beamPackages.mixRelease rec {
     domain = "akkoma.dev";
     owner = "AkkomaGang";
     repo = "akkoma";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ASLnsmuWpfQKwpNNLUgI32Gdn/j+jUW5IBLlT8RUmcE=";
 
     # upstream repository archive fetching is broken
@@ -38,7 +38,7 @@ beamPackages.mixRelease rec {
 
   mixFodDeps = beamPackages.fetchMixDeps {
     pname = "mix-deps-akkoma";
-    inherit src version;
+    inherit (finalAttrs) src version;
     hash = "sha256-O9A7XuQSSczGMcLMc6Fk0eh7PkjQ6sYJKSwdqoEPJJI=";
 
     postInstall = ''
@@ -78,7 +78,7 @@ beamPackages.mixRelease rec {
       inherit akkoma akkoma-confined;
     };
 
-    inherit mixFodDeps;
+    inherit (finalAttrs) mixFodDeps;
 
     # Used to make sure the service uses the same version of elixir as
     # the package
@@ -90,9 +90,9 @@ beamPackages.mixRelease rec {
   meta = {
     description = "ActivityPub microblogging server";
     homepage = "https://akkoma.social";
-    changelog = "https://akkoma.dev/AkkomaGang/akkoma/releases/tag/v${version}";
+    changelog = "https://akkoma.dev/AkkomaGang/akkoma/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ mvs ];
     platforms = lib.platforms.unix;
   };
-}
+})
