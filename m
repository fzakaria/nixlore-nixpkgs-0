From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskellPackages: mark previously transitively broken as broken
Date: Mon, 08 Sep 2025 13:03:42 +0000
Message-ID: <441204.patch.4be76c1b69ca@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204/commits/4be76c1b69ca0bf56ea98c56f198ecc7c8fd1326
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages were previously marked as transitively broken, before the
exclusion of old packages temporarily marked them unbroken. I only
tested the first 10 or so, but they all failed to build. Chances are
high, that *all* of them will fail to build, because some of their
dependencies were removed.

In the odd case that one of these would succeed, this would show up in
the next run of unbreak.nu.
---
 .../configuration-hackage2nix/broken.yaml     | 136 +++++++++
 .../haskell-modules/hackage-packages.nix      | 272 ++++++++++++++++++
 2 files changed, 408 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 6f75d47d903f..ec5db070a370 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -28,6 +28,7 @@ broken-packages:
   - AhoCorasick # failure in job https://hydra.nixos.org/build/233204899 at 2023-09-02
   - aip-version # failure in job https://hydra.nixos.org/build/267985101 at 2024-07-31
   - airship # failure in job https://hydra.nixos.org/build/233239011 at 2023-09-02
+  - algebra-checkers # previously transitively broken at 2025-09-08
   - align-affine # failure in job https://hydra.nixos.org/build/233230079 at 2023-09-02
   - align-equal # failure in job https://hydra.nixos.org/build/295091309 at 2025-04-22
   - allen # failure in job https://hydra.nixos.org/build/252715705 at 2024-03-16
@@ -44,6 +45,7 @@ broken-packages:
   - anitomata-aseprite # failure in job https://hydra.nixos.org/build/255675501 at 2024-04-16
   - ansi-pretty # failure in job https://hydra.nixos.org/build/233204335 at 2023-09-02
   - antiope-athena # failure building library in job https://hydra.nixos.org/build/237246022 at 2023-10-21
+  - antiope-core # previously transitively broken at 2025-09-08
   - antiope-es # failure building library in job https://hydra.nixos.org/build/237237240 at 2023-10-21
   - antiope-messages # failure in updateAutotoolsGnuConfigScriptsPhase in job https://hydra.nixos.org/build/237239158 at 2023-10-21
   - antiope-optparse-applicative # failure in job https://hydra.nixos.org/build/237235649 at 2023-10-21
@@ -52,6 +54,7 @@ broken-packages:
   - antlr-haskell # failure in job https://hydra.nixos.org/build/233208196 at 2023-09-02
   - aop-prelude # failure in job https://hydra.nixos.org/build/295091671 at 2025-04-22
   - api-maker # failure in job https://hydra.nixos.org/build/252711269 at 2024-03-16
+  - api-rpc-accumulate # previously transitively broken at 2025-09-08
   - api-tools # failure in job https://hydra.nixos.org/build/252720262 at 2024-03-16
   - appendful-persistent # failure in job https://hydra.nixos.org/build/233249677 at 2023-09-02
   - apple # failure in job https://hydra.nixos.org/build/269877626 at 2024-08-19
@@ -60,6 +63,7 @@ broken-packages:
   - arbor-postgres # failure in job https://hydra.nixos.org/build/233232935 at 2023-09-02
   - arch-hs # failure in job https://hydra.nixos.org/build/233225768 at 2023-09-02
   - argo # failure in job https://hydra.nixos.org/build/233216252 at 2023-09-02
+  - arith-encode # previously transitively broken at 2025-09-08
   - armor # failure in job https://hydra.nixos.org/build/233241366 at 2023-09-02
   - arrayfire # failure in job https://hydra.nixos.org/build/233225004 at 2023-09-02
   - arrow-list # failure in job https://hydra.nixos.org/build/233249150 at 2023-09-02
@@ -83,6 +87,7 @@ broken-packages:
   - auto-split # failure in job https://hydra.nixos.org/build/295091795 at 2025-04-22
   - autoapply # failure in job https://hydra.nixos.org/build/295091805 at 2025-04-22
   - autodocodec-exact # failure in job https://hydra.nixos.org/build/302801281 at 2025-07-27
+  - avers # previously transitively broken at 2025-09-08
   - aviation-units # failure in job https://hydra.nixos.org/build/233245762 at 2023-09-02
   - aws-academy-grade-exporter # failure in job https://hydra.nixos.org/build/302801316 at 2025-07-27
   - aws-cloudfront-signed-cookies # failure in job https://hydra.nixos.org/build/252736035 at 2024-03-16
@@ -113,6 +118,7 @@ broken-packages:
   - bearlibterminal # failure in job https://hydra.nixos.org/build/295091877 at 2025-04-22
   - bech32 # failure in job https://hydra.nixos.org/build/233194823 at 2023-09-02
   - bencoding-lens # failure in job https://hydra.nixos.org/build/233236760 at 2023-09-02
+  - BesselJ # previously transitively broken at 2025-09-08
   - betris # failure in job https://hydra.nixos.org/build/233200110 at 2023-09-02
   - bglib # failure in job https://hydra.nixos.org/build/265955624 at 2024-07-14
   - bidi-icu # failure in job https://hydra.nixos.org/build/233257520 at 2023-09-02
@@ -124,6 +130,8 @@ broken-packages:
   - bindings-libpci # failure in job https://hydra.nixos.org/build/233200095 at 2023-09-02
   - binrep-instances # failure in job https://hydra.nixos.org/build/295092045 at 2025-04-22
   - binsm # failure in job https://hydra.nixos.org/build/233232355 at 2023-09-02
+  - bioinformatics-toolkit # previously transitively broken at 2025-09-08
+  - bip32 # previously transitively broken at 2025-09-08
   - birds-of-paradise # failure in job https://hydra.nixos.org/build/295091958 at 2025-04-22
   - biscuit-haskell # failure in job https://hydra.nixos.org/build/233241833 at 2023-09-02
   - bitcoin-compact-filters # failure in job https://hydra.nixos.org/build/252726935 at 2024-03-16
@@ -146,6 +154,7 @@ broken-packages:
   - bolt # failure in job https://hydra.nixos.org/build/233234045 at 2023-09-02
   - bookhound-format # failure in job https://hydra.nixos.org/build/233202674 at 2023-09-02
   - borsh # failure in job https://hydra.nixos.org/build/252718760 at 2024-03-16
+  - both # previously transitively broken at 2025-09-08
   - bottom # failure in job https://hydra.nixos.org/build/233225154 at 2023-09-02
   - bound-simple # failure in job https://hydra.nixos.org/build/233201896 at 2023-09-02
   - bounded-array # failure in job https://hydra.nixos.org/build/233200854 at 2023-09-02
@@ -170,6 +179,7 @@ broken-packages:
   - bytepatch # failure in job https://hydra.nixos.org/build/236678340 at 2023-10-04
   - bytestring-handle # failure in job https://hydra.nixos.org/build/233192234 at 2023-09-02
   - bytestring-mmap # failure in job https://hydra.nixos.org/build/252733270 at 2024-03-16
+  - bytetrie # previously transitively broken at 2025-09-08
   - bzlib-conduit-jappie # failure in job https://hydra.nixos.org/build/233210179 at 2023-09-02
   - C-structs # failure in job https://hydra.nixos.org/build/233247498 at 2023-09-02
   - c10k # failure in job https://hydra.nixos.org/build/233213264 at 2023-09-02
@@ -185,10 +195,15 @@ broken-packages:
   - cached # failure in job https://hydra.nixos.org/build/233249807 at 2023-09-02
   - caerbannog # failure in job https://hydra.nixos.org/build/252729101 at 2024-03-16
   - cairo-canvas # failure in job https://hydra.nixos.org/build/252719057 at 2024-03-16
+  - caldims # previously transitively broken at 2025-09-08
   - call-alloy # failure in job https://hydra.nixos.org/build/233249056 at 2023-09-02
   - call-plantuml # failure in job https://hydra.nixos.org/build/233241670 at 2023-09-02
   - candid # failure in job https://hydra.nixos.org/build/295092213 at 2025-04-22
   - caps # failure in updateAutotoolsGnuConfigScriptsPhase in job https://hydra.nixos.org/build/237244140 at 2023-10-21
+  - captcha-2captcha # previously transitively broken at 2025-09-08
+  - captcha-capmonster # previously transitively broken at 2025-09-08
+  - captcha-core # previously transitively broken at 2025-09-08
+  - car-pool # previously transitively broken at 2025-09-08
   - casa-abbreviations-and-acronyms # failure in job https://hydra.nixos.org/build/233194663 at 2023-09-02
   - casr-logbook # failure in job https://hydra.nixos.org/build/233227183 at 2023-09-02
   - cassava-conduit # failure in job https://hydra.nixos.org/build/233220495 at 2023-09-02
@@ -203,6 +218,7 @@ broken-packages:
   - chakra # failure in job https://hydra.nixos.org/build/282936173 at 2024-12-24
   - changelogged # failure in job https://hydra.nixos.org/build/233211675 at 2023-09-02
   - changeset # failure in job https://hydra.nixos.org/build/295092242 at 2025-04-22
+  - chapelure # previously transitively broken at 2025-09-08
   - character-cases # failure in job https://hydra.nixos.org/build/233197636 at 2023-09-02
   - charter # failure in job https://hydra.nixos.org/build/233237264 at 2023-09-02
   - chatty-utils # failure in job https://hydra.nixos.org/build/252710715 at 2024-03-16
@@ -211,6 +227,8 @@ broken-packages:
   - chez-grater # failure in job https://hydra.nixos.org/build/233213537 at 2023-09-02
   - chiasma # failure in job https://hydra.nixos.org/build/295122809 at 2025-04-22
   - chiphunk # failure in job https://hydra.nixos.org/build/233232520 at 2023-09-02
+  - chr-core # previously transitively broken at 2025-09-08
+  - chr-lang # previously transitively broken at 2025-09-08
   - churros # failure in job https://hydra.nixos.org/build/233218976 at 2023-09-02
   - cicero-api # failure in job https://hydra.nixos.org/build/233222299 at 2023-09-02
   - cipher-aes128 # failure in job https://hydra.nixos.org/build/233242645 at 2023-09-02
@@ -251,6 +269,7 @@ broken-packages:
   - composite-ekg # failure in job https://hydra.nixos.org/build/233235858 at 2023-09-02
   - composite-opaleye # failure in job https://hydra.nixos.org/build/233256318 at 2023-09-02
   - composite-swagger # failure in job https://hydra.nixos.org/build/233258006 at 2023-09-02
+  - concrete-typerep # previously transitively broken at 2025-09-08
   - conditional-restriction-parser # failure in job https://hydra.nixos.org/build/233211470 at 2023-09-02
   - conduit-find # failure in job https://hydra.nixos.org/build/233259909 at 2023-09-02
   - conferer-hspec # failure in job https://hydra.nixos.org/build/233225311 at 2023-09-02
@@ -263,6 +282,7 @@ broken-packages:
   - const # failure in job https://hydra.nixos.org/build/233227000 at 2023-09-02
   - constable # failure in job https://hydra.nixos.org/build/233256456 at 2023-09-02
   - constraints-deriving # failure in job https://hydra.nixos.org/build/233222833 at 2023-09-02
+  - constructible # previously transitively broken at 2025-09-08
   - contra-tracers # failure in job https://hydra.nixos.org/build/233197959 at 2023-09-02
   - contracheck-applicative # failure in job https://hydra.nixos.org/build/233255104 at 2023-09-02
   - control-dsl # failure in job https://hydra.nixos.org/build/233249037 at 2023-09-02
@@ -358,6 +378,7 @@ broken-packages:
   - dhscanner-bitcode # failure in job https://hydra.nixos.org/build/270090641 at 2024-08-31
   - diagnose # failure in job https://hydra.nixos.org/build/233231767 at 2023-09-02
   - diagrams-haddock # failure in job https://hydra.nixos.org/build/295092844 at 2025-04-22
+  - diagrams-reflex # previously transitively broken at 2025-09-08
   - dialogflow-fulfillment # failure in job https://hydra.nixos.org/build/233214148 at 2023-09-02
   - digit # failure in job https://hydra.nixos.org/build/237241758 at 2023-10-21
   - dino # failure in job https://hydra.nixos.org/build/252725815 at 2024-03-16
@@ -413,6 +434,7 @@ broken-packages:
   - ejdb2-binding # failure in job https://hydra.nixos.org/build/233253666 at 2023-09-02
   - elm-export-persistent # failure in job https://hydra.nixos.org/build/233248910 at 2023-09-02
   - elminator # failure in job https://hydra.nixos.org/build/252729949 at 2024-03-16
+  - elsa # previously transitively broken at 2025-09-08
   - ema-generics # failure in job https://hydra.nixos.org/build/233200038 at 2023-09-02
   - embed-config # failure in job https://hydra.nixos.org/build/233237733 at 2023-09-02
   - engine-io # failure in job https://hydra.nixos.org/build/233234034 at 2023-09-02
@@ -423,15 +445,18 @@ broken-packages:
   - epub-tools # failure in job https://hydra.nixos.org/build/252717848 at 2024-03-16
   - erebos # failure in job https://hydra.nixos.org/build/252716136 at 2024-03-16
   - erlang-ffi # failure in job https://hydra.nixos.org/build/233233314 at 2023-09-02
+  - eros-http # previously transitively broken at 2025-09-08
   - ersatz # failure in job https://hydra.nixos.org/build/233256809 at 2023-09-02
   - espial # failure in job https://hydra.nixos.org/build/295093136 at 2025-04-22
   - esqueleto-pgcrypto # failure in job https://hydra.nixos.org/build/233208955 at 2023-09-02
   - esqueleto-textsearch # failure in job https://hydra.nixos.org/build/233239400 at 2023-09-02
   - essence-of-live-coding-gloss-example # failure in job https://hydra.nixos.org/build/295093130 at 2025-04-22
   - essence-of-live-coding-pulse-example # failure in job https://hydra.nixos.org/build/295093155 at 2025-04-22
+  - eths-rlp # previously transitively broken at 2025-09-08
   - evdev-streamly # failure in job https://hydra.nixos.org/build/295093212 at 2025-04-22
   - eve # failure in job https://hydra.nixos.org/build/252715362 at 2024-03-16
   - eved # failure in job https://hydra.nixos.org/build/233194319 at 2023-09-02
+  - eventsource-store-specs # previously transitively broken at 2025-09-08
   - eventstore # failure in job https://hydra.nixos.org/build/233202734 at 2023-09-02
   - eventuo11y # failure in job https://hydra.nixos.org/build/252711747 at 2024-03-16
   - eventuo11y-dsl # failure in job https://hydra.nixos.org/build/252711345 at 2024-03-16
@@ -467,9 +492,13 @@ broken-packages:
   - fcf-graphs # failure in job https://hydra.nixos.org/build/233254885 at 2023-09-02
   - fedora-repoquery # failure in job https://hydra.nixos.org/build/269676305 at 2024-08-19
   - feedback # failure in job https://hydra.nixos.org/build/295093247 at 2025-04-22
+  - fei-base # previously transitively broken at 2025-09-08
   - fei-cocoapi # failure in job https://hydra.nixos.org/build/252726625 at 2024-03-16
+  - fei-modelzoo # previously transitively broken at 2025-09-08
+  - fei-nn # previously transitively broken at 2025-09-08
   - festival # failure in job https://hydra.nixos.org/build/233257483 at 2023-09-02
   - ffmpeg-light # failure in job https://hydra.nixos.org/build/233213041 at 2023-09-02
+  - ffmpeg-tutorials # previously transitively broken at 2025-09-08
   - fields-and-cases # failure in job https://hydra.nixos.org/build/267971589 at 2024-07-31
   - filepather # failure in job https://hydra.nixos.org/build/237242258 at 2023-10-21
   - finitary-optics # constraint issues https://hydra.nixos.org/build/295428386
@@ -489,6 +518,7 @@ broken-packages:
   - float128 # failure in job https://hydra.nixos.org/build/252733549 at 2024-03-16
   - flock # failure in job https://hydra.nixos.org/build/233245164 at 2023-09-02
   - flowlocks-framework # failure in job https://hydra.nixos.org/build/233255068 at 2023-09-02
+  - fluid-idl-scotty # previously transitively broken at 2025-09-08
   - flux-monoid # failure in job https://hydra.nixos.org/build/233202845 at 2023-09-02
   - foldl-exceptions # failure in job https://hydra.nixos.org/build/252719821 at 2024-03-16
   - foldl-transduce # failure in job https://hydra.nixos.org/build/233192486 at 2023-09-02
@@ -504,6 +534,7 @@ broken-packages:
   - franz # failure in job https://hydra.nixos.org/build/252725109 at 2024-03-16
   - free-alacarte # failure in job https://hydra.nixos.org/build/275141793 at 2024-10-21
   - free-applicative-t # failure in job https://hydra.nixos.org/build/252715728 at 2024-03-16
+  - free-game # previously transitively broken at 2025-09-08
   - free-theorems # failure in job https://hydra.nixos.org/build/252725016 at 2024-03-16
   - free-v-bucks-generator-no-survey # failure in job https://hydra.nixos.org/build/233208419 at 2023-09-02
   - free-vector-spaces # failure in job https://hydra.nixos.org/build/299137660 at 2025-06-23
@@ -513,7 +544,9 @@ broken-packages:
   - friday # failure in job https://hydra.nixos.org/build/233249799 at 2023-09-02
   - from-env # failure in job https://hydra.nixos.org/build/233219518 at 2023-09-02
   - fswait # failure in job https://hydra.nixos.org/build/233247770 at 2023-09-02
+  - ftdi # previously transitively broken at 2025-09-08
   - FULE # failure in job https://hydra.nixos.org/build/252719910 at 2024-03-16
+  - funbot-git-hook # previously transitively broken at 2025-09-08
   - funcons-tools # failure in job https://hydra.nixos.org/build/295122838 at 2025-04-22
   - functor-infix # failure in job https://hydra.nixos.org/build/233228794 at 2023-09-02
   - functora-witch # failure in job https://hydra.nixos.org/build/295093402 at 2025-04-22
@@ -587,6 +620,7 @@ broken-packages:
   - goal-core # failure in job https://hydra.nixos.org/build/233242261 at 2023-09-02
   - goatee # failure in job https://hydra.nixos.org/build/233220875 at 2023-09-02
   - godot-megaparsec # failure in job https://hydra.nixos.org/build/233252882 at 2023-09-02
+  - google-drive # previously transitively broken at 2025-09-08
   - google-server-api # failure in job https://hydra.nixos.org/build/233218521 at 2023-09-02
   - google-translate # failure in job https://hydra.nixos.org/build/233234076 at 2023-09-02
   - gopro-plus # failure in job https://hydra.nixos.org/build/233225073 at 2023-09-02
@@ -595,6 +629,7 @@ broken-packages:
   - gotta-go-fast # failure in job https://hydra.nixos.org/build/233213439 at 2023-09-02
   - gotyno-hs # failure in job https://hydra.nixos.org/build/233205043 at 2023-09-02
   - GPipe-Core # failure in job https://hydra.nixos.org/build/233194426 at 2023-09-02
+  - GPipe-GLFW # previously transitively broken at 2025-09-08
   - gpmf # failure in job https://hydra.nixos.org/build/233245964 at 2023-09-02
   - grab # failure in job https://hydra.nixos.org/build/252727759 at 2024-03-16
   - grammatical-parsers # failure in job https://hydra.nixos.org/build/233252219 at 2023-09-02
@@ -610,6 +645,7 @@ broken-packages:
   - grow-vector # failure in job https://hydra.nixos.org/build/233196279 at 2023-09-02
   - grpc-haskell-core # failure in job https://hydra.nixos.org/build/267997256 at 2024-07-31
   - gruvbox-colors # failure in job https://hydra.nixos.org/build/295454932 at 2025-05-02
+  - gscholar-rss # previously transitively broken at 2025-09-08
   - gtvm-hs # failure in job https://hydra.nixos.org/build/295093971 at 2025-04-22
   - guardian # failure in job https://hydra.nixos.org/build/233662964 at 2023-09-02
   - h-gpgme # failure in job https://hydra.nixos.org/build/233240826 at 2023-09-02
@@ -668,11 +704,14 @@ broken-packages:
   - haskell-names # failure in job https://hydra.nixos.org/build/233191174 at 2023-09-02
   - haskell-stack-trace-plugin # failure in job https://hydra.nixos.org/build/233231305 at 2023-09-02
   - haskell-to-elm # failure in job https://hydra.nixos.org/build/295094095 at 2025-04-22
+  - haskell-xmpp # previously transitively broken at 2025-09-08
   - HaskellForMaths # failure in job https://hydra.nixos.org/build/233237608 at 2023-09-02
   - haskey-btree # failure in job https://hydra.nixos.org/build/233213529 at 2023-09-02
+  - haskmon # previously transitively broken at 2025-09-08
   - haskoin # failure in job https://hydra.nixos.org/build/233201668 at 2023-09-02
   - haskoin-store # failure in job https://hydra.nixos.org/build/299138382 at 2025-06-23
   - haskoin-util # failure in job https://hydra.nixos.org/build/233222171 at 2023-09-02
+  - haskus-binary # previously transitively broken at 2025-09-08
   - haskus-utils-variant # failure in job https://hydra.nixos.org/build/233218226 at 2023-09-02
   - haskyapi # failure in job https://hydra.nixos.org/build/233247040 at 2023-09-02
   - haspara # failure in job https://hydra.nixos.org/build/233208502 at 2023-09-02
@@ -690,13 +729,17 @@ broken-packages:
   - hasql-url # failure in job https://hydra.nixos.org/build/233201809 at 2023-09-02
   - hastache # failure in job https://hydra.nixos.org/build/233224317 at 2023-09-02
   - haxl # failure in job https://hydra.nixos.org/build/233243740 at 2023-09-02
+  - hblas # previously transitively broken at 2025-09-08
   - hblosc # failure in job https://hydra.nixos.org/build/302803521 at 2025-07-27
+  - hcheckers # previously transitively broken at 2025-09-08
   - hchesslib # failure in job https://hydra.nixos.org/build/233203219 at 2023-09-02
   - hcom # failure in job https://hydra.nixos.org/build/233201664 at 2023-09-02
   - hcount # failure in job https://hydra.nixos.org/build/245788445 at 2024-01-07
   - hdf5 # failure in job https://hydra.nixos.org/build/233244523 at 2023-09-02
   - heap-console # failure in job https://hydra.nixos.org/build/233191563 at 2023-09-02
   - heartbeat-streams # failure in job https://hydra.nixos.org/build/233214515 at 2023-09-02
+  - heavy-logger # previously transitively broken at 2025-09-08
+  - heavy-logger-instances # previously transitively broken at 2025-09-08
   - hebrew-time # failure in job https://hydra.nixos.org/build/233250014 at 2023-09-02
   - heddit # failure in job https://hydra.nixos.org/build/233229058 at 2023-09-02
   - hedgehog-extras # failure in job https://hydra.nixos.org/build/302803553, https://github.com/input-output-hk/hedgehog-extras/issues/93 at 2025-07-27
@@ -766,10 +809,13 @@ broken-packages:
   - hoauth2-providers-tutorial # failure in job https://hydra.nixos.org/build/295094327 at 2025-04-22
   - hoauth2-tutorial # failure in job https://hydra.nixos.org/build/233198819 at 2023-09-02
   - hobbits # failure in job https://hydra.nixos.org/build/233209874 at 2023-09-02
+  - hocilib # previously transitively broken at 2025-09-08
   - hocon # failure in job https://hydra.nixos.org/build/233235831 at 2023-09-02
+  - hois # previously transitively broken at 2025-09-08
   - holidays # failure in job https://hydra.nixos.org/build/295094304 at 2025-04-22
   - holmes # failure in job https://hydra.nixos.org/build/233257690 at 2023-09-02
   - homplexity # failure in job https://hydra.nixos.org/build/233195616 at 2023-09-02
+  - hoop # previously transitively broken at 2025-09-08
   - hoppy-generator # failure in job https://hydra.nixos.org/build/233240608 at 2023-09-02
   - horizon-gen-nix # failure in job https://hydra.nixos.org/build/233663130 at 2023-09-02
   - horizon-spec # failure in job https://hydra.nixos.org/build/244399500 at 2024-01-01
@@ -811,6 +857,7 @@ broken-packages:
   - hsql # failure in job https://hydra.nixos.org/build/233217626 at 2023-09-02
   - hsrelp # failure in job https://hydra.nixos.org/build/233255841 at 2023-09-02
   - hsshellscript # failure in job https://hydra.nixos.org/build/233197858 at 2023-09-02
+  - hsx-jmacro # previously transitively broken at 2025-09-08
   - hsx2hs # failure in job https://hydra.nixos.org/build/252733316 at 2024-03-16
   - htalkat # failure in job https://hydra.nixos.org/build/252714463 at 2024-03-16
   - htdp-image # failure in job https://hydra.nixos.org/build/234460283 at 2023-09-13
@@ -824,6 +871,8 @@ broken-packages:
   - http-proxy # failure in job https://hydra.nixos.org/build/233218875 at 2023-09-02
   - http-rfc7807 # failure in job https://hydra.nixos.org/build/233191433 at 2023-09-02
   - http-slim # failure in job https://hydra.nixos.org/build/252734524 at 2024-03-16
+  - http2-grpc-proto-lens # previously transitively broken at 2025-09-08
+  - http2-grpc-proto3-wire # previously transitively broken at 2025-09-08
   - http2-tls # failure in job https://hydra.nixos.org/build/233227095 at 2023-09-02
   - httpstan # failure in job https://hydra.nixos.org/build/233202072 at 2023-09-02
   - hum # failure in job https://hydra.nixos.org/build/233203730 at 2023-09-02
@@ -862,6 +911,7 @@ broken-packages:
   - ihaskell-widgets # failure in job https://hydra.nixos.org/build/265955663 at 2024-07-14
   - imm # failure in job https://hydra.nixos.org/build/237239261 at 2023-10-21
   - immortal-worker # failure in job https://hydra.nixos.org/build/233246961 at 2023-09-02
+  - immutaball-core # previously transitively broken at 2025-09-08
   - implicit-hie-cradle # failure in job https://hydra.nixos.org/build/252710698 at 2024-03-16
   - in-other-words # failure in job https://hydra.nixos.org/build/252711798 at 2024-03-16
   - in-other-words-plugin # failure in job https://hydra.nixos.org/build/233202396 at 2023-09-02
@@ -892,6 +942,8 @@ broken-packages:
   - iterable # failure in job https://hydra.nixos.org/build/252729530 at 2024-03-16
   - iterative-forward-search # failure in job https://hydra.nixos.org/build/233256255 at 2023-09-02
   - iterm-show # failure in job https://hydra.nixos.org/build/233215093 at 2023-09-02
+  - ivory-avr-atmega328p-registers # previously transitively broken at 2025-09-08
+  - ixset-typed-conversions # previously transitively broken at 2025-09-08
   - j # failure in job https://hydra.nixos.org/build/252716408 at 2024-03-16
   - jaskell # failure in job https://hydra.nixos.org/build/233236416 at 2023-09-02
   - jenkinsPlugins2nix # failure in job https://hydra.nixos.org/build/233259520 at 2023-09-02
@@ -929,6 +981,7 @@ broken-packages:
   - katip-syslog # failure in job https://hydra.nixos.org/build/233238787 at 2023-09-02
   - Kawaii-Parser # failure in job https://hydra.nixos.org/build/233222574 at 2023-09-02
   - kdt # test failure in job https://hydra.nixos.org/build/239264029 at 2023-11-10
+  - keera-hails-mvc-view-gtk # previously transitively broken at 2025-09-08
   - keera-hails-reactivevalues # failure in job https://hydra.nixos.org/build/233258391 at 2023-09-02
   - keid-render-basic # failure in job https://hydra.nixos.org/build/233258215 at 2023-09-02
   - keid-ui-dearimgui # failure in job https://hydra.nixos.org/build/275828030 at 2024-10-21
@@ -980,6 +1033,7 @@ broken-packages:
   - libmdbx # failure in job https://hydra.nixos.org/build/233208793 at 2023-09-02
   - liboath-hs # failure in job https://hydra.nixos.org/build/233229056 at 2023-09-02
   - libphonenumber # failure in job https://hydra.nixos.org/build/233251839 at 2023-09-02
+  - librarian # previously transitively broken at 2025-09-08
   - libriscv # failure in job https://hydra.nixos.org/build/295122867 at 2025-04-22
   - libsecp256k1 # failure in job https://hydra.nixos.org/build/234441559 at 2023-09-13
   - libsodium # failure in job https://hydra.nixos.org/build/243816565 at 2024-01-01
@@ -989,6 +1043,7 @@ broken-packages:
   - libxml-sax # failure in job https://hydra.nixos.org/build/283561084 at 2024-12-31
   - licensor # failure in job https://hydra.nixos.org/build/233248660 at 2023-09-02
   - lifetimes # failure in job https://hydra.nixos.org/build/233259483 at 2023-09-02
+  - lightstep-haskell # previously transitively broken at 2025-09-08
   - line-bot-sdk # failure in job https://hydra.nixos.org/build/233195852 at 2023-09-02
   - line-drawing # failure in job https://hydra.nixos.org/build/233228389 at 2023-09-02
   - line-indexed-cursor # failure in job https://hydra.nixos.org/build/233210607 at 2023-09-02
@@ -999,6 +1054,7 @@ broken-packages:
   - list-singleton # failure in job https://hydra.nixos.org/build/252723010 at 2024-03-16
   - list-zipper # failure in job https://hydra.nixos.org/build/233250766 at 2023-09-02
   - little-earley # failure in job https://hydra.nixos.org/build/233197880 at 2023-09-02
+  - live-sequencer # previously transitively broken at 2025-09-08
   - llama-cpp-hs # failure in job https://hydra.nixos.org/build/299139409 at 2025-06-23
   - llvm-codegen # failure in job https://hydra.nixos.org/build/295095119 at 2025-04-22
   - llvm-extra # failure in job https://hydra.nixos.org/build/303481607 at 2025-07-27
@@ -1006,6 +1062,7 @@ broken-packages:
   - llvm-party # failure in job https://hydra.nixos.org/build/233221113 at 2023-09-02
   - lnurl # failure in job https://hydra.nixos.org/build/233217638 at 2023-09-02
   - loc-test # failure in job https://hydra.nixos.org/build/233198477 at 2023-09-02
+  - localize # previously transitively broken at 2025-09-08
   - logging-effect-colors # failure in job https://hydra.nixos.org/build/295095150 at 2025-04-22
   - logging-effect-syslog # failure in job https://hydra.nixos.org/build/295095176 at 2025-04-22
   - logict-sequence # failure in job https://hydra.nixos.org/build/233224789 at 2023-09-02
@@ -1051,10 +1108,13 @@ broken-packages:
   - mercury-api # failure in job https://hydra.nixos.org/build/233229812 at 2023-09-02
   - mergeful-persistent # failure in job https://hydra.nixos.org/build/233221803 at 2023-09-02
   - method # failure in job https://hydra.nixos.org/build/233230721 at 2023-09-02
+  - micro-gateway # previously transitively broken at 2025-09-08
   - microbase # failure in job https://hydra.nixos.org/build/233204368 at 2023-09-02
   - microdns # failure in job https://hydra.nixos.org/build/295095321 at 2025-04-22
   - microformats2-parser # failure in job https://hydra.nixos.org/build/233238485 at 2023-09-02
+  - microformats2-types # previously transitively broken at 2025-09-08
   - microlens-process # failure in job https://hydra.nixos.org/build/233190805 at 2023-09-02
+  - midimory # previously transitively broken at 2025-09-08
   - mig-swagger-ui # failure in job https://hydra.nixos.org/build/295095369 at 2025-04-22
   - MiniAgda # failure in job https://hydra.nixos.org/build/233259586 at 2023-09-02
   - minicurl # failure in job https://hydra.nixos.org/build/252710787 at 2024-03-16
@@ -1098,16 +1158,21 @@ broken-packages:
   - MultiChor # failure in job https://hydra.nixos.org/build/295091050 at 2025-04-22
   - multicurryable # failure in job https://hydra.nixos.org/build/252731222 at 2024-03-16
   - multidir # failure in job https://hydra.nixos.org/build/295456419 at 2025-05-02
+  - multipool-postgresql-simple # previously transitively broken at 2025-09-08
   - multiwalk # failure in job https://hydra.nixos.org/build/295095540 at 2025-04-22
+  - Munkres # previously transitively broken at 2025-09-08
   - musicScroll # failure in job https://hydra.nixos.org/build/233197933 at 2023-09-02
   - mvar-lock # failure in job https://hydra.nixos.org/build/252735681 at 2024-03-16
   - my-test-docs # failure in job https://hydra.nixos.org/build/233191840 at 2023-09-02
+  - mysql-haskell-openssl # previously transitively broken at 2025-09-08
   - mysql-pure # failure in job https://hydra.nixos.org/build/233250825 at 2023-09-02
   - named-binary-tag # failure in job https://hydra.nixos.org/build/233225138 at 2023-09-02
+  - named-lock # previously transitively broken at 2025-09-08
   - named-servant # failure in job https://hydra.nixos.org/build/233205979 at 2023-09-02
   - nanopass # failure in job https://hydra.nixos.org/build/233230210 at 2023-09-02
   - nanovg-simple # failure in job https://hydra.nixos.org/build/233257414 at 2023-09-02
   - Naperian # failure in job https://hydra.nixos.org/build/233200372 at 2023-09-02
+  - nat-sized-numbers # previously transitively broken at 2025-09-08
   - natural # failure in job https://hydra.nixos.org/build/233232490 at 2023-09-02
   - nbt # failure in job https://hydra.nixos.org/build/233253509 at 2023-09-02
   - neither-data # failure in job https://hydra.nixos.org/build/233201266 at 2023-09-02
@@ -1115,27 +1180,36 @@ broken-packages:
   - neptune-backend # failure in job https://hydra.nixos.org/build/233214329 at 2023-09-02
   - nerd-font-icons # failure in job https://hydra.nixos.org/build/295456454 at 2025-05-02
   - net-spider # failure in job https://hydra.nixos.org/build/295095612 at 2025-04-22
+  - netclock # previously transitively broken at 2025-09-08
   - NetSNMP # failure in job https://hydra.nixos.org/build/233598256 at 2023-09-02
   - netw # failure in job https://hydra.nixos.org/build/253678214 at 2024-03-31
   - network-carbon # failure in job https://hydra.nixos.org/build/233225276 at 2023-09-02
   - network-packet-linux # failure in job https://hydra.nixos.org/build/233235052 at 2023-09-02
   - newbase60 # failure in job https://hydra.nixos.org/build/233241443 at 2023-09-02
   - newline # failure in job https://hydra.nixos.org/build/233205462 at 2023-09-02
+  - newsynth # previously transitively broken at 2025-09-08
   - ngx-export-log # failure in job https://hydra.nixos.org/build/233193133 at 2023-09-02
   - nix-freeze-tree # failure in job https://hydra.nixos.org/build/233234834 at 2023-09-02
   - nixpkgs-update # failure in job https://hydra.nixos.org/build/233196708 at 2023-09-02
   - nkeys # failure in job https://hydra.nixos.org/build/255693929 at 2024-04-16
   - nofib-analyse # failure in job https://hydra.nixos.org/build/233241646 at 2023-09-02
+  - nonlinear-optimization-ad # previously transitively broken at 2025-09-08
+  - nonlinear-optimization-backprop # previously transitively broken at 2025-09-08
   - normalization-insensitive # failure in job https://hydra.nixos.org/build/233239612 at 2023-09-02
   - not-prelude # failure in job https://hydra.nixos.org/build/233248453 at 2023-09-02
   - notifications-tray-icon # failure in job https://hydra.nixos.org/build/267969113 at 2024-07-31
   - nuha # failure in job https://hydra.nixos.org/build/233215103 at 2023-09-02
   - number-wall # failure in job https://hydra.nixos.org/build/233197764 at 2023-09-02
   - numeric-logarithms # failure in job https://hydra.nixos.org/build/252727978 at 2024-03-16
+  - numeric-optimization # previously transitively broken at 2025-09-08
+  - numeric-optimization-ad # previously transitively broken at 2025-09-08
   - numeric-optimization-backprop # failure in job https://hydra.nixos.org/build/252733863 at 2024-03-16
+  - numeric-qq # previously transitively broken at 2025-09-08
   - numhask-free # failure in job https://hydra.nixos.org/build/233214800 at 2023-09-02
+  - numtype # previously transitively broken at 2025-09-08
   - nyan-interpolation-core # failure in job https://hydra.nixos.org/build/295095752 at 2025-04-22
   - oalg-base # failure in job https://hydra.nixos.org/build/295095765 at 2025-04-22
+  - oath # previously transitively broken at 2025-09-08
   - oauthenticated # failure in job https://hydra.nixos.org/build/233257682 at 2023-09-02
   - ob # failure in job https://hydra.nixos.org/build/295095755 at 2025-04-22
   - OddWord # failure in job https://hydra.nixos.org/build/233192922 at 2023-09-02
@@ -1147,6 +1221,7 @@ broken-packages:
   - ollama-haskell # failure in job https://hydra.nixos.org/build/276371507 at 2024-11-06
   - om-http # failure in job https://hydra.nixos.org/build/233245328 at 2023-09-02
   - om-plugin-imports # failure in job https://hydra.nixos.org/build/295456635 at 2025-05-02
+  - on-demand-ssh-tunnel # previously transitively broken at 2025-09-08
   - ONC-RPC # failure in job https://hydra.nixos.org/build/233225207 at 2023-09-02
   - oops # failure in job https://hydra.nixos.org/build/252738443 at 2024-03-16
   - op2 # failure in job https://hydra.nixos.org/build/255683846 at 2024-04-16
@@ -1157,7 +1232,9 @@ broken-packages:
   - openai-servant-gen # failure in job https://hydra.nixos.org/build/295095800 at 2025-04-22
   - opencc # failure in job https://hydra.nixos.org/build/233211902 at 2023-09-02
   - opendht-hs # failure in job https://hydra.nixos.org/build/295095820 at 2025-04-22
+  - openexchangerates # previously transitively broken at 2025-09-08
   - openid-connect # failure in job https://hydra.nixos.org/build/233196765 at 2023-09-02
+  - openpgp # previously transitively broken at 2025-09-08
   - opentelemetry-extra # failure in job https://hydra.nixos.org/build/233194254 at 2023-09-02
   - oplang # failure in job https://hydra.nixos.org/build/233208221 at 2023-09-02
   - opt-env-conf-test # failure in job https://hydra.nixos.org/build/295095834 at 2025-04-22
@@ -1166,13 +1243,16 @@ broken-packages:
   - optparse-declarative # failure in job https://hydra.nixos.org/build/252718969 at 2024-03-16
   - optstream # failure in job https://hydra.nixos.org/build/233200326 at 2023-09-02
   - opus # failure in job https://hydra.nixos.org/build/295095855 at 2025-04-22
+  - OrchestrateDB # previously transitively broken at 2025-09-08
   - ordered # failure in job https://hydra.nixos.org/build/233226269 at 2023-09-02
   - org-mode # failure in job https://hydra.nixos.org/build/295095864 at 2025-04-22
   - org-parser # failure in job https://hydra.nixos.org/build/233223593 at 2023-09-02
+  - orgstat # previously transitively broken at 2025-09-08
   - orthotope-hmatrix # failure in job https://hydra.nixos.org/build/252726654 at 2024-03-16
   - orville-postgresql # failure in job https://hydra.nixos.org/build/241433010 at 2023-11-19
   - ory-hydra-client # failure in job https://hydra.nixos.org/build/233197456 at 2023-09-02
   - ory-kratos # failure in job https://hydra.nixos.org/build/233191249 at 2023-09-02
+  - OSM # previously transitively broken at 2025-09-08
   - overloaded # failure in job https://hydra.nixos.org/build/233239086 at 2023-09-02
   - owoify-hs # failure in job https://hydra.nixos.org/build/233213422 at 2023-09-02
   - ox-arrays # failure in job https://hydra.nixos.org/build/302805170 at 2025-07-27
@@ -1195,6 +1275,10 @@ broken-packages:
   - pandoc-symreg # failure in job https://hydra.nixos.org/build/252726624 at 2024-03-16
   - pandocz # failure in job https://hydra.nixos.org/build/269679598 at 2024-08-19
   - pandora # failure in job https://hydra.nixos.org/build/233211349 at 2023-09-02
+  - papa-implement # previously transitively broken at 2025-09-08
+  - papa-lens # previously transitively broken at 2025-09-08
+  - paprika # previously transitively broken at 2025-09-08
+  - paranoia # previously transitively broken at 2025-09-08
   - parochial # failure in job https://hydra.nixos.org/build/233239964 at 2023-09-02
   - parse # failure in job https://hydra.nixos.org/build/233246780 at 2023-09-02
   - parsec-free # failure in job https://hydra.nixos.org/build/252735408 at 2024-03-16
@@ -1212,11 +1296,17 @@ broken-packages:
   - path-sing # failure in job https://hydra.nixos.org/build/237234354 at 2023-10-21
   - path-text-utf8 # failure in job https://hydra.nixos.org/build/295095981 at 2025-04-22
   - paths # failure in job https://hydra.nixos.org/build/252731256 at 2024-03-16
+  - patronscraper # previously transitively broken at 2025-09-08
+  - pattern-trie # previously transitively broken at 2025-09-08
   - paynow-zw # failure in job https://hydra.nixos.org/build/233221916 at 2023-09-02
+  - pbc4hs # previously transitively broken at 2025-09-08
+  - pcapng # previously transitively broken at 2025-09-08
+  - pcf # previously transitively broken at 2025-09-08
   - pcf-font # failure in job https://hydra.nixos.org/build/295095992 at 2025-04-22
   - pcubature # failure in job https://hydra.nixos.org/build/253698476 at 2024-03-31
   - peregrin # failure in job https://hydra.nixos.org/build/233219228 at 2023-09-02
   - perfect-vector-shuffle # failure in job https://hydra.nixos.org/build/233195328 at 2023-09-02
+  - periodic-client # previously transitively broken at 2025-09-08
   - persist # failure in job https://hydra.nixos.org/build/233234953 at 2023-09-02
   - persistent-mongoDB # failure in job https://hydra.nixos.org/build/233207971 at 2023-09-02
   - persistent-mtl # failure in job https://hydra.nixos.org/build/255677987 at 2024-04-16
@@ -1230,6 +1320,7 @@ broken-packages:
   - pg-extras # failure in job https://hydra.nixos.org/build/233253845 at 2023-09-02
   - pg-query # failure in job https://hydra.nixos.org/build/283202281 at 2024-12-31
   - pg-transact # failure in job https://hydra.nixos.org/build/233253337 at 2023-09-02
+  - pgdl # previously transitively broken at 2025-09-08
   - pgf2 # failure in job https://hydra.nixos.org/build/233234332 at 2023-09-02
   - pgvector # failure in job https://hydra.nixos.org/build/233202205 at 2023-09-02
   - phaser # failure in job https://hydra.nixos.org/build/233250604 at 2023-09-02
@@ -1248,6 +1339,8 @@ broken-packages:
   - pinboard # failure in job https://hydra.nixos.org/build/233239482 at 2023-09-02
   - pinch # failure in job https://hydra.nixos.org/build/295096082 at 2025-04-22
   - pinch-gen # failure in job https://hydra.nixos.org/build/233212466 at 2023-09-02
+  - pipes-fluid # previously transitively broken at 2025-09-08
+  - pipes-misc # previously transitively broken at 2025-09-08
   - pipes-pulse-simple # failure in job https://hydra.nixos.org/build/295096094 at 2025-04-22
   - pixel-printer # failure in job https://hydra.nixos.org/build/233238475 at 2023-09-02
   - pixiv # failure in job https://hydra.nixos.org/build/233192807 at 2023-09-02
@@ -1327,6 +1420,7 @@ broken-packages:
   - profunctor-monad # failure in job https://hydra.nixos.org/build/233190940 at 2023-09-02
   - project-forge # failure in job https://hydra.nixos.org/build/233253798 at 2023-09-02
   - prolens # failure in job https://hydra.nixos.org/build/233232251 at 2023-09-02
+  - prometheus-proc # previously transitively broken at 2025-09-08
   - proof-assistant-bot # failure in job https://hydra.nixos.org/build/234974688 at 2023-09-13
   - proof-combinators # failure in job https://hydra.nixos.org/build/233210521 at 2023-09-02
   - PropaFP # failure in job https://hydra.nixos.org/build/233206496 at 2023-09-02
@@ -1345,6 +1439,7 @@ broken-packages:
   - purescript-ast # failure in job https://hydra.nixos.org/build/233204157 at 2023-09-02
   - purescript-cst # failure in job https://hydra.nixos.org/build/233197178 at 2023-09-02
   - purview # failure in job https://hydra.nixos.org/build/233208821 at 2023-09-02
+  - puzzle-draw-cmdline # previously transitively broken at 2025-09-08
   - pvector # failure in job https://hydra.nixos.org/build/233217965 at 2023-09-02
   - python-pickle # failure in job https://hydra.nixos.org/build/233230321 at 2023-09-02
   - qbe # failure in job https://hydra.nixos.org/build/252729841 at 2024-03-16
@@ -1353,6 +1448,7 @@ broken-packages:
   - qsem # failure in job https://hydra.nixos.org/build/295096373 at 2025-04-22
   - quadratic-irrational # failure in job https://hydra.nixos.org/build/295096381 at 2025-04-22
   - qualified-imports-plugin # failure in job https://hydra.nixos.org/build/233234707 at 2023-09-02
+  - queryparser-presto # previously transitively broken at 2025-09-08
   - quibble-core # failure in job https://hydra.nixos.org/build/233200635 at 2023-09-02
   - quic # failure in job https://hydra.nixos.org/build/295457190 at 2025-05-02
   - quickcheck-arbitrary-template # failure in job https://hydra.nixos.org/build/233223045 at 2023-09-02
@@ -1371,13 +1467,17 @@ broken-packages:
   - rattletrap # failure in job https://hydra.nixos.org/build/233206840 at 2023-09-02
   - rawlock # failure in job https://hydra.nixos.org/build/299186718 at 2025-06-23
   - raylib-imgui # failure in job https://hydra.nixos.org/build/233222471 at 2023-09-02
+  - razom-text-util # previously transitively broken at 2025-09-08
   - rds-data # failure in job https://hydra.nixos.org/build/299186719 at 2025-06-23
   - rds-data-codecs # failure in job https://hydra.nixos.org/build/253696582 at 2024-03-31
   - react # failure in job https://hydra.nixos.org/build/257372364 at 2024-04-27
+  - reactive-banana-wx # previously transitively broken at 2025-09-08
   - read-bounded # failure in job https://hydra.nixos.org/build/233195369 at 2023-09-02
   - readme-lhs # failure in job https://hydra.nixos.org/build/233248229 at 2023-09-02
   - reanimate-svg # failure in job https://hydra.nixos.org/build/233242271 at 2023-09-02
   - rec-smallarray # failure in job https://hydra.nixos.org/build/233258592 at 2023-09-02
+  - reddit # previously transitively broken at 2025-09-08
+  - redis-io # previously transitively broken at 2025-09-08
   - refined-with # failure in job https://hydra.nixos.org/build/233258564 at 2023-09-02
   - refined1 # failure in job https://hydra.nixos.org/build/295096553 at 2025-04-22
   - refinery # failure in job https://hydra.nixos.org/build/252717003 at 2024-03-16
@@ -1405,11 +1505,13 @@ broken-packages:
   - requirements # failure in job https://hydra.nixos.org/build/252711740 at 2024-03-16
   - rere # failure in job https://hydra.nixos.org/build/295096658 at 2025-04-22
   - rescue # failure in job https://hydra.nixos.org/build/233230073 at 2023-09-02
+  - reserve # previously transitively broken at 2025-09-08
   - resource-effectful # failure in job https://hydra.nixos.org/build/252712267 at 2024-03-16
   - resource-registry # failure in job https://hydra.nixos.org/build/299350536 at 2025-06-23
   - resourcet-pool # failure in job https://hydra.nixos.org/build/233213894 at 2023-09-02
   - resp # failure in job https://hydra.nixos.org/build/295096632 at 2025-04-22
   - restartable # failure in job https://hydra.nixos.org/build/233220815 at 2023-09-02
+  - restful-snap # previously transitively broken at 2025-09-08
   - retroclash-lib # failure in job https://hydra.nixos.org/build/295096644 at 2025-04-22
   - retry-effectful # failure in job https://hydra.nixos.org/build/295096646 at 2025-04-22
   - reverse-list # failure in job https://hydra.nixos.org/build/233192931 at 2023-09-02
@@ -1423,7 +1525,9 @@ broken-packages:
   - risc386 # failure in job https://hydra.nixos.org/build/295096662 at 2025-04-22
   - risk-weaver # failure in job https://hydra.nixos.org/build/295096664 at 2025-04-22
   - rle # failure in job https://hydra.nixos.org/build/233238229 at 2023-09-02
+  - rncryptor # previously transitively broken at 2025-09-08
   - robots-txt # failure in job https://hydra.nixos.org/build/233243090 at 2023-09-02
+  - rock # previously transitively broken at 2025-09-08
   - rollbar-client # failure in job https://hydra.nixos.org/build/233241484 at 2023-09-02
   - ron # failure in job https://hydra.nixos.org/build/233197052 at 2023-09-02
   - ron-hs # failure in job https://hydra.nixos.org/build/295096708 at 2025-04-22
@@ -1449,10 +1553,13 @@ broken-packages:
   - satyros # failure in job https://hydra.nixos.org/build/233199726 at 2023-09-02
   - sbv # failure in job https://hydra.nixos.org/build/233210414 at 2023-09-02
   - scale # failure in job https://hydra.nixos.org/build/233222189 at 2023-09-02
+  - scalpel-search # previously transitively broken at 2025-09-08
+  - scotty-form # previously transitively broken at 2025-09-08
   - scotty-resource # failure in job https://hydra.nixos.org/build/233258457 at 2023-09-02
   - scotty-utils # failure in job https://hydra.nixos.org/build/252727834 at 2024-03-16
   - scrapbook-core # failure in job https://hydra.nixos.org/build/233222406 at 2023-09-02
   - script-monad # failure in job https://hydra.nixos.org/build/233221600 at 2023-09-02
+  - scroll # previously transitively broken at 2025-09-08
   - scroll-list # failure in job https://hydra.nixos.org/build/233217737 at 2023-09-02
   - sdl2-image # failure in job https://hydra.nixos.org/build/233216837 at 2023-09-02
   - sdl2-mixer # failure in job https://hydra.nixos.org/build/233228951 at 2023-09-02
@@ -1479,6 +1586,7 @@ broken-packages:
   - servant-gdp # failure in job https://hydra.nixos.org/build/233191664 at 2023-09-02
   - servant-htmx # failure in job https://hydra.nixos.org/build/233214786 at 2023-09-02
   - servant-iCalendar # failure in job https://hydra.nixos.org/build/233200493 at 2023-09-02
+  - servant-js # previously transitively broken at 2025-09-08
   - servant-lint # failure in job https://hydra.nixos.org/build/295096919 at 2025-04-22
   - servant-polysemy # failure in job https://hydra.nixos.org/build/233218670 at 2023-09-02
   - servant-prometheus # failure in job https://hydra.nixos.org/build/236685165 at 2023-10-04
@@ -1515,6 +1623,7 @@ broken-packages:
   - simfin # failure in job https://hydra.nixos.org/build/233226776 at 2023-09-02
   - simple-media-timestamp-formatting # failure in job https://hydra.nixos.org/build/233228535 at 2023-09-02
   - simple-parser # failure in job https://hydra.nixos.org/build/233218275 at 2023-09-02
+  - simple-postgresql-orm # previously transitively broken at 2025-09-08
   - simple-sql-parser # failure in job https://hydra.nixos.org/build/233203075 at 2023-09-02
   - simple-ui # failure in job https://hydra.nixos.org/build/233248287 at 2023-09-02
   - simple-units # failure in job https://hydra.nixos.org/build/233215127 at 2023-09-02
@@ -1541,6 +1650,7 @@ broken-packages:
   - smtlib2 # failure in job https://hydra.nixos.org/build/233251831 at 2023-09-02
   - smuggler2 # failure in job https://hydra.nixos.org/build/233233932 at 2023-09-02
   - snail # failure in job https://hydra.nixos.org/build/252731890 at 2024-03-16
+  - snap-extras # previously transitively broken at 2025-09-08
   - snap-loader-dynamic # failure in job https://hydra.nixos.org/build/233197376 at 2023-09-02
   - snap-stream # failure in job https://hydra.nixos.org/build/233237969 at 2023-09-02
   - snaplet-coffee # failure in job https://hydra.nixos.org/build/252712879 at 2024-03-16
@@ -1583,14 +1693,19 @@ broken-packages:
   - stackcollapse-ghc # failure in job https://hydra.nixos.org/build/233250775 at 2023-09-02
   - staged-gg # failure in job https://hydra.nixos.org/build/233252183 at 2023-09-02
   - starter-snake-haskell # failure in job https://hydra.nixos.org/build/236685019 at 2023-10-04
+  - state-plus # previously transitively broken at 2025-09-08
   - static-canvas # failure in job https://hydra.nixos.org/build/295097206 at 2025-04-22
   - static-ls # failure in job https://hydra.nixos.org/build/233199876 at 2023-09-02
   - statistics-skinny # failure in job https://hydra.nixos.org/build/233233994 at 2023-09-02
   - staversion # failure in job https://hydra.nixos.org/build/252719926 at 2024-03-16
+  - stc-lang # previously transitively broken at 2025-09-08
   - stm-actor # failure in job https://hydra.nixos.org/build/252722896 at 2024-03-16
   - stooq-api # failure in job https://hydra.nixos.org/build/233200858 at 2023-09-02
   - stopwatch # failure in job https://hydra.nixos.org/build/252716540 at 2024-03-16
   - storable-offset # failure in job https://hydra.nixos.org/build/233242993 at 2023-09-02
+  - storable-static-array # previously transitively broken at 2025-09-08
+  - StrategyLib # previously transitively broken at 2025-09-08
+  - stratux-types # previously transitively broken at 2025-09-08
   - streaming-benchmarks # failure in job https://hydra.nixos.org/build/233216756 at 2023-09-02
   - streaming-cassava # failure in job https://hydra.nixos.org/build/233208371 at 2023-09-02
   - streaming-conduit # failure in job https://hydra.nixos.org/build/233259762 at 2023-09-02
@@ -1628,6 +1743,7 @@ broken-packages:
   - sugar # failure in job https://hydra.nixos.org/build/233202489 at 2023-09-02
   - suitable # failure in job https://hydra.nixos.org/build/233225075 at 2023-09-02
   - summer # failure in job https://hydra.nixos.org/build/252728622 at 2024-03-16
+  - supernova # previously transitively broken at 2025-09-08
   - superrecord # failure in job https://hydra.nixos.org/build/233249988 at 2023-09-02
   - supervisors # failure in job https://hydra.nixos.org/build/233238299 at 2023-09-02
   - supply-chain-core # failure in job https://hydra.nixos.org/build/252715612 at 2024-03-16
@@ -1636,6 +1752,7 @@ broken-packages:
   - sweet-egison # failure in job https://hydra.nixos.org/build/295097344 at 2025-04-22
   - swiss # failure in job https://hydra.nixos.org/build/233251942 at 2023-09-02
   - swiss-ephemeris # failure in job https://hydra.nixos.org/build/233250845 at 2023-09-02
+  - switch # previously transitively broken at 2025-09-08
   - sws # failure in job https://hydra.nixos.org/build/233246954 at 2023-09-02
   - syb-with-class # failure in job https://hydra.nixos.org/build/233222818 at 2023-09-02
   - sydtest-autodocodec # failure in job https://hydra.nixos.org/build/295097354 at 2025-04-22
@@ -1650,6 +1767,7 @@ broken-packages:
   - systemd-ntfy # failure in job https://hydra.nixos.org/build/236686880 at 2023-10-04
   - systemd-socket-activation # failure in job https://hydra.nixos.org/build/295097415 at 2025-04-22
   - tableaux # failure in job https://hydra.nixos.org/build/233230428 at 2023-09-02
+  - tagsoup-parsec # previously transitively broken at 2025-09-08
   - tahoe-capabilities # failure in job https://hydra.nixos.org/build/233253813 at 2023-09-02
   - tahoe-chk # failure in updateAutotoolsGnuConfigScriptsPhase in job https://hydra.nixos.org/build/237298038 at 2023-10-21
   - tahoe-great-black-swamp-types # failure in job https://hydra.nixos.org/build/252721139 at 2024-03-16
@@ -1688,6 +1806,7 @@ broken-packages:
   - text-format # failure in job https://hydra.nixos.org/build/295097568 at 2025-04-22
   - text-replace # failure in job https://hydra.nixos.org/build/252727577 at 2024-03-16
   - text1 # failure in job https://hydra.nixos.org/build/233252861 at 2023-09-02
+  - tga # previously transitively broken at 2025-09-08
   - thank-you-stars # failure in job https://hydra.nixos.org/build/233219923 at 2023-09-02
   - theatre # failure in job https://hydra.nixos.org/build/295097627 at 2025-04-22
   - themoviedb # failure in job https://hydra.nixos.org/build/233233008 at 2023-09-02
@@ -1698,8 +1817,10 @@ broken-packages:
   - tikzsd # failure in job https://hydra.nixos.org/build/233224431 at 2023-09-02
   - time-parsers # failure in job https://hydra.nixos.org/build/295097665 at 2025-04-22
   - time-qq # failure in job https://hydra.nixos.org/build/233218378 at 2023-09-02
+  - timeplot # previously transitively broken at 2025-09-08
   - timezone-detect # failure in job https://hydra.nixos.org/build/233205213 at 2023-09-02
   - tini # failure in job https://hydra.nixos.org/build/252732072 at 2024-03-16
+  - tinkoff-invest-sdk # previously transitively broken at 2025-09-08
   - tinyapp # failure in job https://hydra.nixos.org/build/283207451 at 2024-12-31
   - tinyid # failure in job https://hydra.nixos.org/build/233249999 at 2023-09-02
   - tinytools # failure in job https://hydra.nixos.org/build/295097699 at 2025-04-22
@@ -1715,11 +1836,16 @@ broken-packages:
   - tonaparser # failure in job https://hydra.nixos.org/build/233224261 at 2023-09-02
   - toolbox # failure in job https://hydra.nixos.org/build/237240871 at 2023-10-21
   - tostring # failure in job https://hydra.nixos.org/build/295097731 at 2025-04-22
+  - TotalMap # previously transitively broken at 2025-09-08
   - tptp # failure in job https://hydra.nixos.org/build/233195607 at 2023-09-02
   - tracetree # failure in job https://hydra.nixos.org/build/233213937 at 2023-09-02
+  - tracing-control # previously transitively broken at 2025-09-08
   - trackit # failure in job https://hydra.nixos.org/build/233243891 at 2023-09-02
   - trade-journal # failure in job https://hydra.nixos.org/build/252737021 at 2024-03-16
+  - transf # previously transitively broken at 2025-09-08
   - transformers-free # failure in job https://hydra.nixos.org/build/252717332 at 2024-03-16
+  - trasa-form # previously transitively broken at 2025-09-08
+  - trasa-reflex # previously transitively broken at 2025-09-08
   - traverse-code # failure in job https://hydra.nixos.org/build/233236749 at 2023-09-02
   - treap # failure in job https://hydra.nixos.org/build/233248089 at 2023-09-02
   - tree-monad # failure in job https://hydra.nixos.org/build/233212246 at 2023-09-02
@@ -1727,7 +1853,9 @@ broken-packages:
   - triplesec # failure in job https://hydra.nixos.org/build/252718437 at 2024-03-16
   - trust-chain # failure in job https://hydra.nixos.org/build/233252622 at 2023-09-02
   - tslib # failure in job https://hydra.nixos.org/build/233225813 at 2023-09-02
+  - ttl-hashtables # previously transitively broken at 2025-09-08
   - ttn-client # failure in job https://hydra.nixos.org/build/233226059 at 2023-09-02
+  - tuntap # previously transitively broken at 2025-09-08
   - tuple-append-instances # failure in job https://hydra.nixos.org/build/233256201 at 2023-09-02
   - tuple-fields # failure in job https://hydra.nixos.org/build/252721117 at 2024-03-16
   - twee # failure in job https://hydra.nixos.org/build/302807024 at 2025-07-27
@@ -1772,6 +1900,7 @@ broken-packages:
   - uni-util # failure in job https://hydra.nixos.org/build/233219676 at 2023-09-02
   - unicode-general-category # failure in job https://hydra.nixos.org/build/233250572 at 2023-09-02
   - unicode-tricks # failure in job https://hydra.nixos.org/build/233258238 at 2023-09-02
+  - uniform-watch # previously transitively broken at 2025-09-08
   - unimap # failure in job https://hydra.nixos.org/build/299141969 at 2025-06-23
   - union-find # failure in job https://hydra.nixos.org/build/233245476 at 2023-09-02
   - unique-lang # failure in job https://hydra.nixos.org/build/295097999 at 2025-04-22
@@ -1790,6 +1919,8 @@ broken-packages:
   - updo # failure in job https://hydra.nixos.org/build/244399557 at 2024-01-01
   - url-bytes # failure in job https://hydra.nixos.org/build/233226116 at 2023-09-02
   - util # failure in job https://hydra.nixos.org/build/233234741 at 2023-09-02
+  - utxorpc-client # previously transitively broken at 2025-09-08
+  - utxorpc-server # previously transitively broken at 2025-09-08
   - uuagc-diagrams # failure in job https://hydra.nixos.org/build/233247645 at 2023-09-02
   - vado # failure in job https://hydra.nixos.org/build/233202865 at 2023-09-02
   - validationt # failure in job https://hydra.nixos.org/build/252739235 at 2024-03-16
@@ -1823,9 +1954,11 @@ broken-packages:
   - warc # failure in job https://hydra.nixos.org/build/233215734 at 2023-09-02
   - wasm # failure in job https://hydra.nixos.org/build/233249877 at 2023-09-02
   - wavefront # failure in job https://hydra.nixos.org/build/233248071 at 2023-09-02
+  - weave # previously transitively broken at 2025-09-08
   - web-inv-route # failure in job https://hydra.nixos.org/build/252728701 at 2024-03-16
   - web-plugins # failure in job https://hydra.nixos.org/build/233207596 at 2023-09-02
   - web-routes-happstack # failure in job https://hydra.nixos.org/build/295098198 at 2025-04-22
+  - web-routes-hsp # previously transitively broken at 2025-09-08
   - web-routes-wai # failure in job https://hydra.nixos.org/build/295098187 at 2025-04-22
   - web-view # failure in job https://hydra.nixos.org/build/244678837 at 2024-01-01
   - web3-ipfs # failure in job https://hydra.nixos.org/build/233235342 at 2023-09-02
@@ -1833,9 +1966,11 @@ broken-packages:
   - webby # failure in job https://hydra.nixos.org/build/233221764 at 2023-09-02
   - webdriver-precore # failure in job https://hydra.nixos.org/build/296523789 at 2025-05-14
   - webfinger-client # failure in job https://hydra.nixos.org/build/233252528 at 2023-09-02
+  - webify # previously transitively broken at 2025-09-08
   - webmention # failure in job https://hydra.nixos.org/build/233208899 at 2023-09-02
   - websockets-json # failure in job https://hydra.nixos.org/build/295098197 at 2025-04-22
   - wedged # failure in job https://hydra.nixos.org/build/252739136 at 2024-03-16
+  - weierstrass-functions # previously transitively broken at 2025-09-08
   - wgpu-raw-hs # failure in job https://hydra.nixos.org/build/233221814 at 2023-09-02
   - wide-word-instances # failure in job https://hydra.nixos.org/build/233253084 at 2023-09-02
   - wikicfp-scraper # failure in job https://hydra.nixos.org/build/233198432 at 2023-09-02
@@ -1844,6 +1979,7 @@ broken-packages:
   - wireguard-hs # failure in job https://hydra.nixos.org/build/233218722 at 2023-09-02
   - witherable-class # failure in job https://hydra.nixos.org/build/295098236 at 2025-04-22
   - wkt-geom # failure in job https://hydra.nixos.org/build/233199774 at 2023-09-02
+  - wolf # previously transitively broken at 2025-09-08
   - word16 # failure in job https://hydra.nixos.org/build/252737588 at 2024-03-16
   - word24 # failure in job https://hydra.nixos.org/build/233259494 at 2023-09-02
   - word8set # failure in job https://hydra.nixos.org/build/233246039 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index ee023d07e2bc..6d67108a33ea 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -1003,6 +1003,8 @@ self: {
       ];
       description = "Bessel J-function, Anger J-function, Weber E-function, and Anger-Weber function";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -5834,6 +5836,8 @@ self: {
       ];
       description = "GLFW OpenGL context creation for GPipe";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -11645,6 +11649,8 @@ self: {
       ];
       description = "Munkres' assignment algorithm (hungarian method)";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -12585,6 +12591,8 @@ self: {
       ];
       description = "Parse OpenStreetMap files";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -12887,6 +12895,8 @@ self: {
       ];
       description = "Unofficial Haskell Client Library for the Orchestrate.io API";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -16799,6 +16809,8 @@ self: {
         mtl
       ];
       license = "unknown";
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -17411,6 +17423,8 @@ self: {
       testToolDepends = [ markdown-unlit ];
       description = "A total map datatype";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -25197,6 +25211,8 @@ self: {
       ];
       description = "Model and test API surfaces algebraically";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -41207,6 +41223,8 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Please see the README on Github at <https://github.com/arbor/antiope#readme>";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -42421,7 +42439,9 @@ self: {
       ];
       description = "JSON-RPC API client for Accumulate blockchain";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "acme-app";
+      broken = true;
     }
   ) { };
 
@@ -44247,6 +44267,8 @@ self: {
       ];
       description = "A practical arithmetic encoding (aka Godel numbering) library";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -49239,6 +49261,8 @@ self: {
       ];
       description = "Server-side implementation of the Avers storage model";
       license = lib.licenses.gpl3Only;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -57316,6 +57340,8 @@ self: {
       ];
       description = "A collection of bioinformatics tools";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -57362,6 +57388,8 @@ self: {
       ];
       description = "BIP-0032: Hierarchical Deterministic Wallets for Bitcoin and other cryptocurrencies";
       license = lib.licenses.asl20;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -61953,6 +61981,8 @@ self: {
       ];
       description = "Like Maybe, but with a different Monoid instance";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -66557,6 +66587,8 @@ self: {
       ];
       description = "Tries with Bytes as keys";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -70570,7 +70602,9 @@ self: {
       ];
       description = "Calculation tool and library supporting units";
       license = "GPL";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "caldims";
+      broken = true;
     }
   ) { };
 
@@ -71662,6 +71696,8 @@ self: {
       ];
       description = "A package for integrating a variety of captcha solving services";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -71737,6 +71773,8 @@ self: {
       ];
       description = "A package for integrating a variety of captcha solving services";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -71778,6 +71816,8 @@ self: {
       ];
       description = "A package for integrating a variety of captcha solving services";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -71821,7 +71861,9 @@ self: {
       ];
       description = "Simple web-server for organizing car-pooling for an event";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "car-pool";
+      broken = true;
     }
   ) { };
 
@@ -74825,6 +74867,8 @@ self: {
       ];
       description = "A diagnostics library for Haskell";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -76252,6 +76296,8 @@ self: {
       ];
       description = "Constraint Handling Rules";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -76295,7 +76341,9 @@ self: {
       ];
       description = "AST + surface language around chr";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "chr-term";
+      broken = true;
     }
   ) { };
 
@@ -85420,6 +85468,8 @@ self: {
       ];
       description = "Binary and Hashable instances for TypeRep";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -88028,6 +88078,8 @@ self: {
       ];
       description = "Exact computation with constructible real numbers";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -108423,6 +108475,8 @@ self: {
       ];
       description = "reflex backend for diagrams drawing EDSL";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -120057,7 +120111,9 @@ self: {
       ];
       description = "A tiny language for understanding the lambda-calculus";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "elsa";
+      broken = true;
     }
   ) { };
 
@@ -122889,7 +122945,9 @@ self: {
       ];
       description = "JSON HTTP interface to Eros";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "eros-http";
+      broken = true;
     }
   ) { };
 
@@ -124506,6 +124564,8 @@ self: {
       ];
       description = "Ethereum Recursive Length Prefix Encoding";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -125074,6 +125134,8 @@ self: {
       ];
       description = "Provides common test specification for Store implementation";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -130576,7 +130638,9 @@ self: {
       executableToolDepends = [ c2hs ];
       description = "FFI to MXNet";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "mxnet-op-gen";
+      broken = true;
     }
   ) { inherit (pkgs) mxnet; };
 
@@ -130833,6 +130897,8 @@ self: {
       ];
       description = "A collection of standard models";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -130894,6 +130960,8 @@ self: {
       ];
       description = "Train a neural network with MXNet in Haskell";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -131206,6 +131274,8 @@ self: {
       ];
       description = "Tutorials on ffmpeg usage to play video/audio";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -134911,6 +134981,8 @@ self: {
       ];
       description = "Scotty server add-on for Fluid";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -138276,6 +138348,8 @@ self: {
       ];
       description = "Create games for free";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -139480,6 +139554,8 @@ self: {
       ];
       description = "A thin layer over USB to communicate with FTDI chips";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -139713,7 +139789,9 @@ self: {
       ];
       description = "Git hook which sends events to FunBot";
       license = lib.licenses.publicDomain;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "funbot-client-post-receive";
+      broken = true;
     }
   ) { };
 
@@ -162404,6 +162482,8 @@ self: {
       ];
       description = "Google Drive API access";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -166653,7 +166733,9 @@ self: {
       ];
       description = "scrapes google scholar, provides RSS feed";
       license = lib.licenses.gpl3Only;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "gscholar-rss";
+      broken = true;
     }
   ) { };
 
@@ -177366,7 +177448,9 @@ self: {
       executableToolDepends = [ hspec-discover ];
       description = "Haskell XMPP (eXtensible Message Passing Protocol, a.k.a. Jabber) library";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "haskell-xmpp-io-test";
+      broken = true;
     }
   ) { };
 
@@ -177785,6 +177869,8 @@ self: {
       ];
       description = "A haskell wrapper for PokeAPI.co (www.pokeapi.co)";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -179187,6 +179273,8 @@ self: {
       ];
       description = "Haskus binary format manipulation";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -181503,6 +181591,8 @@ self: {
           ];
           description = "Human friendly BLAS and Lapack bindings for Haskell";
           license = lib.licenses.bsd3;
+          hydraPlatforms = lib.platforms.none;
+          broken = true;
         }
       )
       {
@@ -181680,7 +181770,9 @@ self: {
       ];
       description = "Implementation of checkers (\"draughts\") board game - server application";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "hcheckersd";
+      broken = true;
     }
   ) { };
 
@@ -182491,6 +182583,8 @@ self: {
       ];
       description = "Full-weight logging based on fast-logger";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -182538,6 +182632,8 @@ self: {
       ];
       description = "Orphan instances for data types in heavy-logger package";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -194804,6 +194900,8 @@ self: {
       testSystemDepends = [ ocilib ];
       description = "FFI binding to OCILIB";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { ocilib = null; };
 
@@ -194862,7 +194960,9 @@ self: {
       ];
       description = "OIS bindings";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "OISConsole";
+      broken = true;
     }
   ) { OIS = null; };
 
@@ -195592,6 +195692,8 @@ self: {
       ];
       description = "Object-Oriented Programming in Haskell";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -205716,6 +205818,8 @@ self: {
       ];
       description = "hsp+jmacro support";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -208966,6 +209070,8 @@ self: {
       ];
       description = "Encoders based on `proto-lens` for gRPC over HTTP2";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -208997,6 +209103,8 @@ self: {
       ];
       description = "Encoders based on `proto3-wire` for gRPC over HTTP2";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -216453,6 +216561,8 @@ self: {
       ];
       description = "Immutaball platformer game (prototype version)";
       license = lib.licenses.bsd0;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -222892,6 +223002,8 @@ self: {
       ];
       description = "Ivory register bindings for the Atmega328p";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -223089,6 +223201,8 @@ self: {
       ];
       description = "Conversions from ixset-typed to other containers";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -229373,6 +229487,8 @@ self: {
       ];
       description = "Haskell on Gtk rails - Gtk-based View for MVC applications";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -240089,7 +240205,9 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Move/rename according a set of rules";
       license = lib.licenses.isc;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "librarian-exe";
+      broken = true;
     }
   ) { };
 
@@ -241491,7 +241609,9 @@ self: {
       testToolDepends = [ tasty-discover ];
       description = "LightStep OpenTracing client library";
       license = lib.licenses.asl20;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "lightstep-haskell-stress-test";
+      broken = true;
     }
   ) { };
 
@@ -244346,6 +244466,8 @@ self: {
       ];
       description = "Live coding of MIDI music";
       license = "GPL";
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -245493,6 +245615,8 @@ self: {
       ];
       description = "GNU Gettext-based messages localization library";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -255368,7 +255492,9 @@ self: {
       ];
       description = "A Micro service gateway";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "simple-gateway";
+      broken = true;
     }
   ) { };
 
@@ -255658,6 +255784,8 @@ self: {
       ];
       description = "Microformats 2 types (with Aeson instances)";
       license = lib.licenses.publicDomain;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -256240,7 +256368,9 @@ self: {
       ];
       description = "A Memory-like (Concentration, Pairs, ...) game for tones";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "midimory";
+      broken = true;
     }
   ) { };
 
@@ -267879,6 +268009,8 @@ self: {
         unordered-containers
       ];
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -269231,6 +269363,8 @@ self: {
       ];
       description = "TLS support for mysql-haskell package using openssl";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -269813,6 +269947,8 @@ self: {
       ];
       description = "A named lock that is created on demand";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -270346,6 +270482,8 @@ self: {
       ];
       description = "Variable-sized numbers from type-level nats";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -271726,6 +271864,8 @@ self: {
       ];
       description = "Netclock protocol";
       license = lib.licenses.gpl3Only;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -273746,7 +273886,9 @@ self: {
       ];
       description = "Exact and approximate synthesis of quantum circuits";
       license = lib.licenses.gpl3Only;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "gridsynth";
+      broken = true;
     }
   ) { };
 
@@ -275992,6 +276134,8 @@ self: {
       ];
       description = "Wrapper of nonlinear-optimization package for using with AD package";
       license = lib.licenses.gpl3Only;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -276027,6 +276171,8 @@ self: {
       ];
       description = "Wrapper of nonlinear-optimization package for using with backprop package";
       license = lib.licenses.gpl3Only;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -277574,6 +277720,8 @@ self: {
       ];
       description = "Unified interface to various numerical optimization algorithms";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -277618,6 +277766,8 @@ self: {
       ];
       description = "Wrapper of numeric-optimization package for using with AD package";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -277754,6 +277904,8 @@ self: {
       doCheck = false;
       description = "Quasi-quoters for numbers of different bases";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -277982,6 +278134,8 @@ self: {
       libraryHaskellDepends = [ base ];
       description = "Type-level (low cardinality) integers";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -278654,6 +278808,8 @@ self: {
       ];
       description = "Composable concurrent computation done right";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -281165,7 +281321,9 @@ self: {
       ];
       description = "Program that sends traffic through SSH tunnels on-demand";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "on-demand-ssh-tunnel";
+      broken = true;
     }
   ) { };
 
@@ -282627,6 +282785,8 @@ self: {
       ];
       description = "Fetch exchange rates from OpenExchangeRates.org";
       license = "unknown";
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -282864,6 +283024,8 @@ self: {
       ];
       description = "Implementation of the OpenPGP message format";
       license = "unknown";
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -285577,6 +285739,8 @@ self: {
       ];
       description = "Statistics visualizer for org-mode";
       license = lib.licenses.gpl3Only;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -290193,6 +290357,8 @@ self: {
       ];
       description = "Reasonable default import";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -290214,6 +290380,8 @@ self: {
       ];
       description = "Prelude with only useful functions";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -290315,6 +290483,8 @@ self: {
       ];
       description = "The Haskell library and examples for the kids programming robot paprika";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -290634,7 +290804,9 @@ self: {
       testHaskellDepends = [ base ];
       description = "http proxy server";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "paranoia";
+      broken = true;
     }
   ) { };
 
@@ -293099,7 +293271,9 @@ self: {
       ];
       description = "A webpage scraper for Patreon which dumps a list of patrons to a text file";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "patronscraper";
+      broken = true;
     }
   ) { };
 
@@ -293204,6 +293378,8 @@ self: {
       ];
       description = "Pattern tries";
       license = lib.licenses.mpl20;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -293322,6 +293498,8 @@ self: {
       ];
       description = "pbc for HsLua";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -293486,7 +293664,9 @@ self: {
         validity
       ];
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "pcapng-exe";
+      broken = true;
     }
   ) { };
 
@@ -293521,6 +293701,8 @@ self: {
       ];
       description = "A one file compiler for PCF";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -294752,6 +294934,8 @@ self: {
       ];
       description = "Periodic task system haskell client";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -297087,7 +297271,9 @@ self: {
       ];
       description = "browse directory listing webpages and download files from them";
       license = lib.licenses.publicDomain;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "pgdl";
+      broken = true;
     }
   ) { };
 
@@ -299850,6 +300036,8 @@ self: {
       ];
       description = "Reactively combines Producers so that a value is yielded as soon as possible";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -300034,6 +300222,8 @@ self: {
       ];
       description = "Miscellaneous utilities for pipes, required by glazier-tutorial";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -313929,6 +314119,8 @@ self: {
       ];
       description = "Export metrics from /proc for the current process";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -317690,7 +317882,9 @@ self: {
       ];
       description = "Creating graphics for pencil puzzles, command line tools";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "drawpuzzle";
+      broken = true;
     }
   ) { };
 
@@ -318979,6 +319173,8 @@ self: {
       ];
       description = "Parsing for Presto SQL queries";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -322969,6 +323165,8 @@ self: {
       ];
       description = "Common text/parsing tools for Razom language packages";
       license = lib.licenses.publicDomain;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -323831,6 +324029,8 @@ self: {
       ];
       description = "Examples for the reactive-banana library, using wxHaskell";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -325362,6 +325562,8 @@ self: {
       ];
       description = "Library for interfacing with Reddit's API";
       license = lib.licenses.bsd2;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -325553,6 +325755,8 @@ self: {
       ];
       description = "Yet another redis client";
       license = lib.licenses.mpl20;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -330748,7 +330952,9 @@ self: {
       ];
       description = "Reserve reloads web applications";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "reserve";
+      broken = true;
     }
   ) { };
 
@@ -331252,6 +331458,8 @@ self: {
         xmlhtml
       ];
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -333892,6 +334100,8 @@ self: {
       ];
       description = "Haskell implementation of the RNCryptor file format";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -334212,6 +334422,8 @@ self: {
       ];
       description = "A build system for incremental, parallel, and demand-driven computations";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -339786,6 +339998,8 @@ self: {
       ];
       description = "scalpel scrapers for search engines";
       license = lib.licenses.gpl3Only;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -340723,6 +340937,8 @@ self: {
       ];
       description = "Html form validation using `ditto`";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -341077,7 +341293,9 @@ self: {
       ];
       description = "scroll(6), a roguelike game";
       license = lib.licenses.gpl2Only;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "scroll";
+      broken = true;
     }
   ) { };
 
@@ -345969,6 +346187,8 @@ self: {
       testToolDepends = [ hspec-discover ];
       description = "Automatically derive javascript functions to query servant webservices";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -353924,6 +354144,8 @@ self: {
       ];
       description = "Connector package for integrating postgresql-orm with the Simple web framework";
       license = lib.licenses.lgpl3Only;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -358510,6 +358732,8 @@ self: {
       ];
       description = "A collection of useful helpers and utilities for Snap web applications";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -365869,6 +366093,8 @@ self: {
       ];
       description = "MonadPlus for StateT";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -366823,7 +367049,9 @@ self: {
       ];
       description = "A library for implicit, monadic dataflow parallelism";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "ohua-stream-bench";
+      broken = true;
     }
   ) { };
 
@@ -368025,6 +368253,8 @@ self: {
       ];
       description = "Statically-sized array wrappers with Storable instances for FFI marshaling";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -368498,6 +368728,8 @@ self: {
       ];
       description = "A library for reading JSON output from stratux";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -373576,6 +373808,8 @@ self: {
       ];
       description = "Apache Pulsar client for Haskell";
       license = lib.licenses.asl20;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -374760,6 +374994,8 @@ self: {
       ];
       description = "Nintendo Switch Controller Library";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -378674,6 +378910,8 @@ self: {
       ];
       description = "Tokenizes Tag, so [ Tag ] can be used as parser input";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -387743,6 +387981,8 @@ self: {
       ];
       description = "Reading and writing of tga image files";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -391312,7 +391552,9 @@ self: {
       ];
       description = "A tool for visualizing time series from log files";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "tplot";
+      broken = true;
     }
   ) { };
 
@@ -391764,6 +392006,8 @@ self: {
       libraryToolDepends = [ proto-lens-protoc ];
       description = "gRPC based SDK for Tinkoff Invest API V2";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -395437,6 +395681,8 @@ self: {
       ];
       description = "Distributed tracing";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -395662,7 +395908,9 @@ self: {
       ];
       description = "Text transformer and interpreter";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "transf";
+      broken = true;
     }
   ) { };
 
@@ -395904,6 +396152,8 @@ self: {
       ];
       description = "generate forms using lucid, ditto and trasa";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -395941,6 +396191,8 @@ self: {
       ];
       description = "Reactive Type Safe Routing";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -397500,6 +397752,8 @@ self: {
       ];
       description = "Extends hashtables so that entries added can be expired after a TTL";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -397681,6 +397935,8 @@ self: {
       ];
       description = "Interface to TUN/TAP drivers";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -403714,6 +403970,8 @@ self: {
       ];
       description = "uniform wrapper for watch";
       license = "GPL";
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -406858,6 +407116,8 @@ self: {
       ];
       description = "An SDK for clients of the UTxO RPC specification";
       license = lib.licenses.asl20;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -406938,7 +407198,9 @@ self: {
       ];
       description = "An SDK for UTxO RPC services";
       license = lib.licenses.asl20;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "server-example";
+      broken = true;
     }
   ) { };
 
@@ -415538,6 +415800,8 @@ self: {
       doHaddock = false;
       description = "Compositional breadth-first walks";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -415949,6 +416213,8 @@ self: {
       ];
       description = "Adds XMLGenerator instance for RouteT monad";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -418005,7 +418271,9 @@ self: {
       ];
       description = "webfont generator";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "webify";
+      broken = true;
     }
   ) { };
 
@@ -418777,6 +419045,8 @@ self: {
       ];
       description = "Weierstrass Elliptic Functions";
       license = lib.licenses.bsd3;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
@@ -421038,6 +421308,8 @@ self: {
       ];
       description = "Amazon Simple Workflow Service Wrapper";
       license = lib.licenses.mit;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
   ) { };
 
