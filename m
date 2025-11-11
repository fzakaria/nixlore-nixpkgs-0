From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/51] haskellPackages: run unbreak.nu
Date: Tue, 11 Nov 2025 10:00:20 +0000
Message-ID: <460624.patch.69543514c07d@nixpkgs.nixlore.dev>
In-Reply-To: <460624@nixpkgs.nixlore.dev>
References: <460624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460624/commits/69543514c07da77e8de88d88009254ea206452cc
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

created by running maintainers/scripts/haskell/unbreak.nu
---
 .../configuration-hackage2nix/broken.yaml     | 15 ------
 .../transitive-broken.yaml                    | 21 +-------
 .../haskell-modules/hackage-packages.nix      | 51 +------------------
 3 files changed, 2 insertions(+), 85 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 1bab28281090..a7a8d2a37cab 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -16,7 +16,6 @@ broken-packages:
   - AC-BuildPlatform # failure in job https://hydra.nixos.org/build/233219130 at 2023-09-02
   - AC-EasyRaster-GTK # failure in job https://hydra.nixos.org/build/233226232 at 2023-09-02
   - AC-HalfInteger # failure in job https://hydra.nixos.org/build/233239266 at 2023-09-02
-  - ac-library-hs # failure in job https://hydra.nixos.org/build/302800699 at 2025-07-27
   - ac-machine # failure in job https://hydra.nixos.org/build/233253535 at 2023-09-02
   - AC-MiniTest # failure in job https://hydra.nixos.org/build/233216015 at 2023-09-02
   - AC-Terminal # failure in job https://hydra.nixos.org/build/233192747 at 2023-09-02
@@ -504,7 +503,6 @@ broken-packages:
   - bits-show # failure in job https://hydra.nixos.org/build/252714912 at 2024-03-16
   - bitset # failure in job https://hydra.nixos.org/build/233218622 at 2023-09-02
   - bitspeak # failure in job https://hydra.nixos.org/build/233219582 at 2023-09-02
-  - bitstream # failure in job https://hydra.nixos.org/build/233240888 at 2023-09-02
   - BitStringRandomMonad # failure in job https://hydra.nixos.org/build/233203519 at 2023-09-02
   - BitSyntax # failure in job https://hydra.nixos.org/build/233211551 at 2023-09-02
   - bitx-bitcoin # failure in job https://hydra.nixos.org/build/233215594 at 2023-09-02
@@ -725,7 +723,6 @@ broken-packages:
   - carte # failure in job https://hydra.nixos.org/build/233201806 at 2023-09-02
   - Cartesian # failure in job https://hydra.nixos.org/build/233249956 at 2023-09-02
   - cas-hashable # failure in job https://hydra.nixos.org/build/233238789 at 2023-09-02
-  - casa-abbreviations-and-acronyms # failure in job https://hydra.nixos.org/build/233194663 at 2023-09-02
   - casadi-bindings-core # failure in job https://hydra.nixos.org/build/294582281 at 2025-04-09
   - Cascade # failure in job https://hydra.nixos.org/build/233223917 at 2023-09-02
   - cascading # failure in job https://hydra.nixos.org/build/233238563 at 2023-09-02
@@ -1094,7 +1091,6 @@ broken-packages:
   - cozo-hs # failure in job https://hydra.nixos.org/build/241432654 at 2023-11-19
   - cparsing # failure in job https://hydra.nixos.org/build/233192377 at 2023-09-02
   - cpio-conduit # failure in job https://hydra.nixos.org/build/233220518 at 2023-09-02
-  - CPL # failure in job https://hydra.nixos.org/build/252731771 at 2024-03-16
   - cplusplus-th # failure in job https://hydra.nixos.org/build/233204461 at 2023-09-02
   - cpmonad # failure in job https://hydra.nixos.org/build/307517578 at 2025-09-19
   - cps-except # failure in job https://hydra.nixos.org/build/252711064 at 2024-03-16
@@ -1124,7 +1120,6 @@ broken-packages:
   - crocodile # failure in job https://hydra.nixos.org/build/233222277 at 2023-09-02
   - cronus # failure in job https://hydra.nixos.org/build/233225303 at 2023-09-02
   - crucible-debug # failure in job https://hydra.nixos.org/build/307610411 at 2025-09-19
-  - crucible-symio # failure in job https://hydra.nixos.org/build/307610404 at 2025-09-19
   - cruncher-types # failure in job https://hydra.nixos.org/build/233229024 at 2023-09-02
   - crunghc # failure in job https://hydra.nixos.org/build/233193295 at 2023-09-02
   - crypt-sha512 # failure in job https://hydra.nixos.org/build/307517616 at 2025-09-19
@@ -1700,7 +1695,6 @@ broken-packages:
   - eved # failure in job https://hydra.nixos.org/build/233194319 at 2023-09-02
   - event # failure in job https://hydra.nixos.org/build/233209756 at 2023-09-02
   - event-driven # failure in job https://hydra.nixos.org/build/233233946 at 2023-09-02
-  - eventlog-live-influxdb # failure in job https://hydra.nixos.org/build/311052040 at 2025-11-02
   - eventloop # failure in job https://hydra.nixos.org/build/295093203 at 2025-04-22
   - eventsource-api # failure in job https://hydra.nixos.org/build/233243220 at 2023-09-02
   - eventsourced # failure in job https://hydra.nixos.org/build/233192731 at 2023-09-02
@@ -2181,7 +2175,6 @@ broken-packages:
   - gi-gtksheet # failure in job https://hydra.nixos.org/build/233211386 at 2023-09-02
   - gi-ibus # failure in job https://hydra.nixos.org/build/233220272 at 2023-09-02
   - gi-keybinder # failure in job https://hydra.nixos.org/build/265273447 at 2024-07-14
-  - gi-notify # failure in job https://hydra.nixos.org/build/311052496 at 2025-11-02
   - gi-webkit # failure in job https://hydra.nixos.org/build/307610609 at 2025-09-19
   - gi-webkit2webextension # failure in job https://hydra.nixos.org/build/254424710 at 2024-03-31
   - gi-webkitwebprocessextension # failure in job https://hydra.nixos.org/build/233227647 at 2023-09-02
@@ -2292,7 +2285,6 @@ broken-packages:
   - GPipe # failure in job https://hydra.nixos.org/build/233202480 at 2023-09-02
   - GPipe-Core # failure in job https://hydra.nixos.org/build/233194426 at 2023-09-02
   - gpmf # failure in job https://hydra.nixos.org/build/233245964 at 2023-09-02
-  - gpu-vulkan-middle # failure in job https://hydra.nixos.org/build/311052831 at 2025-11-02
   - gpx-conduit # failure in job https://hydra.nixos.org/build/233245487 at 2023-09-02
   - grab # failure in job https://hydra.nixos.org/build/252727759 at 2024-03-16
   - graceful # failure in job https://hydra.nixos.org/build/233199650 at 2023-09-02
@@ -4298,7 +4290,6 @@ broken-packages:
   - nested-sequence # failure in job https://hydra.nixos.org/build/233221359 at 2023-09-02
   - NestedFunctor # failure in job https://hydra.nixos.org/build/233253656 at 2023-09-02
   - nestedmap # failure in job https://hydra.nixos.org/build/233219375 at 2023-09-02
-  - net-mqtt # failure in job https://hydra.nixos.org/build/307611123 at 2025-09-19
   - net-spider # failure in job https://hydra.nixos.org/build/295095612 at 2025-04-22
   - netclock # failure in job https://hydra.nixos.org/build/233207456 at 2023-09-02
   - netease-fm # failure in job https://hydra.nixos.org/build/233210043 at 2023-09-02
@@ -5749,7 +5740,6 @@ broken-packages:
   - simple-pipe # failure in job https://hydra.nixos.org/build/233251483 at 2023-09-02
   - simple-rope # failure in job https://hydra.nixos.org/build/233239446 at 2023-09-02
   - simple-server # failure in job https://hydra.nixos.org/build/233242498 at 2023-09-02
-  - simple-sql-parser # failure in job https://hydra.nixos.org/build/233203075 at 2023-09-02
   - simple-stacked-vm # failure in job https://hydra.nixos.org/build/233206051 at 2023-09-02
   - simple-tabular # failure in job https://hydra.nixos.org/build/233233368 at 2023-09-02
   - simple-tar # failure in job https://hydra.nixos.org/build/233206675 at 2023-09-02
@@ -5877,7 +5867,6 @@ broken-packages:
   - snipcheck # failure in job https://hydra.nixos.org/build/233214417 at 2023-09-02
   - snorkels # failure in job https://hydra.nixos.org/build/233229705 at 2023-09-02
   - snowtify # failure in job https://hydra.nixos.org/build/233215099 at 2023-09-02
-  - soap # failure in job https://hydra.nixos.org/build/295097136 at 2025-04-22
   - socket-activation # failure in job https://hydra.nixos.org/build/233258011 at 2023-09-02
   - socket-sctp # failure in job https://hydra.nixos.org/build/233228125 at 2023-09-02
   - socketed # failure in job https://hydra.nixos.org/build/233210087 at 2023-09-02
@@ -5946,7 +5935,6 @@ broken-packages:
   - sqlcipher # failure in job https://hydra.nixos.org/build/233259217 at 2023-09-02
   - sqlcli # failure in job https://hydra.nixos.org/build/252719841 at 2024-03-16
   - sqlite # failure in job https://hydra.nixos.org/build/233215839 at 2023-09-02
-  - sqlite-easy # failure in job https://hydra.nixos.org/build/309817187 at 2025-10-15
   - sqlite-simple-errors # failure in job https://hydra.nixos.org/build/233232977 at 2023-09-02
   - sqlvalue-list # failure in job https://hydra.nixos.org/build/233197313 at 2023-09-02
   - sqsd-local # failure in updateAutotoolsGnuConfigScriptsPhase in job https://hydra.nixos.org/build/237237046 at 2023-10-21
@@ -6090,7 +6078,6 @@ broken-packages:
   - stripe-core # failure in job https://hydra.nixos.org/build/233215702 at 2023-09-02
   - stripe-hs # failure in job https://hydra.nixos.org/build/233203500 at 2023-09-02
   - stripe-scotty # failure in job https://hydra.nixos.org/build/252711778 at 2024-03-16
-  - strong-path # failure in job https://hydra.nixos.org/build/233225171 at 2023-09-02
   - struct-inspector # failure in job https://hydra.nixos.org/build/252739623 at 2024-03-16
   - structural-traversal # failure in job https://hydra.nixos.org/build/233235730 at 2023-09-02
   - structured # failure in job https://hydra.nixos.org/build/307522227 at 2025-09-19
@@ -6229,7 +6216,6 @@ broken-packages:
   - taskell # depends on old version of brick
   - TaskMonad # failure in job https://hydra.nixos.org/build/233219257 at 2023-09-02
   - tasty-auto # failure in job https://hydra.nixos.org/build/233220008 at 2023-09-02
-  - tasty-checklist # failure in job https://hydra.nixos.org/build/307522349 at 2025-09-19
   - tasty-fail-fast # failure in job https://hydra.nixos.org/build/233200040 at 2023-09-02
   - tasty-grading-system # failure in job https://hydra.nixos.org/build/236673021 at 2023-10-04
   - tasty-hedgehog-coverage # failure in job https://hydra.nixos.org/build/233231332 at 2023-09-02
@@ -6410,7 +6396,6 @@ broken-packages:
   - timecalc # failure in job https://hydra.nixos.org/build/233207970 at 2023-09-02
   - timemap # failure in job https://hydra.nixos.org/build/233250038 at 2023-09-02
   - timeout # failure in job https://hydra.nixos.org/build/233193307 at 2023-09-02
-  - timeout-snooze # failure in job https://hydra.nixos.org/build/309817674 at 2025-10-15
   - timeout-with-results # failure in job https://hydra.nixos.org/build/233212129 at 2023-09-02
   - timeparsers # failure in job https://hydra.nixos.org/build/233250789 at 2023-09-02
   - TimePiece # failure in job https://hydra.nixos.org/build/233213400 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index b03d66e0fbe4..c717a0c1e27e 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -53,7 +53,6 @@ dont-distribute-packages:
  - age
  - agentx
  - aip
- - airgql
  - alg
  - algebra-checkers
  - algebra-driven-design
@@ -74,7 +73,6 @@ dont-distribute-packages:
  - alto
  - amazon-emailer-client-snap
  - amby
- - ampersand
  - analyze-client
  - anansi-hscolour
  - anatomy
@@ -625,7 +623,6 @@ dont-distribute-packages:
  - crf-chain2-tiers
  - criu-rpc
  - cron-compat
- - crucible-llvm
  - crux
  - crux-llvm
  - crypto-classical
@@ -869,6 +866,7 @@ dont-distribute-packages:
  - error-message
  - errors-ext
  - ersatz-toysat
+ - ersatz-viz
  - esotericbot
  - EsounD
  - esqueleto-postgis
@@ -1196,13 +1194,6 @@ dont-distribute-packages:
  - GPipe-TextureLoad
  - gps
  - gps2htmlReport
- - gpu-vulkan
- - gpu-vulkan-khr-surface
- - gpu-vulkan-khr-surface-glfw
- - gpu-vulkan-khr-swapchain
- - gpu-vulkan-middle-khr-surface
- - gpu-vulkan-middle-khr-surface-glfw
- - gpu-vulkan-middle-khr-swapchain
  - GPX
  - grab-form
  - graflog
@@ -1989,7 +1980,6 @@ dont-distribute-packages:
  - kubernetes-client
  - kure-your-boilerplate
  - kurita
- - kvitable
  - laborantin-hs
  - labsat
  - labyrinth
@@ -2400,7 +2390,6 @@ dont-distribute-packages:
  - nakadi-client
  - named-servant-client
  - named-servant-server
- - named-text
  - nanq
  - NaperianNetCDF
  - national-australia-bank
@@ -2412,8 +2401,6 @@ dont-distribute-packages:
  - nero-wai
  - nero-warp
  - nested-routes
- - net-mqtt-lens
- - net-mqtt-rpc
  - net-spider-cli
  - net-spider-pangraph
  - net-spider-rpl
@@ -2795,7 +2782,6 @@ dont-distribute-packages:
  - puzzle-draw-cmdline
  - pvd
  - qd-vec
- - qhs
  - qhull
  - qnap-decrypt
  - qr-repa
@@ -3284,8 +3270,6 @@ dont-distribute-packages:
  - snowflake-server
  - snumber
  - Snusmumrik
- - soap-openssl
- - soap-tls
  - SoccerFun
  - SoccerFunGL
  - sock2stream
@@ -3450,15 +3434,12 @@ dont-distribute-packages:
  - target
  - task
  - task-distribution
- - tasklite
- - tasklite-core
  - tasty-bdd
  - tasty-groundhog-converters
  - tasty-integrate
  - tasty-jenkins-xml
  - tasty-laws
  - tasty-lens
- - tasty-sugar
  - TastyTLT
  - tateti-tateti
  - Taxonomy
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index bd7fba9d2863..3cd1bdd99ae0 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -5442,9 +5442,7 @@ self: {
       ];
       description = "An interpreter of Hagino's Categorical Programming Language (CPL)";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "cpl";
-      broken = true;
     }
   ) { };
 
@@ -49644,9 +49642,7 @@ self: {
       ];
       description = "Data structures and algorithms";
       license = lib.licensesSpdx."CC0-1.0";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "example-lazy-segtree";
-      broken = true;
     }
   ) { };
 
@@ -57735,7 +57731,6 @@ self: {
       ];
       description = "Automatically generate a GraphQL API for an SQLite database";
       license = lib.licensesSpdx."AGPL-3.0-or-later";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "airgql";
     }
   ) { };
@@ -75209,7 +75204,6 @@ self: {
       ];
       description = "Toolsuite for automated design of business processes";
       license = "GPL";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "ampersand";
     }
   ) { };
@@ -109028,8 +109022,6 @@ self: {
       ];
       description = "Fast, packed, strict and lazy bit streams with stream fusion";
       license = lib.licensesSpdx."CC0-1.0";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -131377,8 +131369,6 @@ self: {
       ];
       description = "CASA Abbreviations and Acronyms";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -169223,7 +169213,6 @@ self: {
       ];
       description = "Support for translating and executing LLVM code in Crucible";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -169290,8 +169279,6 @@ self: {
       ];
       description = "An implementation of symbolic I/O primitives for Crucible";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -219222,6 +219209,7 @@ self: {
       ];
       description = "draw circuit (DAG) for Ersatz.Bit";
       license = lib.licensesSpdx."GPL-3.0-only";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -222188,9 +222176,7 @@ self: {
       ];
       description = "Stream eventlog data into InfluxDB";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "eventlog-live-influxdb";
-      broken = true;
     }
   ) { };
 
@@ -267234,8 +267220,6 @@ self: {
       libraryPkgconfigDepends = [ libnotify ];
       description = "Libnotify bindings";
       license = lib.licenses.lgpl21Only;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { inherit (pkgs) libnotify; };
 
@@ -280838,7 +280822,6 @@ self: {
       ];
       description = "Vulkan library";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -280966,7 +280949,6 @@ self: {
       ];
       description = "VK_KHR_surface extension of the Vulkan API";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -281011,7 +280993,6 @@ self: {
       ];
       description = "GLFW surface for Vulkan";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -281059,7 +281040,6 @@ self: {
       ];
       description = "VK_KHR_swapchain extension of the Vulkan API";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -281144,8 +281124,6 @@ self: {
       ];
       description = "Medium wrapper for Vulkan API";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -281187,7 +281165,6 @@ self: {
       ];
       description = "medium wrapper for VK_KHR_surface extension of the Vulkan API";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -281220,7 +281197,6 @@ self: {
       ];
       description = "medium wrapper for GLFW surface for the Vulkan API";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -281268,7 +281244,6 @@ self: {
       ];
       description = "medium wrapper for VK_KHR_swapchain extension of the Vulkan API";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -404510,7 +404485,6 @@ self: {
       ];
       description = "Key/Value Indexed Table container and formatting library";
       license = lib.licenses.isc;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -471571,7 +471545,6 @@ self: {
       ];
       description = "A parameterized named text type and associated functionality";
       license = lib.licensesSpdx."ISC";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -474322,8 +474295,6 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "An MQTT Protocol Implementation";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -474358,7 +474329,6 @@ self: {
       ];
       description = "Optics for net-mqtt";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -474406,7 +474376,6 @@ self: {
       ];
       description = "Make RPC calls via an MQTT broker";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "mqtt-rpc";
     }
   ) { };
@@ -551450,7 +551419,6 @@ self: {
       doHaddock = false;
       description = "Command line tool qhs, SQL queries on CSV and TSV files";
       license = lib.licensesSpdx."MIT";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "qhs";
     }
   ) { };
@@ -614972,8 +614940,6 @@ self: {
       ];
       description = "A parser for SQL";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -625715,8 +625681,6 @@ self: {
       ];
       description = "SOAP client tools";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -625750,7 +625714,6 @@ self: {
       ];
       description = "TLS-enabled SOAP transport (using openssl bindings)";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -625790,7 +625753,6 @@ self: {
       ];
       description = "TLS-enabled SOAP transport (using tls package)";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -632262,8 +632224,6 @@ self: {
       ];
       description = "A primitive yet easy to use sqlite library";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -651358,8 +651318,6 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "Strongly typed paths in Haskell";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -665993,7 +665951,6 @@ self: {
       ];
       description = "CLI task / todo list manager with SQLite backend";
       license = lib.licensesSpdx."AGPL-3.0-or-later";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "tasklite";
     }
   ) { };
@@ -666131,7 +666088,6 @@ self: {
       ];
       description = "CLI task / todo list manager with SQLite backend";
       license = lib.licensesSpdx."AGPL-3.0-or-later";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -666586,8 +666542,6 @@ self: {
       ];
       description = "Check multiple items during a tasty test";
       license = lib.licensesSpdx."ISC";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -668180,7 +668134,6 @@ self: {
       doHaddock = false;
       description = "Tests defined by Search Using Golden Answer References";
       license = lib.licenses.isc;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -683700,8 +683653,6 @@ self: {
       ];
       description = "Efficient timeout with reset";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
