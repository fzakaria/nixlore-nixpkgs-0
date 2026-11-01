From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages: Regenerate transitive broken packages
Date: Sun, 01 Nov 2026 13:01:36 +0000
Message-ID: <581743.patch.50e61f5c07b1@nixpkgs.nixlore.dev>
In-Reply-To: <581743@nixpkgs.nixlore.dev>
References: <581743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581743/commits/50e61f5c07b1e9f1011bd74d10f97c92da76891d
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../transitive-broken.yaml                    | 69 +++++++++++++++++++
 .../haskell-modules/hackage-packages.nix      | 69 +++++++++++++++++++
 2 files changed, 138 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 3c0778f58658..af352441cfcb 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -108,6 +108,7 @@ dont-distribute-packages:
  - ApplePush
  - approx-rand-test
  - arbor-monad-metric-datadog
+ - arbtt
  - archive-tar-bytestring
  - archlinux-web
  - arduino-copilot
@@ -213,6 +214,7 @@ dont-distribute-packages:
  - battleships
  - bayes-stack
  - bbi
+ - bcp47-orphans
  - bdcs
  - bdcs-api
  - beam-th
@@ -281,6 +283,7 @@ dont-distribute-packages:
  - bitly-cli
  - bitmaps
  - bittorrent
+ - bizzlelude
  - bla
  - blakesum-demo
  - Blammo
@@ -333,6 +336,9 @@ dont-distribute-packages:
  - btc-lsp
  - btree
  - buchhaltung
+ - bugsnag
+ - bugsnag-wai
+ - bugsnag-yesod
  - buildbox-tools
  - buildwrapper
  - bulletproofs
@@ -354,6 +360,7 @@ dont-distribute-packages:
  - cabalrpmdeps
  - cadence
  - caffegraph
+ - cairo-appbase
  - cake
  - cakyrespa
  - cal3d-examples
@@ -417,7 +424,9 @@ dont-distribute-packages:
  - charade
  - chart-cli
  - Chart-fltkhs
+ - Chart-gtk
  - chart-svg-various
+ - Chart-tests
  - chart-unit
  - chassis
  - chatty
@@ -448,6 +457,7 @@ dont-distribute-packages:
  - claferIG
  - claferwiki
  - clash
+ - clash-lib-hedgehog
  - classify-frog
  - classy-effects
  - classy-effects-th
@@ -631,6 +641,7 @@ dont-distribute-packages:
  - csv-enumerator
  - ctpl
  - cube
+ - curryer
  - curryer-rpc
  - cv-combinators
  - cypher
@@ -729,6 +740,7 @@ dont-distribute-packages:
  - dhscanner-kbapi
  - dhscanner-kbgen
  - dia-functions
+ - diagrams-gtk
  - diagrams-html5
  - diagrams-reflex
  - diagrams-wx
@@ -853,6 +865,9 @@ dont-distribute-packages:
  - ersatz-viz
  - esotericbot
  - EsounD
+ - esqueleto
+ - esqueleto-compat
+ - esqueleto-postgis
  - esqueleto-streaming
  - estreps
  - Etage-Graph
@@ -909,6 +924,7 @@ dont-distribute-packages:
  - factual-api
  - fadno
  - FailureT
+ - fakedata
  - fallingblocks
  - family-tree
  - fast-arithmetic
@@ -949,6 +965,7 @@ dont-distribute-packages:
  - ffmpeg-tutorials
  - ficketed
  - FieldTrip
+ - file-modules
  - filepath-crypto
  - filepath-io-access
  - filesystem-enumerator
@@ -961,6 +978,7 @@ dont-distribute-packages:
  - finite-table
  - FiniteCategories
  - FiniteMap
+ - firefly
  - firstify
  - FirstOrderTheory
  - fishfood
@@ -1096,6 +1114,7 @@ dont-distribute-packages:
  - geolite-csv
  - geomancy-layout
  - getemx
+ - ghc-core
  - ghc-dump-util
  - ghc-imported-from
  - ghc-instances
@@ -1229,7 +1248,11 @@ dont-distribute-packages:
  - gstorable
  - gtfs
  - gtfs-realtime
+ - gtk
+ - gtk-jsinput
  - gtk-serialized-event
+ - gtk-simple-list-view
+ - gtk-toggle-button-list
  - gtk2hs-cast-glade
  - gtk2hs-cast-gnomevfs
  - gtk2hs-cast-gtk
@@ -1384,6 +1407,7 @@ dont-distribute-packages:
  - haskoin-crypto
  - haskoin-protocol
  - haskoin-script
+ - haskoin-wallet
  - haskoon
  - haskoon-httpspec
  - haskoon-salvia
@@ -1430,6 +1454,7 @@ dont-distribute-packages:
  - hcg-minus-cairo
  - hcheat
  - hcheckers
+ - hcoord
  - hcube
  - hdbi
  - hdbi-conduit
@@ -1440,14 +1465,17 @@ dont-distribute-packages:
  - hdirect
  - hdocs
  - hdph
+ - headroom
  - heart-app
  - heatitup
+ - heatshrink
  - heavy-log-shortcuts
  - heavy-logger
  - heavy-logger-amazon
  - heavy-logger-instances
  - hecc
  - hedgehog-checkers-lens
+ - hedgehog-fakedata
  - hedgehog-gen-json
  - Hedi
  - hedis-pile
@@ -1510,6 +1538,7 @@ dont-distribute-packages:
  - HiggsSet
  - highjson-swagger
  - highjson-th
+ - highlighter2
  - himpy
  - hinduce-classifier
  - hinduce-classifier-decisiontree
@@ -1551,8 +1580,10 @@ dont-distribute-packages:
  - hmeap-utils
  - hmep
  - HMock
+ - hmp3-ng
  - hMPC
  - hmt-diagrams
+ - hnix-store-db
  - HNM
  - hnormalise
  - hob
@@ -1590,6 +1621,7 @@ dont-distribute-packages:
  - hpaste
  - hpath-directory
  - hpath-io
+ - hpc-threshold
  - hpc-tracer
  - hPDB
  - hPDB-examples
@@ -1622,6 +1654,7 @@ dont-distribute-packages:
  - hs-functors
  - hs-gen-iface
  - hs-ix
+ - hs-opentelemetry-instrumentation-persistent-mysql
  - hs-profunctors
  - hs-sdl-term-emulator
  - hs2ats
@@ -1689,6 +1722,7 @@ dont-distribute-packages:
  - http-enumerator
  - http-response-decoder
  - http-tower-hs
+ - http-trace
  - http2-client-grpc
  - http2-grpc-proto-lens
  - http2-grpc-proto3-wire
@@ -1785,6 +1819,7 @@ dont-distribute-packages:
  - indentation-trifecta
  - indexation
  - IndexedList
+ - indian-language-font-converter
  - indigo
  - inferno-core
  - inferno-lsp
@@ -1890,6 +1925,7 @@ dont-distribute-packages:
  - JsonGrammar
  - jsons-to-schema
  - jspath
+ - juandelacosa
  - JunkDB-driver-gdbm
  - JunkDB-driver-hashtables
  - JuPyTer-notebook
@@ -1949,6 +1985,7 @@ dont-distribute-packages:
  - koji-install
  - koji-tool
  - korfu
+ - krank
  - ks-test
  - ktx-font
  - kubernetes-client
@@ -1962,6 +1999,8 @@ dont-distribute-packages:
  - laika
  - lambda-devs
  - lambda-options
+ - lambdabot
+ - lambdabot-novelty-plugins
  - lambdabot-zulip
  - lambdacat
  - lambdacms-media
@@ -2022,6 +2061,7 @@ dont-distribute-packages:
  - legion-extra
  - leksah
  - leksah-server
+ - lens-regex-pcre
  - lens-utils
  - lenz
  - lenz-mtl
@@ -2038,6 +2078,7 @@ dont-distribute-packages:
  - liblawless
  - liblinear-enumerator
  - libmolude
+ - libnotify
  - libraft
  - librarian
  - libxml-enumerator
@@ -2088,6 +2129,7 @@ dont-distribute-packages:
  - log-utils
  - log4hs
  - logging-effect-extra
+ - logic-TPTP
  - LogicGrowsOnTrees
  - LogicGrowsOnTrees-MPI
  - LogicGrowsOnTrees-network
@@ -2211,6 +2253,7 @@ dont-distribute-packages:
  - Mhailist
  - Michelangelo
  - micro-gateway
+ - microformats2-parser
  - microformats2-types
  - MicrosoftTranslator
  - midimory
@@ -2222,6 +2265,7 @@ dont-distribute-packages:
  - minimung
  - minioperational
  - minirotate
+ - misfortune
  - mismi-kernel
  - mismi-s3-core
  - miss
@@ -2347,6 +2391,8 @@ dont-distribute-packages:
  - mxnet-nn
  - mysnapsession-example
  - mysql-haskell-openssl
+ - mysql-json-table
+ - mysql-simple
  - mysql-simple-typed
  - myTestlll
  - mywatch
@@ -2360,6 +2406,7 @@ dont-distribute-packages:
  - national-australia-bank
  - nats-queue
  - natural-number
+ - nc-indicators
  - NearContextAlgebra
  - nemesis-titan
  - nerf
@@ -2488,6 +2535,7 @@ dont-distribute-packages:
  - order-maintenance
  - org-mode-lucid
  - orgstat
+ - osdkeys
  - osm-download
  - otp-authenticator
  - overeasy
@@ -2536,6 +2584,8 @@ dont-distribute-packages:
  - pcapng
  - pcf
  - PCLT-DB
+ - pcre-heavy
+ - pcre-less
  - pdf-slave
  - pdfname
  - pdfsplit
@@ -2561,7 +2611,11 @@ dont-distribute-packages:
  - persistent-hssqlppp
  - persistent-iproute
  - persistent-map
+ - persistent-mysql
+ - persistent-pagination
  - persistent-protobuf
+ - persistent-sql-lifted
+ - persistent-typed-db
  - persona-idp
  - peyotls
  - peyotls-codec
@@ -2571,6 +2625,7 @@ dont-distribute-packages:
  - pgmq-hasql
  - pgmq-migration
  - phatsort
+ - phizzle
  - phladiprelio-general-shared
  - phladiprelio-general-simple
  - phladiprelio-ukrainian-shared
@@ -2760,6 +2815,7 @@ dont-distribute-packages:
  - qd-vec
  - qhull
  - qnap-decrypt
+ - qr
  - qr-repa
  - qtah-cpp-qt5
  - qtah-cpp-qt6
@@ -2781,6 +2837,7 @@ dont-distribute-packages:
  - quickcheck-poly
  - quickcheck-regex
  - quickcheck-relaxng
+ - quickcheck-string-random
  - quicktest
  - quipper
  - quipper-algorithms
@@ -2803,6 +2860,7 @@ dont-distribute-packages:
  - quiver-interleave
  - quiver-sort
  - qux
+ - r3x-haskell-sdk
  - rail-compiler-editor
  - rails-session
  - rainbow-tests
@@ -2867,6 +2925,7 @@ dont-distribute-packages:
  - refurb
  - reg-alloc-graph-color
  - regex-deriv
+ - regex-easy
  - regex-genex
  - regex-pcre-text
  - regex-pderiv
@@ -2916,6 +2975,7 @@ dont-distribute-packages:
  - retroclash-sim
  - rewrite
  - rewriting
+ - rex
  - rezoom
  - rfc-env
  - rfc-http-client
@@ -3176,6 +3236,7 @@ dont-distribute-packages:
  - siren-json
  - sirkel
  - sized
+ - sizes
  - skeleton
  - skeletons
  - skylark-client
@@ -3320,6 +3381,7 @@ dont-distribute-packages:
  - strict-containers-lens
  - strict-containers-serialise
  - strict-data
+ - string-random
  - string-typelits
  - stripe-haskell
  - stripe-http-client
@@ -3383,6 +3445,7 @@ dont-distribute-packages:
  - tag-stream
  - tagged-list
  - tagged-th
+ - tagging
  - tagsoup-navigate
  - tahoe-directory
  - tahoe-great-black-swamp
@@ -3423,6 +3486,7 @@ dont-distribute-packages:
  - ten-unordered-containers
  - terminal-text
  - terrahs
+ - test-karya
  - test-sandbox-compose
  - test-simple
  - testbench
@@ -3444,6 +3508,7 @@ dont-distribute-packages:
  - tic-tac-toe
  - tickle
  - tighttp
+ - tiktoken
  - timberc
  - time-exts
  - time-http
@@ -3554,6 +3619,7 @@ dont-distribute-packages:
  - typson-esqueleto
  - typson-selda
  - u2f
+ - ua-parser
  - uber
  - ucam-webauth
  - udbus-model
@@ -3622,6 +3688,7 @@ dont-distribute-packages:
  - vacuum-graphviz
  - vacuum-opengl
  - vacuum-ubigraph
+ - validate-input
  - validated-literals
  - variable-media-field-dhall
  - variable-media-field-optics
@@ -3823,6 +3890,8 @@ dont-distribute-packages:
  - yesod-routes-typescript
  - yesod-session-redis
  - yesod-worker
+ - yi
+ - yi-frontend-pango
  - yjftp
  - yjftp-libs
  - Yogurt-Standalone
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 031aa97c1b65..6dd45813200e 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -6847,6 +6847,7 @@ self: {
       ];
       description = "Utility functions for using the chart library with GTK";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -7003,6 +7004,7 @@ self: {
       ];
       description = "Tests of the Charts library";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "chart-harness";
     }
   ) { };
@@ -82909,6 +82911,7 @@ self: {
       ];
       description = "Automatic Rule-Based Time Tracker";
       license = lib.licenses.gpl2Only;
+      hydraPlatforms = lib.platforms.none;
       maintainers = [ lib.maintainers.rvl ];
     }
   ) { };
@@ -101164,6 +101167,7 @@ self: {
       ];
       description = "BCP47 orphan instances";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -111272,6 +111276,7 @@ self: {
       ];
       description = "A lousy Prelude replacement by a lousy dude";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -120898,6 +120903,7 @@ self: {
       ];
       description = "Bugsnag error reporter for Haskell";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -121054,6 +121060,7 @@ self: {
       ];
       description = "WAI integration for Bugsnag error reporting for Haskell";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -121085,6 +121092,7 @@ self: {
       ];
       description = "Yesod integration for Bugsnag error reporting for Haskell";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -130430,6 +130438,7 @@ self: {
       ];
       description = "A template for building new GUI applications using GTK and Cairo";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "cairo-appbase";
     }
   ) { };
@@ -144994,6 +145003,7 @@ self: {
       ];
       description = "Hedgehog Generators for clash-lib";
       license = lib.meta.getLicenseFromSpdxId "BSD-2-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -178413,6 +178423,7 @@ self: {
       ];
       description = "A simple HTTP server framework";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -197058,6 +197069,7 @@ self: {
       ];
       description = "Backend for rendering diagrams directly to GTK windows";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -224926,6 +224938,7 @@ self: {
       ];
       description = "Type-safe EDSL for SQL queries on persistent backends";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -224960,6 +224973,7 @@ self: {
       ];
       description = "Compatibility operators for Persistent and Esqueleto";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -225068,6 +225082,7 @@ self: {
       ];
       description = "postgis bindings for esqueleto";
       license = lib.meta.getLicenseFromSpdxId "MIT";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -233326,6 +233341,7 @@ self: {
       ];
       description = "Library for producing fake data";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -239472,6 +239488,7 @@ self: {
       ];
       description = "Takes a Haskell source-code file and outputs its modules";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "file-modules";
     }
   ) { };
@@ -241378,6 +241395,7 @@ self: {
       ];
       description = "A simple HTTP server framework";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -264950,6 +264968,7 @@ self: {
       ];
       description = "Display GHC's core and assembly output in a pager";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "ghc-core";
     }
   ) { };
@@ -294246,6 +294265,7 @@ self: {
       libraryPkgconfigDepends = [ gtk2 ];
       description = "Binding to the Gtk+ graphical user interface library";
       license = lib.meta.getLicenseFromSpdxId "LGPL-2.1-only";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { inherit (pkgs) gtk2; };
 
@@ -294302,6 +294322,7 @@ self: {
       ];
       description = "A simple custom form widget for gtk which allows inputing of JSON values";
       license = lib.licenses.gpl3Only;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -294455,6 +294476,7 @@ self: {
       ];
       description = "A simple custom form widget for gtk which allows single LOC creation/updating of list views";
       license = lib.licenses.gpl3Only;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -294602,6 +294624,7 @@ self: {
       ];
       description = "A simple custom form widget for gtk which allows single LOC creation/updating of toggle button lists";
       license = lib.licenses.gpl3Only;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -318263,6 +318286,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Lightweight CLI wallet for Bitcoin and Bitcoin Cash";
       license = lib.licenses.publicDomain;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "hw";
     }
   ) { };
@@ -325269,6 +325293,7 @@ self: {
       ];
       description = "Easily convert between latitude/longitude, UTM and OSGB";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "hcoord-exe";
     }
   ) { };
@@ -326796,6 +326821,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "License Header Manager";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "headroom";
     }
   ) { };
@@ -327222,6 +327248,7 @@ self: {
       ];
       description = "Compression and decompression using heatshrink";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -328018,6 +328045,7 @@ self: {
       ];
       description = "Use 'fakedata' with 'hedgehog'";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -337572,6 +337600,7 @@ self: {
       ];
       description = "source code highlighting";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -345642,6 +345671,7 @@ self: {
       executableSystemDepends = [ ncurses ];
       description = "A 2019 fork of an ncurses mp3 player written in Haskell";
       license = lib.meta.getLicenseFromSpdxId "GPL-2.0-or-later";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "hmp3";
     }
   ) { inherit (pkgs) ncurses; };
@@ -346351,6 +346381,7 @@ self: {
       testHaskellDepends = [ base ];
       description = "Nix store database support";
       license = lib.meta.getLicenseFromSpdxId "Apache-2.0";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -353167,6 +353198,7 @@ self: {
       ];
       description = "Ensure the code coverage is above configured thresholds";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "hpc-threshold";
     }
   ) { };
@@ -357137,6 +357169,7 @@ self: {
       ];
       description = "OpenTelemetry instrumentation for persistent-mysql";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -373718,6 +373751,7 @@ self: {
       executableHaskellDepends = [ base ];
       description = "Tracking http redirects";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "http-trace";
     }
   ) { };
@@ -390946,6 +390980,7 @@ self: {
       ];
       description = "Indian Language Font Converter";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -408966,6 +409001,7 @@ self: {
       ];
       description = "Manage users in MariaDB >= 10.1.1";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "juandelacosa";
     }
   ) { };
@@ -416848,6 +416884,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Krank checks issue tracker link status in your source code";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "krank";
       maintainers = [ lib.maintainers.sternenseemann ];
     }
@@ -418919,6 +418956,7 @@ self: {
       ];
       description = "Lambdabot is a development tool and advanced IRC bot";
       license = "GPL";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "lambdabot";
       maintainers = [ lib.maintainers.ncfavier ];
     }
@@ -419234,6 +419272,7 @@ self: {
       ];
       description = "Novelty plugins for Lambdabot";
       license = "GPL";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -428825,6 +428864,7 @@ self: {
       ];
       description = "A lensy interface to regular expressions";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -431529,6 +431569,7 @@ self: {
       librarySystemDepends = [ libnotify ];
       description = "Bindings to libnotify library";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { inherit (pkgs) libnotify; };
 
@@ -443169,6 +443210,7 @@ self: {
       ];
       description = "Import, export etc. for TPTP, a syntax for first-order logic";
       license = "GPL";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -461763,6 +461805,7 @@ self: {
       ];
       description = "A Microformats 2 parser";
       license = lib.licenses.publicDomain;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -465755,6 +465798,7 @@ self: {
       ];
       description = "fortune-mod clone";
       license = lib.meta.getLicenseFromSpdxId "MIT";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -485431,6 +485475,7 @@ self: {
       ];
       description = "Using MySQL to store id-to-json tables";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "mysql-json-table-test";
     }
   ) { };
@@ -485598,6 +485643,7 @@ self: {
       ];
       description = "A mid-level MySQL client library";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -488253,6 +488299,7 @@ self: {
       ];
       description = "CPU load and memory usage indicators for i3bar";
       license = lib.licenses.asl20;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "nc-indicators";
     }
   ) { };
@@ -514875,6 +514922,7 @@ self: {
       ];
       description = "Show keys pressed with an on-screen display (Linux only)";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "osdkeys";
     }
   ) { };
@@ -527516,6 +527564,7 @@ self: {
       ];
       description = "A regexp (regex) library on top of pcre-light you can actually use";
       license = lib.licenses.publicDomain;
+      hydraPlatforms = lib.platforms.none;
       maintainers = [ lib.maintainers.mpscholten ];
     }
   ) { };
@@ -527538,6 +527587,7 @@ self: {
       ];
       description = "Nicer interface to regex-pcre";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -531664,6 +531714,7 @@ self: {
       ];
       description = "Backend for the persistent library using MySQL database server";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -532025,6 +532076,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Efficient and correct pagination for persistent or esqueleto queries";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -532623,6 +532675,7 @@ self: {
       ];
       description = "Monad classes for running queries with Persistent and Esqueleto";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -532944,6 +532997,7 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Type safe access to multiple database schemata";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -534870,6 +534924,7 @@ self: {
       testHaskellDepends = [ base ];
       description = "Library for checking if a given link is in a phishtank json file";
       license = lib.licenses.gpl3Only;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -570226,6 +570281,7 @@ self: {
       ];
       description = "Pure Haskell QR encoder library and command line tool";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "cqr";
     }
   ) { };
@@ -573506,6 +573562,7 @@ self: {
       ];
       description = "Helper to build generators with Text.StringRandom";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -575094,6 +575151,7 @@ self: {
         warp
       ];
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "r3x-haskell-sdk-exe";
     }
   ) { };
@@ -587254,6 +587312,7 @@ self: {
       ];
       description = "sugar for regex-pcre";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -595099,6 +595158,7 @@ self: {
       ];
       description = "A quasi-quoter for typeful results of regex captures";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -637920,6 +637980,7 @@ self: {
       ];
       description = "Recursively show space (size and i-nodes) used in subdirectories";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "sizes";
     }
   ) { };
@@ -671833,6 +671894,7 @@ self: {
       ];
       description = "A library for generating random string from a regular experession";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "hstrrand";
       maintainers = [ lib.maintainers.mpscholten ];
     }
@@ -685147,6 +685209,7 @@ self: {
       ];
       description = "Library for tagging data";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -696043,6 +696106,7 @@ self: {
       ];
       description = "Testing framework";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "test-karya-generate";
     }
   ) { };
@@ -704597,6 +704661,7 @@ self: {
       ];
       description = "Haskell implementation of tiktoken";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -724334,6 +724399,7 @@ self: {
       ];
       description = "A library for parsing User-Agent strings, official Haskell port of ua-parser";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -735000,6 +735066,7 @@ self: {
       ];
       description = "Input validation combinator library";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -777129,6 +777196,7 @@ self: {
       ];
       description = "Yi editor";
       license = lib.licenses.gpl2Only;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "yi";
     }
   ) { };
@@ -777381,6 +777449,7 @@ self: {
       ];
       description = "Pango frontend for Yi editor";
       license = lib.licenses.gpl2Only;
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
