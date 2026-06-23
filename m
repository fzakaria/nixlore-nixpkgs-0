From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stack: drop released patch
Date: Tue, 23 Jun 2026 12:22:12 +0000
Message-ID: <534567.patch.f87fabdc914a@nixpkgs.nixlore.dev>
In-Reply-To: <534567@nixpkgs.nixlore.dev>
References: <534567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534567/commits/f87fabdc914a67d60f6f2352a9fa6978f1f41078
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 23 -------------------
 1 file changed, 23 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c24e8c700425..22689c14dda4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -161,29 +161,6 @@ with haskellLib;
     hackage-db-unstable
     ;
 
-  # Stack uses pure nix-shells for certain operations including HTTPS requests
-  # This patch makes stack add pkgs.cacert, so the certificate DB is available.
-  # https://github.com/commercialhaskell/stack/pull/6854 krank:ignore-line
-  stack =
-    appendPatches
-      [
-        (pkgs.fetchpatch {
-          name = "stack-add-cacert-to-pure-shells.patch";
-          url = "https://github.com/commercialhaskell/stack/commit/e869263cbd84a9e59ce1fa467e82993c8e7fb1dd.patch";
-          hash = "sha256-O7GaNgcGBY6m6GHqVtejqOu2HCWWKWXARPnr/upT1RQ=";
-          includes = [ "src/Stack/Nix.hs" ];
-        })
-      ]
-      (
-        overrideCabal (drv: {
-          # Stack's source files use CRLF
-          prePatch = ''
-            ${drv.prePatch or ""}
-            sed -i -e 's/\r$//' src/Stack/Nix.hs
-          '';
-        }) super.stack
-      );
-
   # Extensions wants a specific version of Cabal for its list of Haskell
   # language extensions.
   extensions = doJailbreak (
