From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluesky-pds.tests: fix the eval
Date: Wed, 20 Aug 2025 21:17:16 +0000
Message-ID: <435400.patch.872017a7b92e@nixpkgs.nixlore.dev>
In-Reply-To: <435400@nixpkgs.nixlore.dev>
References: <435400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435400/commits/872017a7b92e940ec3aa882ac4fa0f8dd968510c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix-instantiate -A bluesky-pds.tests
    error:
       … while evaluating the attribute 'pds'
         at pkgs/by-name/bl/bluesky-pds/package.nix:84:26:
           83|   passthru.tests = {
           84|     inherit (nixosTests) pds;
             |                          ^
           85|   };

       error: attribute 'pds' missing
       at pkgs/by-name/bl/bluesky-pds/package.nix:84:26:
           83|   passthru.tests = {
           84|     inherit (nixosTests) pds;
             |                          ^
           85|   };
       Did you mean one of apfs, k3s, mpd, php or zfs?
---
 pkgs/by-name/bl/bluesky-pds/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
index ece0d582c89f..febaa1914c3b 100644
--- a/pkgs/by-name/bl/bluesky-pds/package.nix
+++ b/pkgs/by-name/bl/bluesky-pds/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru.tests = {
-    inherit (nixosTests) pds;
+    inherit (nixosTests) bluesky-pds;
   };
 
   meta = {
