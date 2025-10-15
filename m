From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/73] haskellPackages: unbreak various packages
Date: Wed, 15 Oct 2025 13:11:43 +0000
Message-ID: <452254.patch.1d3f21940eb9@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254/commits/1d3f21940eb9edac6bb94f3653eb4b501f1c23fd
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created by maintainers/scripts/haskell/unbreak.nu.
---
 .../configuration-hackage2nix/broken.yaml     | 30 -------
 .../transitive-broken.yaml                    | 29 ++-----
 .../haskell-modules/hackage-packages.nix      | 82 +------------------
 3 files changed, 8 insertions(+), 133 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index f56cc6a5efe1..d01c215f8c89 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -156,7 +156,6 @@ broken-packages:
   - alure # failure in job https://hydra.nixos.org/build/233230238 at 2023-09-02
   - amazon-emailer # failure in job https://hydra.nixos.org/build/233220018 at 2023-09-02
   - amazon-products # failure in job https://hydra.nixos.org/build/233193877 at 2023-09-02
-  - amazonka-appconfigdata # failure in job https://hydra.nixos.org/build/309811755 at 2025-10-15
   - amazonka-contrib-rds-utils # failure building library in job https://hydra.nixos.org/build/237240275 at 2023-10-21
   - amazonka-dynamodb # failure in job https://hydra.nixos.org/build/295091412 at 2025-04-22
   - amazonka-dynamodb-streams # failure in job https://hydra.nixos.org/build/295091422 at 2025-04-22
@@ -476,7 +475,6 @@ broken-packages:
   - bindings-libv4l2 # failure in job https://hydra.nixos.org/build/233236316 at 2023-09-02
   - bindings-monetdb-mapi # failure in job https://hydra.nixos.org/build/233219584 at 2023-09-02
   - bindings-mpdecimal # failure in job https://hydra.nixos.org/build/233235379 at 2023-09-02
-  - bindings-nettle # failure in job https://hydra.nixos.org/build/309812334 at 2025-10-15
   - bindings-sc3 # failure in job https://hydra.nixos.org/build/233198459 at 2023-09-02
   - bindings-sipc # failure in job https://hydra.nixos.org/build/233219411 at 2023-09-02
   - bindings-wlc # failure in job https://hydra.nixos.org/build/233332720 at 2023-09-02
@@ -604,7 +602,6 @@ broken-packages:
   - buildable # failure in job https://hydra.nixos.org/build/233199077 at 2023-09-02
   - buildbox # failure in job https://hydra.nixos.org/build/233216315 at 2023-09-02
   - builder # failure in job https://hydra.nixos.org/build/233207846 at 2023-09-02
-  - bumper # failure in job https://hydra.nixos.org/build/233234378 at 2023-09-02
   - bunz # failure in job https://hydra.nixos.org/build/233193945 at 2023-09-02
   - bureaucromancy # failure in job https://hydra.nixos.org/build/295092112 at 2025-04-22
   - burst-detection # failure in job https://hydra.nixos.org/build/233254074 at 2023-09-02
@@ -1634,7 +1631,6 @@ broken-packages:
   - encryptable # failure in job https://hydra.nixos.org/build/233215911 at 2023-09-02
   - endo # failure in job https://hydra.nixos.org/build/233222561 at 2023-09-02
   - engine-io # failure in job https://hydra.nixos.org/build/233234034 at 2023-09-02
-  - engineering-units # failure in job https://hydra.nixos.org/build/309813391 at 2025-10-15
   - entwine # failure in job https://hydra.nixos.org/build/233239261 at 2023-09-02
   - enum-text # failure in job https://hydra.nixos.org/build/233194373 at 2023-09-02
   - enum-utf8 # failure in job https://hydra.nixos.org/build/233234628 at 2023-09-02
@@ -2132,9 +2128,7 @@ broken-packages:
   - ghc-dup # failure in job https://hydra.nixos.org/build/233203978 at 2023-09-02
   - ghc-events-analyze # failure in job https://hydra.nixos.org/build/233207621 at 2023-09-02
   - ghc-events-parallel # failure in job https://hydra.nixos.org/build/233218757 at 2023-09-02
-  - ghc-gc-hook # failure in job https://hydra.nixos.org/build/233195053 at 2023-09-02
   - ghc-generic-instances # failure in job https://hydra.nixos.org/build/233259298 at 2023-09-02
-  - ghc-hie # failure in job https://hydra.nixos.org/build/307518574 at 2025-09-19
   - ghc-hotswap # failure in job https://hydra.nixos.org/build/233220146 at 2023-09-02
   - ghc-internal # failure in job https://hydra.nixos.org/build/260723678 at 2024-05-25
   - ghc-justdoit # failure in job https://hydra.nixos.org/build/233221884 at 2023-09-02
@@ -2345,7 +2339,6 @@ broken-packages:
   - gstreamer # failure in job https://hydra.nixos.org/build/233239224 at 2023-09-02
   - GTALib # failure in job https://hydra.nixos.org/build/233250568 at 2023-09-02
   - gtk-helpers # failure in job https://hydra.nixos.org/build/233244213 at 2023-09-02
-  - gtk-strut # failure in job https://hydra.nixos.org/build/307610816 at 2025-09-19
   - gtk-toy # failure in job https://hydra.nixos.org/build/233208132 at 2023-09-02
   - gtk2hs-cast-th # failure in job https://hydra.nixos.org/build/233244841 at 2023-09-02
   - gtk2hs-hello # failure in job https://hydra.nixos.org/build/233232522 at 2023-09-02
@@ -2632,7 +2625,6 @@ broken-packages:
   - haxr-th # failure in job https://hydra.nixos.org/build/233250109 at 2023-09-02
   - hayland # failure in job https://hydra.nixos.org/build/233201482 at 2023-09-02
   - hayoo-cli # failure in job https://hydra.nixos.org/build/233245478 at 2023-09-02
-  - hbcd # failure in job https://hydra.nixos.org/build/309814355 at 2025-10-15
   - hBDD # failure in job https://hydra.nixos.org/build/307518994 at 2025-09-19
   - hBDD-CMUBDD # failure in job https://hydra.nixos.org/build/233210132 at 2023-09-02
   - hBDD-CUDD # failure in job https://hydra.nixos.org/build/233243982 at 2023-09-02
@@ -3158,7 +3150,6 @@ broken-packages:
   - huck # failure in job https://hydra.nixos.org/build/233235354 at 2023-09-02
   - HueAPI # failure in job https://hydra.nixos.org/build/233234528 at 2023-09-02
   - huff # failure in job https://hydra.nixos.org/build/233194394 at 2023-09-02
-  - huffman # failure in job https://hydra.nixos.org/build/233230189 at 2023-09-02
   - HulkImport # failure in job https://hydra.nixos.org/build/233193212 at 2023-09-02
   - hum # failure in job https://hydra.nixos.org/build/233203730 at 2023-09-02
   - human-parse # failure in job https://hydra.nixos.org/build/233212317 at 2023-09-02
@@ -3216,7 +3207,6 @@ broken-packages:
   - hylide # failure in job https://hydra.nixos.org/build/233251582 at 2023-09-02
   - HyloDP # failure in job https://hydra.nixos.org/build/307516072 at 2025-09-19
   - hylolib # failure in job https://hydra.nixos.org/build/233197340 at 2023-09-02
-  - hyper-haskell-server # failure in job https://hydra.nixos.org/build/233244991 at 2023-09-02
   - hyperdrive # failure in job https://hydra.nixos.org/build/233223556 at 2023-09-02
   - hyperfunctions # failure in job https://hydra.nixos.org/build/233195544 at 2023-09-02
   - hypergeomatrix # failure in job https://hydra.nixos.org/build/307610969 at 2025-09-19
@@ -3433,7 +3423,6 @@ broken-packages:
   - joy-rewrite # failure in job https://hydra.nixos.org/build/233201002 at 2023-09-02
   - jpeg # failure in job https://hydra.nixos.org/build/233204056 at 2023-09-02
   - js-good-parts # failure in job https://hydra.nixos.org/build/233198958 at 2023-09-02
-  - jsdom-extras # failure in job https://hydra.nixos.org/build/295094819 at 2025-04-22
   - json-api # failure in job https://hydra.nixos.org/build/233198171 at 2023-09-02
   - json-api-lib # failure in job https://hydra.nixos.org/build/233210901 at 2023-09-02
   - json-assertions # failure in job https://hydra.nixos.org/build/233196774 at 2023-09-02
@@ -3449,7 +3438,6 @@ broken-packages:
   - json-pointy # failure in job https://hydra.nixos.org/build/233255533 at 2023-09-02
   - json-python # failure in job https://hydra.nixos.org/build/233200964 at 2023-09-02
   - json-qq # failure in job https://hydra.nixos.org/build/233196259 at 2023-09-02
-  - json-rpc # failure in job https://hydra.nixos.org/build/309815009 at 2025-10-15
   - json-rpc-generic # failure in job https://hydra.nixos.org/build/233201371 at 2023-09-02
   - json-rpc-server # failure in job https://hydra.nixos.org/build/233201284 at 2023-09-02
   - json-schema # failure in job https://hydra.nixos.org/build/303231342 at 2025-07-27
@@ -3809,7 +3797,6 @@ broken-packages:
   - local-address # failure in job https://hydra.nixos.org/build/233247765 at 2023-09-02
   - located # failure in job https://hydra.nixos.org/build/233234945 at 2023-09-02
   - located-monad-logger # failure in job https://hydra.nixos.org/build/233194551 at 2023-09-02
-  - locators # failure in job https://hydra.nixos.org/build/309815296 at 2025-10-15
   - loch # failure in job https://hydra.nixos.org/build/233248876 at 2023-09-02
   - log-effect # failure in job https://hydra.nixos.org/build/233211329 at 2023-09-02
   - log-warper # failure in job https://hydra.nixos.org/build/233220417 at 2023-09-02
@@ -3853,7 +3840,6 @@ broken-packages:
   - lsfrom # failure in job https://hydra.nixos.org/build/233211705 at 2023-09-02
   - lsh # failure in job https://hydra.nixos.org/build/233256686 at 2023-09-02
   - lsql-csv # failure in job https://hydra.nixos.org/build/307520164 at 2025-09-19
-  - ltext # failure in job https://hydra.nixos.org/build/309815332 at 2025-10-15
   - lti13 # failure in job https://hydra.nixos.org/build/252715722 at 2024-03-16
   - ltiv1p1 # failure in job https://hydra.nixos.org/build/233200883 at 2023-09-02
   - ltk # failure in job https://hydra.nixos.org/build/233244152 at 2023-09-02
@@ -3864,7 +3850,6 @@ broken-packages:
   - lucid-aria # failure in job https://hydra.nixos.org/build/233231489 at 2023-09-02
   - lucid-hyperscript # failure in job https://hydra.nixos.org/build/233191616 at 2023-09-02
   - lucid2-htmx # failure in job https://hydra.nixos.org/build/233196674 at 2023-09-02
-  - luhn # failure in job https://hydra.nixos.org/build/233237661 at 2023-09-02
   - luis-client # failure in job https://hydra.nixos.org/build/233244540 at 2023-09-02
   - luka # failure in job https://hydra.nixos.org/build/233235403 at 2023-09-02
   - luminance # failure in job https://hydra.nixos.org/build/233233551 at 2023-09-02
@@ -4070,7 +4055,6 @@ broken-packages:
   - moffy-samples-gtk4-run # failure in job https://hydra.nixos.org/build/295095458 at 2025-04-22
   - mohws # failure in job https://hydra.nixos.org/build/233246088 at 2023-09-02
   - mollie-api-haskell # failure in job https://hydra.nixos.org/build/233200867 at 2023-09-02
-  - monad-abort-fd # failure in job https://hydra.nixos.org/build/309815545 at 2025-10-15
   - monad-atom # failure in job https://hydra.nixos.org/build/233243367 at 2023-09-02
   - monad-atom-simple # failure in job https://hydra.nixos.org/build/233259038 at 2023-09-02
   - monad-branch # failure in job https://hydra.nixos.org/build/233251253 at 2023-09-02
@@ -4406,7 +4390,6 @@ broken-packages:
   - nyan-interpolation-core # failure in job https://hydra.nixos.org/build/295095752 at 2025-04-22
   - nylas # failure in job https://hydra.nixos.org/build/233193540 at 2023-09-02
   - o-clock # failure in job https://hydra.nixos.org/build/307520711 at 2025-09-19
-  - oalg-base # failure in job https://hydra.nixos.org/build/295095765 at 2025-04-22
   - oanda-rest-api # failure in job https://hydra.nixos.org/build/233250190 at 2023-09-02
   - oasis-xrd # failure in job https://hydra.nixos.org/build/233199264 at 2023-09-02
   - oauthenticated # failure in job https://hydra.nixos.org/build/233257682 at 2023-09-02
@@ -4883,7 +4866,6 @@ broken-packages:
   - polysemy-log-co # failure in job https://hydra.nixos.org/build/307521087 at 2025-09-19
   - polysemy-managed # failure in job https://hydra.nixos.org/build/233221190 at 2023-09-02
   - polysemy-optics # failure in job https://hydra.nixos.org/build/233219159 at 2023-09-02
-  - polysemy-readline # failure in job https://hydra.nixos.org/build/233219007 at 2023-09-02
   - polysemy-req # failure in job https://hydra.nixos.org/build/233224435 at 2023-09-02
   - polysemy-several # failure in job https://hydra.nixos.org/build/233216921 at 2023-09-02
   - polysemy-socket # failure in job https://hydra.nixos.org/build/233195754 at 2023-09-02
@@ -5102,7 +5084,6 @@ broken-packages:
   - pushbullet-types # failure in job https://hydra.nixos.org/build/233242388 at 2023-09-02
   - pusher-haskell # failure in job https://hydra.nixos.org/build/233201954 at 2023-09-02
   - pusher-ws # failure in job https://hydra.nixos.org/build/233204133 at 2023-09-02
-  - pushme # failure in job https://hydra.nixos.org/build/233212481 at 2023-09-02
   - pushover # failure in job https://hydra.nixos.org/build/252739908 at 2024-03-16
   - putlenses # failure in job https://hydra.nixos.org/build/233197372 at 2023-09-02
   - puzzle-draw # failure in job https://hydra.nixos.org/build/233204953 at 2023-09-02
@@ -5697,7 +5678,6 @@ broken-packages:
   - shoap # failure in job https://hydra.nixos.org/build/233207909 at 2023-09-02
   - shopify # failure in job https://hydra.nixos.org/build/233221330 at 2023-09-02
   - shortbytestring # failure in job https://hydra.nixos.org/build/233216026 at 2023-09-02
-  - shortcut-links # failure in job https://hydra.nixos.org/build/233217442 at 2023-09-02
   - shorten-strings # failure in job https://hydra.nixos.org/build/233247947 at 2023-09-02
   - show-prettyprint # failure in job https://hydra.nixos.org/build/233213552 at 2023-09-02
   - show-type # failure in job https://hydra.nixos.org/build/233225756 at 2023-09-02
@@ -5776,7 +5756,6 @@ broken-packages:
   - sized-grid # failure in job https://hydra.nixos.org/build/233239056 at 2023-09-02
   - sized-types # failure in job https://hydra.nixos.org/build/233244977 at 2023-09-02
   - sized-vector # failure in job https://hydra.nixos.org/build/233227779 at 2023-09-02
-  - sizes # failure in job https://hydra.nixos.org/build/307521947 at 2025-09-19
   - sjsp # failure in job https://hydra.nixos.org/build/233225141 at 2023-09-02
   - SJW # failure in job https://hydra.nixos.org/build/233209689 at 2023-09-02
   - skeletal-set # failure in job https://hydra.nixos.org/build/233254711 at 2023-09-02
@@ -5862,7 +5841,6 @@ broken-packages:
   - snaplet-ses-html # failure in job https://hydra.nixos.org/build/252718019 at 2024-03-16
   - snaplet-sqlite-simple # failure in job https://hydra.nixos.org/build/252738602 at 2024-03-16
   - snaplet-typed-sessions # failure in job https://hydra.nixos.org/build/252724459 at 2024-03-16
-  - snappy # failure in job https://hydra.nixos.org/build/309817105 at 2025-10-15
   - snappy-conduit # failure in job https://hydra.nixos.org/build/233196865 at 2023-09-02
   - snelstart-import # failure in job https://hydra.nixos.org/build/295097114 at 2025-04-22
   - SNet # failure in job https://hydra.nixos.org/build/233225638 at 2023-09-02
@@ -5909,7 +5887,6 @@ broken-packages:
   - SpatialMath # failure in job https://hydra.nixos.org/build/237243985 at 2023-10-21
   - special-functors # failure in job https://hydra.nixos.org/build/233215268 at 2023-09-02
   - special-keys # failure in job https://hydra.nixos.org/build/233191988 at 2023-09-02
-  - species # failure in job https://hydra.nixos.org/build/307522048 at 2025-09-19
   - spectacle # failure in job https://hydra.nixos.org/build/233207488 at 2023-09-02
   - speculation # failure in job https://hydra.nixos.org/build/233211559 at 2023-09-02
   - sphinx-cli # failure in job https://hydra.nixos.org/build/295097187 at 2025-04-22
@@ -6250,7 +6227,6 @@ broken-packages:
   - telega # failure in job https://hydra.nixos.org/build/233239016 at 2023-09-02
   - telegram # failure in job https://hydra.nixos.org/build/233203974 at 2023-09-02
   - telegram-api # failure in job https://hydra.nixos.org/build/233255927 at 2023-09-02
-  - telegram-bot-simple # failure in job https://hydra.nixos.org/build/309817498 at 2025-10-15
   - telegram-types # failure in job https://hydra.nixos.org/build/233598183 at 2023-09-02
   - telegraph # failure in job https://hydra.nixos.org/build/233213772 at 2023-09-02
   - teleport # failure in job https://hydra.nixos.org/build/233194305 at 2023-09-02
@@ -6329,7 +6305,6 @@ broken-packages:
   - text-register-machine # failure in job https://hydra.nixos.org/build/233239758 at 2023-09-02
   - text-render # failure in job https://hydra.nixos.org/build/252713121 at 2024-03-16
   - text-replace # failure in job https://hydra.nixos.org/build/252727577 at 2024-03-16
-  - text-rope-zipper # failure in job https://hydra.nixos.org/build/307522479 at 2025-09-19
   - text-stream-decode # failure in job https://hydra.nixos.org/build/233237533 at 2023-09-02
   - text-trie # failure in job https://hydra.nixos.org/build/233231841 at 2023-09-02
   - text-utf7 # failure in job https://hydra.nixos.org/build/233254420 at 2023-09-02
@@ -6589,7 +6564,6 @@ broken-packages:
   - typed-encoding # failure in job https://hydra.nixos.org/build/233208093 at 2023-09-02
   - typed-gui # failure in job https://hydra.nixos.org/build/309817848 at 2025-10-15
   - typed-process-effectful # failure in job https://hydra.nixos.org/build/236684332 at 2023-10-04
-  - typed-protocols # failure in job https://hydra.nixos.org/build/307522744 at 2025-09-19
   - typed-session # failure in job https://hydra.nixos.org/build/270089993 at 2024-08-31
   - typed-session-state-algorithm # failure in job https://hydra.nixos.org/build/273462641 at 2024-10-01
   - typed-spreadsheet # failure in job https://hydra.nixos.org/build/233248967 at 2023-09-02
@@ -6660,7 +6634,6 @@ broken-packages:
   - universal-binary # failure in job https://hydra.nixos.org/build/233240583 at 2023-09-02
   - universe-instances-base # failure in job https://hydra.nixos.org/build/233197845 at 2023-09-02
   - universe-instances-trans # failure in job https://hydra.nixos.org/build/233235623 at 2023-09-02
-  - universum # failure in job https://hydra.nixos.org/build/307522842 at 2025-09-19
   - unix-handle # failure in job https://hydra.nixos.org/build/233233273 at 2023-09-02
   - unix-memory # failure in job https://hydra.nixos.org/build/252735802 at 2024-03-16
   - unix-process-conduit # failure in job https://hydra.nixos.org/build/233191509 at 2023-09-02
@@ -6722,7 +6695,6 @@ broken-packages:
   - util-primitive # failure in job https://hydra.nixos.org/build/233258861 at 2023-09-02
   - uu-cco # failure in job https://hydra.nixos.org/build/233259027 at 2023-09-02
   - uuagc-bootstrap # failure in job https://hydra.nixos.org/build/233254123 at 2023-09-02
-  - uuagc-cabal # failure in job https://hydra.nixos.org/build/307522924 at 2025-09-19
   - uuagc-diagrams # failure in job https://hydra.nixos.org/build/233247645 at 2023-09-02
   - uuid-aeson # failure in job https://hydra.nixos.org/build/233219695 at 2023-09-02
   - uusi # failure in job https://hydra.nixos.org/build/307522902 at 2025-09-19
@@ -7016,7 +6988,6 @@ broken-packages:
   - xml-conduit-parse # failure in job https://hydra.nixos.org/build/233200360 at 2023-09-02
   - xml-conduit-selectors # failure in job https://hydra.nixos.org/build/233223331 at 2023-09-02
   - xml-conduit-stylist # failure in job https://hydra.nixos.org/build/233226507 at 2023-09-02
-  - xml-conduit-writer # failure in job https://hydra.nixos.org/build/307611574 at 2025-09-19
   - xml-extractors # failure in job https://hydra.nixos.org/build/252718569 at 2024-03-16
   - xml-html-conduit-lens # failure in job https://hydra.nixos.org/build/233238471 at 2023-09-02
   - xml-indexed-cursor # failure in job https://hydra.nixos.org/build/295098303 at 2025-04-22
@@ -7052,7 +7023,6 @@ broken-packages:
   - xxhash # failure in job https://hydra.nixos.org/build/233240335 at 2023-09-02
   - xz # failure in job https://hydra.nixos.org/build/307523211 at 2025-09-19
   - y0l0bot # failure in job https://hydra.nixos.org/build/233212722 at 2023-09-02
-  - yabi # failure in job https://hydra.nixos.org/build/309818284 at 2025-10-15
   - yabi-muno # failure in job https://hydra.nixos.org/build/233246871 at 2023-09-02
   - yackage # failure in job https://hydra.nixos.org/build/233213393 at 2023-09-02
   - YACPong # failure in job https://hydra.nixos.org/build/233203317 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index e2b564c05b02..a60883c323bb 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -294,7 +294,6 @@ dont-distribute-packages:
  - bits-extra
  - bittorrent
  - bla
- - blacktip
  - blakesum-demo
  - Blammo
  - Blammo-wai
@@ -607,6 +606,7 @@ dont-distribute-packages:
  - cprng-aes
  - cprng-aes-effect
  - cql-io-tinylog
+ - cql_4_1_0_0
  - cqrs-example
  - cqrs-memory
  - cqrs-postgresql
@@ -770,7 +770,7 @@ dont-distribute-packages:
  - distribution-plot
  - dixi
  - dl-fedora
- - dl-fedora_2_1
+ - dl-fedora_2_1_1
  - dmenu-pkill
  - dmenu-pmount
  - dmenu-search
@@ -786,7 +786,6 @@ dont-distribute-packages:
  - DocTest
  - dojang
  - DOM
- - dom-parser
  - domaindriven
  - dormouse-client
  - dovetail
@@ -1250,7 +1249,6 @@ dont-distribute-packages:
  - gtfs
  - gtfs-realtime
  - gtk-serialized-event
- - gtk-sni-tray
  - gtk2hs-cast-glade
  - gtk2hs-cast-gnomevfs
  - gtk2hs-cast-gtk
@@ -1292,7 +1290,6 @@ dont-distribute-packages:
  - hake
  - hakyll-elm
  - hakyll-ogmarkup
- - hakyll-shortcut-links
  - halberd
  - halide-arrayfire
  - halide-JuicyPixels
@@ -1332,7 +1329,6 @@ dont-distribute-packages:
  - HarmTrace
  - haroonga-httpd
  - has-th
- - hasbolt
  - hascat
  - hascat-lib
  - hascat-setup
@@ -1352,7 +1348,6 @@ dont-distribute-packages:
  - haskell-admin-managed-functions
  - haskell-aliyun
  - haskell-bitmex-client
- - haskell-debug-adapter
  - haskell-debugger
  - haskell-docs
  - haskell-eigen-util
@@ -1685,6 +1680,9 @@ dont-distribute-packages:
  - hsql-odbc
  - hsql-postgresql
  - hsql-sqlite3
+ - hsqml-datamodel-vinyl
+ - hsqml-demo-morris
+ - hsqml-morris
  - hsreadability
  - hssourceinfo
  - hssqlppp-th
@@ -1771,6 +1769,7 @@ dont-distribute-packages:
  - hylotab
  - hyloutils
  - hyperbole
+ - hyperbole_0_5_0
  - hyperpublic
  - ide-backend
  - ide-backend-server
@@ -1810,7 +1809,6 @@ dont-distribute-packages:
  - indentation-trifecta
  - indexation
  - IndexedList
- - indieweb-algorithms
  - indigo
  - inferno-core
  - inferno-lsp
@@ -2068,7 +2066,6 @@ dont-distribute-packages:
  - librato
  - libxml-enumerator
  - lifted-base-tf
- - lifted-stm
  - lightning-haskell
  - lightstep-haskell
  - lighttpd-conf
@@ -2281,7 +2278,6 @@ dont-distribute-packages:
  - mole
  - monad-connect
  - monad-exception
- - monad-finally
  - monad-http
  - monad-state
  - monad-stlike-stm
@@ -2483,7 +2479,6 @@ dont-distribute-packages:
  - nyan-interpolation-simple
  - nymphaea
  - nyx-game
- - oalg-abg
  - oath
  - oauth2-jwt-bearer
  - obdd
@@ -2759,6 +2754,7 @@ dont-distribute-packages:
  - prometheus-proc
  - propane
  - proplang
+ - PropRatt
  - prosidyc
  - proto-lens-descriptors
  - protobuf-native
@@ -2908,10 +2904,6 @@ dont-distribute-packages:
  - regions-monadsfd
  - regions-monadstf
  - regions-mtl
- - registry
- - registry-aeson
- - registry-hedgehog
- - registry-hedgehog-aeson
  - regular-extras
  - regular-web
  - regular-xmlpickler
@@ -3269,9 +3261,7 @@ dont-distribute-packages:
  - snaplet-stripe
  - snaplet-tasks
  - snaplet-wordpress
- - snappy-framing
  - snappy-iteratee
- - snappy-lazy
  - sndfile-enumerators
  - sneakyterm
  - sneathlane-haste
@@ -3430,7 +3420,6 @@ dont-distribute-packages:
  - systemstats
  - t3-client
  - ta
- - taffybar
  - tag-stream
  - tagged-list
  - tagged-th
@@ -3471,8 +3460,6 @@ dont-distribute-packages:
  - telegram-raw-api
  - ten-lens
  - ten-unordered-containers
- - tensorflow-records
- - tensorflow-records-conduit
  - terminal-text
  - terrahs
  - test-sandbox-compose
@@ -3597,7 +3584,6 @@ dont-distribute-packages:
  - type-sub-th
  - TypeClass
  - typed-encoding-encoding
- - typed-protocols-doc
  - typed-streams
  - typedflow
  - TypeIlluminator
@@ -3669,7 +3655,6 @@ dont-distribute-packages:
  - uu-cco-hut-parsing
  - uu-cco-uu-parsinglib
  - uu-options
- - uuagc
  - uuid-crypto
  - uvector-algorithms
  - v4l2
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 72e711ec6305..33c43a8503f5 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -36082,6 +36082,7 @@ self: {
       ];
       description = "Property-based testing framework for testing asynchronous FRP programs";
       license = lib.licensesSpdx."BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -61442,8 +61443,6 @@ self: {
       ];
       description = "Amazon AppConfig Data SDK";
       license = lib.licensesSpdx."MPL-2.0";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -105503,8 +105502,6 @@ self: {
       ];
       description = "bindings to nettle crypto library";
       license = lib.licenses.gpl3Only;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { inherit (pkgs) nettle; };
 
@@ -109579,7 +109576,6 @@ self: {
       ];
       description = "Decentralized, k-ordered unique ID generator";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -119471,9 +119467,7 @@ self: {
       ];
       description = "Automatically bump package versions, also transitively";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "bumper";
-      broken = true;
     }
   ) { };
 
@@ -201528,7 +201522,6 @@ self: {
       ];
       description = "Simple monadic DOM parser";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -215614,8 +215607,6 @@ self: {
       libraryHaskellDepends = [ base ];
       description = "A numeric type for managing and automating engineering units";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -258860,8 +258851,6 @@ self: {
       description = "GHC garbage collection hook";
       license = lib.licenses.bsd3;
       badPlatforms = lib.platforms.darwin;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -259038,8 +259027,6 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "HIE-file parsing machinery that supports multiple versions of GHC";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -286326,7 +286313,6 @@ self: {
       description = "A standalone StatusNotifierItem/AppIndicator tray";
       license = lib.licenses.bsd3;
       badPlatforms = lib.platforms.darwin;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "gtk-sni-tray-standalone";
     }
   ) { inherit (pkgs) gtk3; };
@@ -286357,8 +286343,6 @@ self: {
       ];
       description = "Library for creating strut windows with gi-gtk";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -294138,7 +294122,6 @@ self: {
       ];
       description = "Use shortcut-links in markdown file for Hakyll";
       license = lib.licensesSpdx."MPL-2.0";
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -298895,7 +298878,6 @@ self: {
       ];
       description = "Haskell driver for Neo4j 3+ (BOLT protocol)";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -302444,7 +302426,6 @@ self: {
       ];
       description = "Haskell Debug Adapter";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "haskell-debug-adapter";
     }
   ) { };
@@ -314840,8 +314821,6 @@ self: {
       ];
       description = "Packed binary-coded decimal (BCD) serialization";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -363214,8 +363193,6 @@ self: {
       ];
       description = "Pure Haskell implementation of the Huffman encoding algorithm";
       license = lib.licensesSpdx."BSD-2-Clause";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -369967,9 +369944,7 @@ self: {
       ];
       description = "Server back-end for the HyperHaskell graphical Haskell interpreter";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "hyper-haskell-server";
-      broken = true;
     }
   ) { };
 
@@ -377619,7 +377594,6 @@ self: {
       ];
       description = "A collection of implementations of IndieWeb algorithms";
       license = lib.licenses.publicDomain;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -391406,8 +391380,6 @@ self: {
       ];
       description = "Convenience utilities for JSDOM";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -392638,8 +392610,6 @@ self: {
       ];
       description = "Fully-featured JSON-RPC 2.0 library";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -419358,7 +419328,6 @@ self: {
       ];
       description = "STM operations lifted through monad transformer stacks";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -426984,8 +426953,6 @@ self: {
       ];
       description = "Human exchangable identifiers and locators";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -431395,9 +431362,7 @@ self: {
       ];
       description = "Parameterized file evaluator";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "ltext";
-      broken = true;
     }
   ) { };
 
@@ -432320,8 +432285,6 @@ self: {
       ];
       description = "An implementation of Luhn's check digit algorithm";
       license = lib.licensesSpdx."BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -453906,8 +453869,6 @@ self: {
       ];
       description = "A better error monad transformer";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -454703,7 +454664,6 @@ self: {
       ];
       description = "Guard monadic computations with cleanup actions";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -486042,7 +486002,6 @@ self: {
       ];
       description = "Finitely generated abelian groups";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -486075,8 +486034,6 @@ self: {
       ];
       description = "Algebraic structures on oriented entities and limits as a tool kit to solve algebraic problems";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -528630,9 +528587,7 @@ self: {
       ];
       description = "Readline effect for polysemy";
       license = lib.licensesSpdx."BSD-2-Clause";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "echo-repl";
-      broken = true;
     }
   ) { };
 
@@ -549208,9 +549163,7 @@ self: {
       ];
       description = "Synchronize multiple filesets across machines using rsync";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "pushme";
-      broken = true;
     }
   ) { };
 
@@ -568358,7 +568311,6 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "data structure for assembling components";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -568419,7 +568371,6 @@ self: {
       ];
       description = "Aeson encoders / decoders";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -568486,7 +568437,6 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "utilities to work with Hedgehog generators and `registry`";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -568564,7 +568514,6 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "Hedgehog generators for Aeson";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -610143,8 +610092,6 @@ self: {
       ];
       description = "Link shortcuts for use in text markup";
       license = lib.licensesSpdx."MPL-2.0";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -616147,9 +616094,7 @@ self: {
       ];
       description = "Recursively show space (size and i-nodes) used in subdirectories";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "sizes";
-      broken = true;
     }
   ) { };
 
@@ -623502,8 +623447,6 @@ self: {
       ];
       description = "Fast Haskell bindings to Google’s Snappy compression library";
       license = lib.licensesSpdx."Apache-2.0";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { inherit (pkgs) snappy; };
 
@@ -623619,7 +623562,6 @@ self: {
       ];
       description = "Snappy Framing Format in Haskell";
       license = lib.licenses.mpl20;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -623698,7 +623640,6 @@ self: {
       ];
       description = "Lazy bytestring compression and decompression";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -628145,8 +628086,6 @@ self: {
       ];
       description = "Computational combinatorial species";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -655821,7 +655760,6 @@ self: {
       description = "A desktop bar similar to xmobar, but with more GUI";
       license = lib.licensesSpdx."BSD-3-Clause";
       badPlatforms = lib.platforms.darwin;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "taffybar";
       maintainers = [ lib.maintainers.rvl ];
     }
@@ -663009,8 +662947,6 @@ self: {
       ];
       description = "Easy to use library for building Telegram bots";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -665305,7 +665241,6 @@ self: {
       ];
       description = "Encoder and decoder for the TensorFlow \"TFRecords\" format";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -665337,7 +665272,6 @@ self: {
       ];
       description = "Conduit wrappers for TensorFlow.Records.";
       license = lib.licenses.asl20;
-      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -669965,8 +669899,6 @@ self: {
       ];
       description = "2D text zipper based on text-rope";
       license = lib.licensesSpdx."Apache-2.0";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -692712,8 +692644,6 @@ self: {
       doHaddock = false;
       description = "A framework for strongly typed protocols";
       license = lib.licensesSpdx."Apache-2.0";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -692791,7 +692721,6 @@ self: {
       ];
       description = "Derive documentation from typed-protocols source code";
       license = lib.licensesSpdx."Apache-2.0";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "typed-protocols-doc-demo";
     }
   ) { };
@@ -699397,8 +699326,6 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "Custom prelude used in Serokell";
       license = lib.licensesSpdx."MIT";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -703986,7 +703913,6 @@ self: {
       ];
       description = "Attribute Grammar System of Universiteit Utrecht";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "uuagc";
     }
   ) { };
@@ -704068,8 +703994,6 @@ self: {
       ];
       description = "Cabal plugin for UUAGC";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -732534,8 +732458,6 @@ self: {
       ];
       description = "Warm and fuzzy creation of XML documents";
       license = lib.licensesSpdx."MIT";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
@@ -736026,9 +735948,7 @@ self: {
       ];
       description = "Yet Another Brainfuck Interpreter";
       license = lib.licenses.mit;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "yabi";
-      broken = true;
     }
   ) { };
 
