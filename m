From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm-analyse: drop package
Date: Wed, 16 Sep 2026 08:13:19 +0000
Message-ID: <563810.patch.d4e27aed768d@nixpkgs.nixlore.dev>
In-Reply-To: <563810@nixpkgs.nixlore.dev>
References: <563810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563810/commits/d4e27aed768d6c7797cdb530591b30ef92cf5d73
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix    |   3 +-
 .../elm/packages/elm-analyse/default.nix      |  58 -------
 .../elm/packages/elm-analyse/elm-srcs.nix     | 152 ------------------
 .../elm/packages/elm-analyse/registry.dat     | Bin 887 -> 0 bytes
 .../elm/packages/elm-analyse/update.sh        |  17 --
 5 files changed, 1 insertion(+), 229 deletions(-)
 delete mode 100644 pkgs/development/compilers/elm/packages/elm-analyse/default.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/elm-analyse/elm-srcs.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/elm-analyse/registry.dat
 delete mode 100755 pkgs/development/compilers/elm/packages/elm-analyse/update.sh

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 6bfc64302fa4..9c07aa4261de 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -35,8 +35,6 @@ lib.makeScope pkgs.newScope (
         inherit (self) elm;
       };
 
-      elm-analyse = callPackage ./packages/elm-analyse { };
-
       elm-doc-preview = callPackage ./packages/elm-doc-preview { };
 
       elm-git-install = callPackage ./packages/elm-git-install { };
@@ -70,6 +68,7 @@ lib.makeScope pkgs.newScope (
       elm-wrap = callPackage ./packages/elm-wrap { };
     }
     // lib.optionalAttrs config.allowAliases {
+      elm-analyse = throw "elmPackages.elm-analyse has not be released since May 2019 so it has been removed."; # Added 2026-09-16
       create-elm-app = throw "'elmPackages.create-elm-app' has not had a release since December 2020, so it was removed."; # Added 2025-11-15
       elm-pages = throw "'elmPackages.elm-pages' has been removed, as it was broken in nixpkgs and was not maintained."; # Added 2025-11-15
     }
diff --git a/pkgs/development/compilers/elm/packages/elm-analyse/default.nix b/pkgs/development/compilers/elm/packages/elm-analyse/default.nix
deleted file mode 100644
index 6f8a5376b9bc..000000000000
--- a/pkgs/development/compilers/elm/packages/elm-analyse/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-  elmPackages,
-}:
-
-buildNpmPackage (finalAttrs: {
-  pname = "elm-analyse";
-  version = "0.16.5";
-
-  src = fetchFromGitHub {
-    owner = "stil4m";
-    repo = "elm-analyse";
-    tag = finalAttrs.version;
-    hash = "sha256-GFHhHf+JOXGcm0CZEDGMuuTR3CXBdSkYDGRHZ63pE64=";
-  };
-
-  npmDepsHash = "sha256-B/PzGOaxdKSt82ax0izeadsMsz+I0v4wkye3zgNxMF8=";
-
-  npmFlags = [ "--ignore-scripts" ];
-
-  nativeBuildInputs = [
-    elmPackages.elm
-  ];
-
-  postConfigure =
-    (elmPackages.fetchElmDeps {
-      elmPackages = import ./elm-srcs.nix;
-      elmVersion = elmPackages.elm.version;
-      registryDat = ./registry.dat;
-    })
-    + ''
-      ln -sf ${lib.getExe elmPackages.elm} node_modules/.bin/elm
-    '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    make
-
-    runHook postBuild
-  '';
-
-  postInstall = ''
-    rm -rf $out/lib/node_modules/elm-analyse/node_modules/.bin/
-  '';
-
-  passthru.updateScript = ./update.sh;
-
-  meta = {
-    description = "Analyse your Elm code, identify deficiencies and apply best practices";
-    homepage = "https://stil4m.github.io/elm-analyse/";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "elm-analyse";
-  };
-})
diff --git a/pkgs/development/compilers/elm/packages/elm-analyse/elm-srcs.nix b/pkgs/development/compilers/elm/packages/elm-analyse/elm-srcs.nix
deleted file mode 100644
index 2d7cbc52f144..000000000000
--- a/pkgs/development/compilers/elm/packages/elm-analyse/elm-srcs.nix
+++ /dev/null
@@ -1,152 +0,0 @@
-{
-
-  "alex-tan/elm-dialog" = {
-    sha256 = "13dfpzrdi69jaj0hj2cnwg3g6wafhszg0grjw4z3imd0b9avz1hk";
-    version = "1.0.0";
-  };
-
-  "elm-community/dict-extra" = {
-    sha256 = "05ll04wf03m8ic109dz2dbq6pah23m70c4wwyr35026dhmws35n0";
-    version = "2.4.0";
-  };
-
-  "elm-community/graph" = {
-    sha256 = "1rwsq2126q0rb4vmy95ajxfm3m063d6lw0p90d510nzcrbm9bxbc";
-    version = "6.0.0";
-  };
-
-  "elm-community/intdict" = {
-    sha256 = "09i1fk63gp6sr6kc6ccs8g0kxvqhw5czghi9cl8flizanrgcmva1";
-    version = "3.0.0";
-  };
-
-  "elm-community/list-extra" = {
-    sha256 = "06ddwrc0ai0pn5mw99a1d9xnihkliyvq0qvzn32z1l88msflrib7";
-    version = "8.2.2";
-  };
-
-  "elm-community/maybe-extra" = {
-    sha256 = "10jykkdmqpvhbcm50867a894272j4z6jc9r5jy35cz8jfi9j8xv9";
-    version = "5.0.0";
-  };
-
-  "elm-explorations/markdown" = {
-    sha256 = "0k3110ixa4wwf3vkkdplagwah9ypr965qxr1y147rnsc1xsxmr6y";
-    version = "1.0.0";
-  };
-
-  "elm/browser" = {
-    sha256 = "1zlmx672glg7fdgkvh5jm47y85pv7pdfr5mkhg6x7ar6k000vyka";
-    version = "1.0.1";
-  };
-
-  "elm/core" = {
-    sha256 = "1l0qdbczw91kzz8sx5d5zwz9x662bspy7p21dsr3f2rigxiix2as";
-    version = "1.0.2";
-  };
-
-  "elm/html" = {
-    sha256 = "1n3gpzmpqqdsldys4ipgyl1zacn0kbpc3g4v3hdpiyfjlgh8bf3k";
-    version = "1.0.0";
-  };
-
-  "elm/http" = {
-    sha256 = "1igmm89ialzrjib1j8xagkxalq1x2gj4l0hfxcd66mpwmvg7psl8";
-    version = "1.0.0";
-  };
-
-  "elm/json" = {
-    sha256 = "0kjwrz195z84kwywaxhhlnpl3p251qlbm5iz6byd6jky2crmyqyh";
-    version = "1.1.3";
-  };
-
-  "elm/parser" = {
-    sha256 = "0a3cxrvbm7mwg9ykynhp7vjid58zsw03r63qxipxp3z09qks7512";
-    version = "1.1.0";
-  };
-
-  "elm/project-metadata-utils" = {
-    sha256 = "1d4rd4grrnbdvj9gf00h7dr6hbkjzawgkzpizfrkp1z1pyr3mvq9";
-    version = "1.0.0";
-  };
-
-  "elm/regex" = {
-    sha256 = "0lijsp50w7n1n57mjg6clpn9phly8vvs07h0qh2rqcs0f1jqvsa2";
-    version = "1.0.0";
-  };
-
-  "elm/time" = {
-    sha256 = "0vch7i86vn0x8b850w1p69vplll1bnbkp8s383z7pinyg94cm2z1";
-    version = "1.0.0";
-  };
-
-  "elm/url" = {
-    sha256 = "0av8x5syid40sgpl5vd7pry2rq0q4pga28b4yykn9gd9v12rs3l4";
-    version = "1.0.0";
-  };
-
-  "krisajenkins/remotedata" = {
-    sha256 = "0sjrgpsy4aci0h6qndqx70cnfd065hlkh1rxk0lc93z22sdj4knl";
-    version = "5.0.0";
-  };
-
-  "rundis/elm-bootstrap" = {
-    sha256 = "155rqa2hh9h5s0ryqv4pn40vwl2klk3zg8b2xf48z5ky8fdrr31c";
-    version = "5.2.0";
-  };
-
-  "stil4m/elm-syntax" = {
-    sha256 = "182fz12a115j3wz3fkc209mq8rbbqmvl237pmrvygmvbxwv4ix37";
-    version = "7.1.1";
-  };
-
-  "avh4/elm-color" = {
-    sha256 = "0n16wnvp87x9az3m5qjrl6smsg7051m719xn5d244painx8xmpzq";
-    version = "1.0.0";
-  };
-
-  "avh4/elm-fifo" = {
-    sha256 = "1ka0iz2psr75h4qz7hh5z1prclah1nais9aaycaxapfd7inqmrrc";
-    version = "1.0.4";
-  };
-
-  "elm-community/json-extra" = {
-    sha256 = "0hwlhdlvd5xi866m9bpnabcg2qrgcvfj34p1x1mhx85ymr3gv9mv";
-    version = "4.2.0";
-  };
-
-  "elm/virtual-dom" = {
-    sha256 = "0q1v5gi4g336bzz1lgwpn5b1639lrn63d8y6k6pimcyismp2i1yg";
-    version = "1.0.2";
-  };
-
-  "etaque/elm-response" = {
-    sha256 = "0vydmczvlxkvbjsjpfwad5m77y3155dp8wx648xf1ya3vsy4m5kf";
-    version = "3.1.0";
-  };
-
-  "rtfeldman/elm-hex" = {
-    sha256 = "1y0aa16asvwdqmgbskh5iba6psp43lkcjjw9mgzj3gsrg33lp00d";
-    version = "1.0.0";
-  };
-
-  "rtfeldman/elm-iso8601-date-strings" = {
-    sha256 = "1fa5sslklldy0dq8bm0zdkb9ni50yxhb09xb6lgk00x55bmza9ik";
-    version = "1.1.3";
-  };
-
-  "stil4m/structured-writer" = {
-    sha256 = "0xr95m8k42vwyff91vfd4q59fhnmhywyj20nzxqhl7blk82hnwj0";
-    version = "1.0.2";
-  };
-
-  "elm-explorations/test" = {
-    sha256 = "1fsd7bajm7qa93r5pn3mdafqh3blpzya601jbs9l238p0hmvh576";
-    version = "1.2.2";
-  };
-
-  "elm/random" = {
-    sha256 = "138n2455wdjwa657w6sjq18wx2r0k60ibpc4frhbqr50sncxrfdl";
-    version = "1.0.0";
-  };
-}
diff --git a/pkgs/development/compilers/elm/packages/elm-analyse/registry.dat b/pkgs/development/compilers/elm/packages/elm-analyse/registry.dat
deleted file mode 100644
index ff41075cf05baeac0d56fce1e7c16166493c6f85..0000000000000000000000000000000000000000
GIT binary patch
literal 0
HcmV?d00001

literal 887
zcmZR8067T7AjgrIlUku$l9<Ppnv<)Wl9`y3pUw!CWME)mNi54S;RHz~=jY@Xq04Z9
zWYRLz@);ReV49dyb8^{}it@{gQ;QfG;5tCUEXnyrsf-Lv$Vyo<N^*1Hsu&o+>M}}7
z3ed%}iu3ar8JUswvK1s2fowr21?d(mD9X=DO)k;RO)W`GNi0d!EiK8+DMly)+rd_p
zn3s~Dizdoil$xGefhNdOl9`)|CdOP^gzjqYvdp5A(!?BHu(5DY@`A!BIX^eIG%vHH
zk}D-MxkNX$qNFI12_9q&sA^c#ixLYm*kC?oK$B+A%qszz0uKsw1zez@g4n?VcLtgv
zTsfJ=P<L=J!4;vpgF82|GAR{e5G%qp0w52iRutsq7bTWt=I0f2<R%tnr{tICA%zi!
zB9@ZW;u1!LRcxsxiG`)9JRrl0Qi}`n^NLfM5eD#N7iAVFW~Jt3XXX`i6{Y6pm!yK?
z63HE$MI~veIVrh`dF&uVGEm|TAt?cp%q-5gFf%aJO-U?C)h#Y5%FIhIMoLU<MWuNu
znZ;o5C*|jt6qghw7O=vDg@LWOBs0e(7o10mEAvVcE7%#~ZiPw;7MB#2CYO{JrKaeX
M7iE@!Qa{`T0Q?fg!~g&Q

diff --git a/pkgs/development/compilers/elm/packages/elm-analyse/update.sh b/pkgs/development/compilers/elm/packages/elm-analyse/update.sh
deleted file mode 100755
index 2bc827f3c5ca..000000000000
--- a/pkgs/development/compilers/elm/packages/elm-analyse/update.sh
+++ /dev/null
@@ -1,17 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -i bash -p nix-update elm2nix nixfmt
-
-set -eu -o pipefail
-
-PACKAGE_DIR=$(realpath "$(dirname "$0")")
-
-# Update version, src and npm deps
-nix-update "$UPDATE_NIX_ATTR_PATH"
-
-# Update elm deps
-cp "$(nix-build -A "$UPDATE_NIX_ATTR_PATH".src)/elm.json" elm.json
-trap 'rm -rf elm.json registry.dat &> /dev/null' EXIT
-elm2nix convert >"$PACKAGE_DIR/elm-srcs.nix"
-nixfmt "$PACKAGE_DIR/elm-srcs.nix"
-elm2nix snapshot
-cp registry.dat "$PACKAGE_DIR/registry.dat"
