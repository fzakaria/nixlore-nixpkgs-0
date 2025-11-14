From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] elmPackages.elm-graphql: migrate from internal node-packages.nix set
Date: Fri, 14 Nov 2025 23:10:04 +0000
Message-ID: <461751.patch.630803b2cdb8@nixpkgs.nixlore.dev>
In-Reply-To: <461751@nixpkgs.nixlore.dev>
References: <461751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461751/commits/630803b2cdb823b1a7b0a07a66100762d3f93a17
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix    |   2 +
 .../elm/packages/elm-graphql/default.nix      |  49 ++++
 .../elm/packages/elm-graphql/elm-srcs.nix     | 232 ++++++++++++++++++
 .../elm/packages/elm-graphql/registry.dat     | Bin 0 -> 1459 bytes
 .../elm/packages/elm-graphql/update.sh        |  17 ++
 .../compilers/elm/packages/node/default.nix   |  11 -
 .../elm/packages/node/node-packages.json      |   2 +-
 .../elm/packages/node/node-packages.nix       | 169 -------------
 8 files changed, 301 insertions(+), 181 deletions(-)
 create mode 100644 pkgs/development/compilers/elm/packages/elm-graphql/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/elm-graphql/elm-srcs.nix
 create mode 100644 pkgs/development/compilers/elm/packages/elm-graphql/registry.dat
 create mode 100755 pkgs/development/compilers/elm/packages/elm-graphql/update.sh

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 3108ea298ff1..d072a1227495 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -61,6 +61,8 @@ lib.makeScope pkgs.newScope (
 
       elm-git-install = callPackage ./packages/elm-git-install { };
 
+      elm-graphql = callPackage ./packages/elm-graphql { };
+
       elm-json = callPackage ./packages/elm-json { };
 
       elm-language-server = callPackage ./packages/elm-language-server { };
diff --git a/pkgs/development/compilers/elm/packages/elm-graphql/default.nix b/pkgs/development/compilers/elm/packages/elm-graphql/default.nix
new file mode 100644
index 000000000000..aeae04edae50
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/elm-graphql/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  elmPackages,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "elm-graphql";
+  version = "4.3.2-beta.0";
+
+  src = fetchFromGitHub {
+    owner = "dillonkearns";
+    repo = "elm-graphql";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Wfp21QINwj93490XmdH1LUg8LSi44EupuDH+61srZL8=";
+  };
+
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail "elm-tooling install" "true"
+  '';
+
+  npmDepsHash = "sha256-Fx0ylqXHdu48mZSMtedyLyb4+Ssn4DrQ34pTJAy2x7c=";
+
+  nativeBuildInputs = [
+    elmPackages.elm
+  ];
+
+  npmFlags = [ "--ignore-scripts" ];
+
+  postConfigure = (
+    elmPackages.fetchElmDeps {
+      elmPackages = import ./elm-srcs.nix;
+      elmVersion = elmPackages.elm.version;
+      registryDat = ./registry.dat;
+    }
+  );
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Autogenerate type-safe GraphQL queries in Elm";
+    homepage = "https://github.com/dillonkearns/elm-graphql";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+    mainProgram = "elm-graphql";
+  };
+})
diff --git a/pkgs/development/compilers/elm/packages/elm-graphql/elm-srcs.nix b/pkgs/development/compilers/elm/packages/elm-graphql/elm-srcs.nix
new file mode 100644
index 000000000000..bb103f6fc76e
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/elm-graphql/elm-srcs.nix
@@ -0,0 +1,232 @@
+{
+
+  "dillonkearns/elm-cli-options-parser" = {
+    sha256 = "01pqjq8bhkn26mwhqnri2bmd4iq36kw5wbv3nqwnsghwd1jxbq78";
+    version = "3.2.0";
+  };
+
+  "dillonkearns/elm-pages" = {
+    sha256 = "1bih3frqs6p6gpna5in3vlvakl7yazpla6fas21xc7a3pqx5lh5p";
+    version = "10.2.0";
+  };
+
+  "elm-community/list-extra" = {
+    sha256 = "02grd0p5hc2gvdy4n723d1s28pm1grn95jrzic6jcgb26qh16vcc";
+    version = "8.7.0";
+  };
+
+  "elm-community/result-extra" = {
+    sha256 = "0bwiqjq4cgffbk8a6nqk1k4yhv1hwg96m2fhn5zbniwsm13lrm5m";
+    version = "2.4.0";
+  };
+
+  "elm-community/string-extra" = {
+    sha256 = "014l3lkglaniizwvr5pqbi4z7bb0piq0pp3fdifyd4rdp53ac23f";
+    version = "4.0.1";
+  };
+
+  "elm/core" = {
+    sha256 = "19w0iisdd66ywjayyga4kv2p1v9rxzqjaxhckp8ni6n8i0fb2dvf";
+    version = "1.0.5";
+  };
+
+  "elm/json" = {
+    sha256 = "0kjwrz195z84kwywaxhhlnpl3p251qlbm5iz6byd6jky2crmyqyh";
+    version = "1.1.3";
+  };
+
+  "elm/regex" = {
+    sha256 = "0lijsp50w7n1n57mjg6clpn9phly8vvs07h0qh2rqcs0f1jqvsa2";
+    version = "1.0.0";
+  };
+
+  "lukewestby/elm-string-interpolate" = {
+    sha256 = "07i4s9ggylvk3wj5r3nlbxajf496h0drh0p3hawfizrkcisjdnjy";
+    version = "1.0.4";
+  };
+
+  "Chadtech/elm-bool-extra" = {
+    sha256 = "1qiaj0fjzizynbjz2h89xsh7wx9mpf5ijabybl3y8sk5zzdw4awx";
+    version = "2.4.2";
+  };
+
+  "avh4/elm-color" = {
+    sha256 = "0n16wnvp87x9az3m5qjrl6smsg7051m719xn5d244painx8xmpzq";
+    version = "1.0.0";
+  };
+
+  "danfishgold/base64-bytes" = {
+    sha256 = "1xw4kq7r4zpx484wcnwwkcgzmr4wdxsv3i0j90ynnrjc68ydwgj1";
+    version = "1.1.0";
+  };
+
+  "danyx23/elm-mimetype" = {
+    sha256 = "0bj904nzdj9xpwi50f0rqm1had3kziqbn9fh68z0hkc2psppchcc";
+    version = "4.0.1";
+  };
+
+  "dillonkearns/elm-bcp47-language-tag" = {
+    sha256 = "025xqpnwmx3mk554h3lq6yg9mkslr1z5019jywj4ca5kl9qs67yb";
+    version = "2.0.0";
+  };
+
+  "dillonkearns/elm-date-or-date-time" = {
+    sha256 = "00rdd7mq39yllzx4jw5hgb72wsbkqwyg97h2x6kxhg4wd8z8whva";
+    version = "2.0.0";
+  };
+
+  "dillonkearns/elm-form" = {
+    sha256 = "0bm67mhd26ic3kr4ycrs99i3pazlkm44zbfnfszlzzimd7w56bmb";
+    version = "3.0.1";
+  };
+
+  "elm-community/basics-extra" = {
+    sha256 = "0safacqk5dkcb0rdafdq1yhsch7dki26jjplbsgvfrm1j8klvjhn";
+    version = "4.1.0";
+  };
+
+  "elm-community/maybe-extra" = {
+    sha256 = "185jy9jxx3bqf0xl3rmdxfqqmxzcr084llf32glr6hgl5agshywk";
+    version = "5.3.0";
+  };
+
+  "elm/browser" = {
+    sha256 = "0nagb9ajacxbbg985r4k9h0jadqpp0gp84nm94kcgbr5sf8i9x13";
+    version = "1.0.2";
+  };
+
+  "elm/bytes" = {
+    sha256 = "02ywbf52akvxclpxwj9n04jydajcbsbcbsnjs53yjc5lwck3abwj";
+    version = "1.0.8";
+  };
+
+  "elm/file" = {
+    sha256 = "1rljcb41dl97myidyjih2yliyzddkr2m7n74x7gg46rcw4jl0ny8";
+    version = "1.0.5";
+  };
+
+  "elm/html" = {
+    sha256 = "1n3gpzmpqqdsldys4ipgyl1zacn0kbpc3g4v3hdpiyfjlgh8bf3k";
+    version = "1.0.0";
+  };
+
+  "elm/http" = {
+    sha256 = "008bs76mnp48b4dw8qwjj4fyvzbxvlrl4xpa2qh1gg2kfwyw56v1";
+    version = "2.0.0";
+  };
+
+  "elm/parser" = {
+    sha256 = "0a3cxrvbm7mwg9ykynhp7vjid58zsw03r63qxipxp3z09qks7512";
+    version = "1.1.0";
+  };
+
+  "elm/random" = {
+    sha256 = "138n2455wdjwa657w6sjq18wx2r0k60ibpc4frhbqr50sncxrfdl";
+    version = "1.0.0";
+  };
+
+  "elm/time" = {
+    sha256 = "0vch7i86vn0x8b850w1p69vplll1bnbkp8s383z7pinyg94cm2z1";
+    version = "1.0.0";
+  };
+
+  "elm/url" = {
+    sha256 = "0av8x5syid40sgpl5vd7pry2rq0q4pga28b4yykn9gd9v12rs3l4";
+    version = "1.0.0";
+  };
+
+  "elm/virtual-dom" = {
+    sha256 = "1yvb8px2z62xd578ag2q0r5hd1vkz9y7dfkx05355iiy1d7jwq4v";
+    version = "1.0.3";
+  };
+
+  "fredcy/elm-parseint" = {
+    sha256 = "087c7p9m607p4pb9aziln3mqfczvkfm50fna5sxcsjlj45x7ibp6";
+    version = "2.0.1";
+  };
+
+  "jluckyiv/elm-utc-date-strings" = {
+    sha256 = "1wj4v1nmfxchkymic9a178dpcmhvb4ilcqyg8nhcdxcplxa133sz";
+    version = "1.0.0";
+  };
+
+  "justinmimbs/date" = {
+    sha256 = "11ybasla0nrczpgw1anrmcgqmvl1r0jkrcb9k2v2psng35iwi5ij";
+    version = "4.1.0";
+  };
+
+  "mdgriffith/elm-codegen" = {
+    sha256 = "1qyk8icjj8qix2wsd4cpr1k27p5g5qvkpck84cw8jjyz3fm2ii3s";
+    version = "5.2.0";
+  };
+
+  "miniBill/elm-codec" = {
+    sha256 = "033idbfrl2ifffwxbhnsvyyf1ja3q3n3f5k91j1hg9gkzivqagmx";
+    version = "2.2.0";
+  };
+
+  "miniBill/elm-unicode" = {
+    sha256 = "1z0ydq2ylh1fx8mk11z4wf8cidb414sb66dmjvzyd7y6nbn75bsv";
+    version = "1.1.1";
+  };
+
+  "noahzgordon/elm-color-extra" = {
+    sha256 = "1km72jlmgg5iqxpnvzry9wavjlwcs0n3ks8wwdiy6rj2rmzm1z20";
+    version = "1.0.2";
+  };
+
+  "robinheghan/fnv1a" = {
+    sha256 = "1psvb14k72pg3m7fnqhp69dlkx2ads9mwhi1cdh866062306yvq5";
+    version = "1.0.0";
+  };
+
+  "robinheghan/murmur3" = {
+    sha256 = "15asmgr2zqh7rkywrg5647rpdqkpzxk02v5qc6ndj60jza3gsmjk";
+    version = "1.0.0";
+  };
+
+  "rtfeldman/elm-css" = {
+    sha256 = "1gwhgqwclc7clk1ns4qqzyn7b4wvcmccg9qavvb8m694qmwlkzjy";
+    version = "18.0.0";
+  };
+
+  "rtfeldman/elm-hex" = {
+    sha256 = "1y0aa16asvwdqmgbskh5iba6psp43lkcjjw9mgzj3gsrg33lp00d";
+    version = "1.0.0";
+  };
+
+  "rtfeldman/elm-iso8601-date-strings" = {
+    sha256 = "1ah491kgyicgvy1c9myylqvhzb7ya9kgmn0hcsv23ymvqgaf6b1a";
+    version = "1.1.4";
+  };
+
+  "stil4m/elm-syntax" = {
+    sha256 = "02z7mcdlvf4d2s9m077hhmvq7ybypk2aagcpacfhw25rcvrna9hp";
+    version = "7.3.8";
+  };
+
+  "stil4m/structured-writer" = {
+    sha256 = "02k32yaw275bivab90wy8qkbys3gg4fw53f798dzf1j9wharhg12";
+    version = "1.0.3";
+  };
+
+  "the-sett/elm-pretty-printer" = {
+    sha256 = "0jv0g78dd8j9rf1bspcllslcld75snhmg8hgwcr1c041jkhg0a2w";
+    version = "3.1.0";
+  };
+
+  "the-sett/elm-syntax-dsl" = {
+    sha256 = "09s318hvvb5yb3rvqdwp8nfp3zw2vlw8ip6vq85x8yn7gkk894df";
+    version = "6.0.3";
+  };
+
+  "wolfadex/elm-ansi" = {
+    sha256 = "0dym2pqykhhlsjbsbcn4972lq11fb7sf2ml6lia3xfiyf14v6fhq";
+    version = "3.0.0";
+  };
+
+  "elm-explorations/test" = {
+    sha256 = "10k8ja78zrvkmjx96l99lmngk1d9ix0m1n2rai9x0nw47i4vx8gh";
+    version = "2.2.0";
+  };
+}
diff --git a/pkgs/development/compilers/elm/packages/elm-graphql/registry.dat b/pkgs/development/compilers/elm/packages/elm-graphql/registry.dat
new file mode 100644
index 0000000000000000000000000000000000000000..132acea25fbe3cc0094f401a73634d06336a81b0
GIT binary patch
literal 1459
zcmZR806hrBpvU2yk(g4Fnw-Ixnv<)Wl%JoYn_5v)l*q)w1XaSol312u!U>X2&d<p&
zVuXn^FmR_N=A~s8XQb!nr0^sq7N?q-=q6Q`q!u$G6tSly=2cc08S{V)$j!`6EvYO>
zWnq9T;7Q5M$;r>lPE9PzD;5JON=hy;G1tvW%u6p#Oi$G<Nlb@3g@FN6d2&vsZhk>Y
zW`16=Zb4#EacU7WLOqIdQIP2=i6yDJ`9->5x+F6<6`>f_a1M~_wEUu6W*m+M2T4I<
zdTKEj!VKoroLu&#qWtpW)FMU(xHw3d6%sTI9IyZc39=;T7o{>Xu%d{iW#(XrWt8OR
zzypne0jxKpq@)0D1yn4nI6se(kr~-MHb}4_MG8naTTx<ON`5YynXE;r>8TZHf-InL
zLK9;yEkbt>cUfjpNoit^F4$PO6L>)ZnVg@STbh?yQVB{YnaRbv;8ezfFcei4S59Ve
z2}BJCJIpT(sA{-#6DyNaA&OYxwxKEFDM~Fa&4C)l#Dc>pp5l_C%)E4nSxAXf0Oa)4
zih`W{qC{{CV<|~3E@481Ia^v$YD#h?IB|nRIWw<>36WknvT{n3vnw;pL_h|WmLx-x
z9mKX`gy$K!vr3CgGV^jXbCZf$KuHrRWVmulvs24ci%XI!!TAHCTQ@VWB(<m@KPRyy
zm5~ANF|OQ{^rFnPw9JwWZjhbH`6;RCsd=mjCv)Ux=4Co%=H!6WFGxNa$wP2iu<p{l
zOppRbMAG5T%TLUxO3yD!$<O15Sdf!n1PM5#^v+$BpOl%Gk(!>7n8%uyS7w-q>{%p9
z_T18<+|nXrBx%l~lC;#El-$HTcCZD-#X|6CV?dM4KuN0zNePh7%;J0tGXq1^FlU4Z
z6<cvhW{ycN7f5MwWnM{Q1v@hb%qFO$U~x%NX>v(vQEG~Ac~NEwC{x3e8b?V+s%~*=
zNr@21h=QWjl9Ec@f+BFlFe5w!R|YO(AvWoz6z8xpAWSOH&q+&6Nv!}EI*ED3nQ$ov
F1^|3HSK|Nx

literal 0
HcmV?d00001

diff --git a/pkgs/development/compilers/elm/packages/elm-graphql/update.sh b/pkgs/development/compilers/elm/packages/elm-graphql/update.sh
new file mode 100755
index 000000000000..0829cdfec07b
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/elm-graphql/update.sh
@@ -0,0 +1,17 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p nix-update elm2nix nixfmt
+
+set -eu -o pipefail
+
+PACKAGE_DIR=$(realpath "$(dirname "$0")")
+
+# Update version, src and npm deps
+nix-update "$UPDATE_NIX_ATTR_PATH"
+
+# Update elm deps
+cp "$(nix-build -A "$UPDATE_NIX_ATTR_PATH".src)/generator/elm.json" elm.json
+trap 'rm -rf elm.json registry.dat &> /dev/null' EXIT
+elm2nix convert >"$PACKAGE_DIR/elm-srcs.nix"
+nixfmt "$PACKAGE_DIR/elm-srcs.nix"
+elm2nix snapshot
+cp registry.dat "$PACKAGE_DIR/registry.dat"
diff --git a/pkgs/development/compilers/elm/packages/node/default.nix b/pkgs/development/compilers/elm/packages/node/default.nix
index f63b153ae696..a99cf400a250 100644
--- a/pkgs/development/compilers/elm/packages/node/default.nix
+++ b/pkgs/development/compilers/elm/packages/node/default.nix
@@ -28,17 +28,6 @@ with elmLib;
       };
   };
 
-  elm-graphql = nodePkgs."@dillonkearns/elm-graphql" // {
-    meta =
-      with lib;
-      nodePkgs."@dillonkearns/elm-graphql".meta
-      // {
-        description = "Autogenerate type-safe GraphQL queries in Elm";
-        license = licenses.bsd3;
-        maintainers = [ maintainers.pedrohlc ];
-      };
-  };
-
   elm-pages = import ./elm-pages {
     inherit
       nodePkgs
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.json b/pkgs/development/compilers/elm/packages/node/node-packages.json
index 87003fa728b1..f621612d5c07 100644
--- a/pkgs/development/compilers/elm/packages/node/node-packages.json
+++ b/pkgs/development/compilers/elm/packages/node/node-packages.json
@@ -1 +1 @@
-["create-elm-app", "elm-pages", "@dillonkearns/elm-graphql"]
+["create-elm-app", "elm-pages"]
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.nix b/pkgs/development/compilers/elm/packages/node/node-packages.nix
index 43599bfc531b..98cc4843da04 100644
--- a/pkgs/development/compilers/elm/packages/node/node-packages.nix
+++ b/pkgs/development/compilers/elm/packages/node/node-packages.nix
@@ -3261,24 +3261,6 @@ let
         sha512 = "MJG9liiZ+ogc4TzUwuvbER1JRdgvUFSB5+VR/g5h82fGaIRWMWddtKBHi7/sVhfjQZ6SehlyhvQYrcYkaUIpLg==";
       };
     };
-    "cross-fetch-3.2.0" = {
-      name = "cross-fetch";
-      packageName = "cross-fetch";
-      version = "3.2.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/cross-fetch/-/cross-fetch-3.2.0.tgz";
-        sha512 = "Q+xVJLoGOeIMXZmbUK4HYk+69cQH6LudR0Vu/pRm2YlU/hDV9CiS0gKUMaWY5f2NeUH9C1nV3bsTlCo0FsTV1Q==";
-      };
-    };
-    "cross-spawn-5.1.0" = {
-      name = "cross-spawn";
-      packageName = "cross-spawn";
-      version = "5.1.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/cross-spawn/-/cross-spawn-5.1.0.tgz";
-        sha512 = "pTgQJ5KC0d2hcY8eyL1IzlBPYjTkyH72XRZPnLyKus2mBfNjQs3klqbJU2VILqZryAZUt9JOb3h/mWMy23/f5A==";
-      };
-    };
     "cross-spawn-6.0.5" = {
       name = "cross-spawn";
       packageName = "cross-spawn";
@@ -4143,15 +4125,6 @@ let
         sha512 = "Q0n9HRi4m6JuGIV1eFlmvJB7ZEVxu93IrMyiMsGC0lrMJMWzRgx6WGquyfQgZVb31vhGgXnfmPNNXmxnOkRBrg==";
       };
     };
-    "encoding-0.1.13" = {
-      name = "encoding";
-      packageName = "encoding";
-      version = "0.1.13";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/encoding/-/encoding-0.1.13.tgz";
-        sha512 = "ETBauow1T35Y/WZMkio9jiM0Z5xjHHmJ4XmjZOq1l/dXz3lr2sRn87nJy20RupqSh1F2m3HHPSp8ShIPQJrJ3A==";
-      };
-    };
     "end-of-stream-1.4.4" = {
       name = "end-of-stream";
       packageName = "end-of-stream";
@@ -4521,15 +4494,6 @@ let
         sha512 = "Nmb6QXkELsuBr24CJSkilo6UHHgbekK5UiZgfE6UHD3Eb27YC6oD+bhcT+tJ6cl8dmsgdQxnWlcry8ksBIBLpw==";
       };
     };
-    "extract-files-9.0.0" = {
-      name = "extract-files";
-      packageName = "extract-files";
-      version = "9.0.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/extract-files/-/extract-files-9.0.0.tgz";
-        sha512 = "CvdFfHkC95B4bBBk36hcEmvdR2awOdhhVUYH6S/zrVj3477zven/fJMYg7121h4T1xHZC+tetUpubpAhxwI7hQ==";
-      };
-    };
     "extsprintf-1.3.0" = {
       name = "extsprintf";
       packageName = "extsprintf";
@@ -4845,15 +4809,6 @@ let
         sha512 = "1lLKB2Mu3aGP1Q/2eCOx0fNbRMe7XdwktwOruhfqqd0rIJWwN4Dh+E3hrPSlDCXnSR7UtZ1N38rVXm+6+MEhJQ==";
       };
     };
-    "form-data-3.0.3" = {
-      name = "form-data";
-      packageName = "form-data";
-      version = "3.0.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/form-data/-/form-data-3.0.3.tgz";
-        sha512 = "q5YBMeWy6E2Un0nMGWMgI65MAKtaylxfNJGJxpGh45YDciZB4epbWpaAfImil6CPAPTYB4sh0URQNDRIZG5F2w==";
-      };
-    };
     "forwarded-0.2.0" = {
       name = "forwarded";
       packageName = "forwarded";
@@ -5268,24 +5223,6 @@ let
         sha512 = "RbJ5/jmFcNNCcDV5o9eTnBLJ/HszWV0P73bc+Ff4nS/rJj+YaS6IGyiOL0VoBYX+l1Wrl3k63h/KrH+nhJ0XvQ==";
       };
     };
-    "graphql-16.11.0" = {
-      name = "graphql";
-      packageName = "graphql";
-      version = "16.11.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/graphql/-/graphql-16.11.0.tgz";
-        sha512 = "mS1lbMsxgQj6hge1XZ6p7GPhbrtFwUFYi3wRzXAC/FmYnyXMTvvI3td3rjmQ2u8ewXueaSvRPWaEcgVVOT9Jnw==";
-      };
-    };
-    "graphql-request-3.7.0" = {
-      name = "graphql-request";
-      packageName = "graphql-request";
-      version = "3.7.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/graphql-request/-/graphql-request-3.7.0.tgz";
-        sha512 = "dw5PxHCgBneN2DDNqpWu8QkbbJ07oOziy8z+bK/TAXufsOLaETuVO4GkXrbs0WjhdKhBMN3BkpN/RIvUHkmNUQ==";
-      };
-    };
     "gray-matter-4.0.3" = {
       name = "gray-matter";
       packageName = "gray-matter";
@@ -7734,15 +7671,6 @@ let
         sha512 = "DWTRQR8b54rvschcZRREdsz7K84lnS8A6YJu8du3QLQ8f204SJbyTaA6NzYYbfUG97OTRKRv/0KZl82cTfpLhA==";
       };
     };
-    "node-fetch-2.7.0" = {
-      name = "node-fetch";
-      packageName = "node-fetch";
-      version = "2.7.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/node-fetch/-/node-fetch-2.7.0.tgz";
-        sha512 = "c4FRfUm/dbcWZ7U+1Wq0AwCyFL+3nt2bEw05wfxSz+DWpWsitgmSgYmy2dQdWyKC1694ELPqMs/YzUSNozLt8A==";
-      };
-    };
     "node-forge-0.10.0" = {
       name = "node-forge";
       packageName = "node-forge";
@@ -11289,15 +11217,6 @@ let
         sha512 = "nlLsUzgm1kfLXSXfRZMc1KLAugd4hqJHDTvc2hDIwS3mZAfMEuMbc03SujMF+GEcpaX/qboeycw6iO8JwVv2+g==";
       };
     };
-    "tr46-0.0.3" = {
-      name = "tr46";
-      packageName = "tr46";
-      version = "0.0.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/tr46/-/tr46-0.0.3.tgz";
-        sha512 = "N3WMsuqV66lT30CrXNbEjx4GEwlow3v6rr4mCcv6prnfwhS01rkgyFdjPNBYd9br7LpXV1+Emh01fHnq2Gdgrw==";
-      };
-    };
     "tree-dump-1.0.3" = {
       name = "tree-dump";
       packageName = "tree-dump";
@@ -11856,15 +11775,6 @@ let
         sha512 = "O84QOnr0icsbFGLS0O3bI5FswxzRr8/gHwWkDlQFskhSPryQXvrTMxjxGP4+iWYoauLoBvfDpkrOauZ+0iZpDA==";
       };
     };
-    "webidl-conversions-3.0.1" = {
-      name = "webidl-conversions";
-      packageName = "webidl-conversions";
-      version = "3.0.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/webidl-conversions/-/webidl-conversions-3.0.1.tgz";
-        sha512 = "2JAn3z8AR6rjK8Sm8orRC0h/bcl/DqL7tRPdGZ4I1CjdF+EaMLmYxBHyXuKL849eucPFhvBoxMsflfOb8kxaeQ==";
-      };
-    };
     "webpack-4.44.2" = {
       name = "webpack";
       packageName = "webpack";
@@ -11955,15 +11865,6 @@ let
         sha512 = "jXkLtsR42xhXg7akoDKvKWE40eJeI+2KZqcp2h3NsOrRnDvtWX36KcKl30dy+hxECivdk2BVUHVNrPtoMBUx6A==";
       };
     };
-    "whatwg-url-5.0.0" = {
-      name = "whatwg-url";
-      packageName = "whatwg-url";
-      version = "5.0.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/whatwg-url/-/whatwg-url-5.0.0.tgz";
-        sha512 = "saE57nupxk6v3HY35+jzBwYa0rKSy0XR8JSxZPwgLr7ys0IBzhGviA1/TUGJLmSVqs8pb9AnvICXEuOHLprYTw==";
-      };
-    };
     "which-1.3.1" = {
       name = "which";
       packageName = "which";
@@ -15621,74 +15522,4 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  "@dillonkearns/elm-graphql" = nodeEnv.buildNodePackage {
-    name = "_at_dillonkearns_slash_elm-graphql";
-    packageName = "@dillonkearns/elm-graphql";
-    version = "4.3.1";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/@dillonkearns/elm-graphql/-/elm-graphql-4.3.1.tgz";
-      sha512 = "De5PhJpuv2sqcglfhxLp4iB2Zxha6ejbhvajHeziE8ZZRsVXBcoDdh+aScWOQR0GR/t5cF4iGgNf6a5aPO9faA==";
-    };
-    dependencies = [
-      sources."asynckit-0.4.0"
-      sources."balanced-match-1.0.2"
-      sources."brace-expansion-1.1.12"
-      sources."call-bind-apply-helpers-1.0.2"
-      sources."combined-stream-1.0.8"
-      sources."concat-map-0.0.1"
-      sources."cross-fetch-3.2.0"
-      sources."cross-spawn-5.1.0"
-      sources."delayed-stream-1.0.0"
-      sources."dunder-proto-1.0.1"
-      sources."encoding-0.1.13"
-      sources."es-define-property-1.0.1"
-      sources."es-errors-1.3.0"
-      sources."es-object-atoms-1.1.1"
-      sources."es-set-tostringtag-2.1.0"
-      sources."extract-files-9.0.0"
-      sources."form-data-3.0.3"
-      sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.2"
-      sources."get-intrinsic-1.3.0"
-      sources."get-proto-1.0.1"
-      sources."glob-7.2.3"
-      sources."gopd-1.2.0"
-      sources."graphql-16.11.0"
-      sources."graphql-request-3.7.0"
-      sources."has-symbols-1.1.0"
-      sources."has-tostringtag-1.0.2"
-      sources."hasown-2.0.2"
-      sources."iconv-lite-0.6.3"
-      sources."inflight-1.0.6"
-      sources."inherits-2.0.4"
-      sources."isexe-2.0.0"
-      sources."lru-cache-4.1.5"
-      sources."math-intrinsics-1.1.0"
-      sources."mime-db-1.52.0"
-      sources."mime-types-2.1.35"
-      sources."minimatch-3.1.2"
-      sources."node-fetch-2.7.0"
-      sources."once-1.4.0"
-      sources."path-is-absolute-1.0.1"
-      sources."pseudomap-1.0.2"
-      sources."safer-buffer-2.1.2"
-      sources."shebang-command-1.2.0"
-      sources."shebang-regex-1.0.0"
-      sources."tr46-0.0.3"
-      sources."webidl-conversions-3.0.1"
-      sources."whatwg-url-5.0.0"
-      sources."which-1.3.1"
-      sources."wrappy-1.0.2"
-      sources."yallist-2.1.2"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "[![Build Status](https://github.com/dillonkearns/elm-graphql/workflows/CI/badge.svg)](https://github.com/dillonkearns/elm-graphql/actions?query=branch%3Amaster) [![Elm package](https://img.shields.io/elm-package/v/dillonkearns/elm-graphql.svg)](https://pa";
-      homepage = "https://github.com/dillonkearns/elm-graphql#readme";
-      license = "BSD-3-Clause";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
 }
