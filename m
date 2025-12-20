From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jailbreak geojson as dependencies have been updated
Date: Sat, 20 Dec 2025 15:10:10 +0000
Message-ID: <472728.patch.cf7e37e2b425@nixpkgs.nixlore.dev>
In-Reply-To: <472728@nixpkgs.nixlore.dev>
References: <472728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472728/commits/cf7e37e2b42554d61686fc505ac68d8600882d1f
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 +++++++++-
 .../configuration-hackage2nix/broken.yaml              |  1 -
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index af7165a8ba03..a45c21e1a64b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2480,7 +2480,15 @@ with haskellLib;
 
   # Test suite doesn't support hspec 2.8
   # https://github.com/zellige/hs-geojson/issues/29
-  geojson = dontCheck super.geojson;
+  # 2025-12-07: too strict bound on:
+  # - containers >=0.5.7.1 && <0.7,
+  # - deepseq >=1.4.2.0 && <1.5,
+  # - text >=1.2.3.0 && <2.1
+  geojson = lib.pipe super.geojson [
+    dontCheck
+    doJailbreak
+    unmarkBroken
+  ];
 
   # Test data missing from sdist
   # https://github.com/ngless-toolkit/ngless/issues/152
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index f391ea195263..3bd2a3c13471 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2123,7 +2123,6 @@ broken-packages:
   - GeocoderOpenCage # failure in job https://hydra.nixos.org/build/233214852 at 2023-09-02
   - geodetic-types # failure in job https://hydra.nixos.org/build/233209496 at 2023-09-02
   - GeoIp # failure in job https://hydra.nixos.org/build/233257383 at 2023-09-02
-  - geojson # failure in job https://hydra.nixos.org/build/295093530 at 2025-04-22
   - geojson-types # failure in job https://hydra.nixos.org/build/233224929 at 2023-09-02
   - geom2d # failure in job https://hydra.nixos.org/build/233254609 at 2023-09-02
   - geomancy # failure in job https://hydra.nixos.org/build/315096508 at 2025-11-29
