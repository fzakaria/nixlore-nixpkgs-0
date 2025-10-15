From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/73] haskellPackages.proto3-wire: remove merged patches
Date: Wed, 15 Oct 2025 13:11:25 +0000
Message-ID: <452254.patch.be6d38e07400@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254/commits/be6d38e0740004012d82791b907112f2564bd926
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix     | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 447b832abfa3..4f82feb47374 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2925,22 +2925,6 @@ with haskellLib;
   snappy-hs = doJailbreak super.snappy-hs;
 
   proto3-wire = appendPatches [
-    (fetchpatch {
-      # https://github.com/awakesecurity/proto3-wire/pull/109
-      name = "bump-outdated-bounds.patch";
-      url = "https://github.com/awakesecurity/proto3-wire/commit/b32f3db6f8d36ea0708fb2f371f62d439ea45b42.patch";
-      hash = "sha256-EGFyk3XawU0+zk299WGwFKB2uW9eJrCDM6NgfIKWgRY=";
-    })
-    (fetchpatch {
-      # https://github.com/awakesecurity/proto3-wire/pull/110
-      name = "support-GHC-9.10.patch";
-      url = "https://github.com/awakesecurity/proto3-wire/commit/6fdf0eb93b2028ade0e3e011ce8429c94546839e.patch";
-      hash = "sha256-jK0ztjuhM7qRH5T7xo75aX7wqmZFymOgWDx6UrlcqWQ=";
-      includes = [
-        "*.cabal"
-        "*.hs"
-      ];
-    })
     (fetchpatch {
       # https://github.com/awakesecurity/proto3-wire/pull/108
       name = "add-reverse-encoders-for-packed-repeated-fields.patch";
