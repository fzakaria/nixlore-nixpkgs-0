From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.taggy-lens: dontCheck and unbreak
Date: Sat, 30 Aug 2025 18:27:06 +0000
Message-ID: <438695.patch.08267ddb9866@nixpkgs.nixlore.dev>
In-Reply-To: <438695@nixpkgs.nixlore.dev>
References: <438695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438695/commits/08267ddb9866e2ce2de6d23654c385b5b8ab4fd6
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix      | 3 +++
 .../haskell-modules/configuration-hackage2nix/broken.yaml      | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix          | 2 --
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 527505634a33..ad472f5322ad 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2966,6 +2966,9 @@ with haskellLib;
     })
   ] (doJailbreak super.http2-client);
 
+  # doctests are failing https://github.com/alpmestan/taggy-lens/issues/8
+  taggy-lens = dontCheck super.taggy-lens;
+
   # https://github.com/snoyberg/http-client/pull/563
   http-client-tls = doJailbreak super.http-client-tls;
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index b74c154cea5b..6feeb3fd97e9 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -5994,7 +5994,6 @@ broken-packages:
   - tag-bits # failure in job https://hydra.nixos.org/build/233245196 at 2023-09-02
   - tagged-exception-core # failure in job https://hydra.nixos.org/build/233227946 at 2023-09-02
   - tagged-timers # failure in job https://hydra.nixos.org/build/233238738 at 2023-09-02
-  - taggy-lens # failure in job https://hydra.nixos.org/build/233253920 at 2023-09-02
   - taglib-api # failure in job https://hydra.nixos.org/build/233259216 at 2023-09-02
   - tagshare # failure in job https://hydra.nixos.org/build/252729876 at 2024-03-16
   - tagsoup-ht # failure in job https://hydra.nixos.org/build/233233672 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d8f0e7c4dbf6..1f2b62dd6800 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -651705,8 +651705,6 @@ self: {
       ];
       description = "Lenses for the taggy html/xml parser";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
