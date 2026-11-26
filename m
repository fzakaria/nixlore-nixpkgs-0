From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mobilizon: 5.2.4 -> 5.3.0
Date: Thu, 26 Nov 2026 15:42:43 +0000
Message-ID: <593695.patch.606cc42b7829@nixpkgs.nixlore.dev>
In-Reply-To: <593695@nixpkgs.nixlore.dev>
References: <593695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593695/commits/606cc42b7829b545fb06703a735d3bf53111f14f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://framagit.org/kaihuri/mobilizon/-/releases/5.3.0
(cherry picked from commit 28cc111346b840770de31cfc3137ff46ecb83fc7)
---
 pkgs/by-name/mo/mobilizon/common.nix          |  11 +-
 pkgs/by-name/mo/mobilizon/frontend.nix        |   3 +-
 pkgs/by-name/mo/mobilizon/json_polyfill.patch |  25 --
 pkgs/by-name/mo/mobilizon/mix.nix             | 420 ++++++++++--------
 pkgs/by-name/mo/mobilizon/package.nix         |  67 +--
 5 files changed, 268 insertions(+), 258 deletions(-)
 delete mode 100644 pkgs/by-name/mo/mobilizon/json_polyfill.patch

diff --git a/pkgs/by-name/mo/mobilizon/common.nix b/pkgs/by-name/mo/mobilizon/common.nix
index cb26dbf9fcc7..3ee54d8b3032 100644
--- a/pkgs/by-name/mo/mobilizon/common.nix
+++ b/pkgs/by-name/mo/mobilizon/common.nix
@@ -2,20 +2,13 @@
 rec {
 
   pname = "mobilizon";
-  version = "5.2.4";
+  version = "5.3.0";
 
   src = fetchFromGitLab {
     domain = "framagit.org";
     owner = "kaihuri";
     repo = pname;
     tag = version;
-    hash = "sha256-qsyuk3RnJXXG7ZYgtZlGvY3Wtq9aLKCrFiG/9nONUPw=";
+    hash = "sha256-7Nea5t2nhSl+Vhm4mVePIFSOlVEP08wFKZ8G3Onm564=";
   };
-
-  patches = [
-    # Portion of
-    # https://framagit.org/kaihuri/mobilizon/-/commit/df7f9ce8081aedf94856b6c58067b3db6ce0eb39,
-    # but framagit put Anubis in front of everything, so we can't download the patch anymore…
-    ./json_polyfill.patch
-  ];
 }
diff --git a/pkgs/by-name/mo/mobilizon/frontend.nix b/pkgs/by-name/mo/mobilizon/frontend.nix
index 4e99b8b680d4..4afa687186c6 100644
--- a/pkgs/by-name/mo/mobilizon/frontend.nix
+++ b/pkgs/by-name/mo/mobilizon/frontend.nix
@@ -13,10 +13,9 @@ buildNpmPackage {
     pname
     version
     src
-    patches
     ;
 
-  npmDepsHash = "sha256-gvAHUgfS21UrZYUL/QUsAMymqh4g/Moo/+vTl6RH/7I=";
+  npmDepsHash = "sha256-2cMsZPSDCBXx/U+ymOImHpoBBQ4rs69dbL3bZBA0dY0=";
 
   nativeBuildInputs = [ imagemagick ];
 
diff --git a/pkgs/by-name/mo/mobilizon/json_polyfill.patch b/pkgs/by-name/mo/mobilizon/json_polyfill.patch
deleted file mode 100644
index 3f046dbab5b6..000000000000
--- a/pkgs/by-name/mo/mobilizon/json_polyfill.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/mix.exs b/mix.exs
-index 82fd7bf11..31d40fd26 100644
---- a/mix.exs
-+++ b/mix.exs
-@@ -246,8 +246,7 @@ defmodule Mobilizon.Mixfile do
-       {:haversine, "~> 0.1.0"},
-       {:ecto_dev_logger, "~> 0.7"},
-       {:castore, "~> 1.0"},
--      {:credo_code_climate, "~> 0.1.0", only: [:dev, :test]},
--      {:json_polyfill, "~> 0.2"}
-+      {:credo_code_climate, "~> 0.1.0", only: [:dev, :test]}
-     ] ++ oauth_deps()
-   end
-
---- a/mix.lock
-+++ b/mix.lock
-@@ -82,7 +82,6 @@
-   "ip_reserved": {:hex, :ip_reserved, "0.1.1", "e5112d71f1abf05207f82fd9597d369a5fde1e0b6d1bbe77c02a99bb26ecdc33", [:mix], [{:inet_cidr, "~> 1.0.0", [hex: :inet_cidr, repo: "hexpm", optional: false]}], "hexpm", "55fcd2b6e211caef09ea3f54ef37d43030bec486325d12fe865ab5ed8140a4fe"},
-   "jason": {:hex, :jason, "1.4.5", "2e3a008590b0b8d7388c20293e9dcc9cf3e5d642fd2a114e4cbbb52e595d940a", [:mix], [{:decimal, "~> 1.0 or ~> 2.0 or ~> 3.0", [hex: :decimal, repo: "hexpm", optional: true]}], "hexpm", "b0c823996102bcd0239b3c2444eb00409b72f6a140c1950bc8b457d836b30684"},
-   "jose": {:hex, :jose, "1.11.12", "06e62b467b61d3726cbc19e9b5489f7549c37993de846dfb3ee8259f9ed208b3", [:mix, :rebar3], [], "hexpm", "31e92b653e9210b696765cdd885437457de1add2a9011d92f8cf63e4641bab7b"},
--  "json_polyfill": {:hex, :json_polyfill, "0.2.2", "789016c5b87a043f12196c840480264e630b1955e2e28f124cd38df7b0a95b25", [:rebar3], [], "hexpm", "33cb73ade53df5967375817e64e8af3c6ba35524b2f8b31eb94c265291e724d9"},
-   "jumper": {:hex, :jumper, "1.0.2", "68cdcd84472a00ac596b4e6459a41b3062d4427cbd4f1e8c8793c5b54f1406a7", [:mix], [], "hexpm", "9b7782409021e01ab3c08270e26f36eb62976a38c1aa64b2eaf6348422f165e1"},
-   "junit_formatter": {:hex, :junit_formatter, "3.4.0", "d0e8db6c34dab6d3c4154c3b46b21540db1109ae709d6cf99ba7e7a2ce4b1ac2", [:mix], [], "hexpm", "bb36e2ae83f1ced6ab931c4ce51dd3dbef1ef61bb4932412e173b0cfa259dacd"},
-   "linkify": {:hex, :linkify, "0.5.3", "5f8143d8f61f5ff08d3aeeff47ef6509492b4948d8f08007fbf66e4d2246a7f2", [:mix], [], "hexpm", "3ef35a1377d47c25506e07c1c005ea9d38d700699d92ee92825f024434258177"},
-
diff --git a/pkgs/by-name/mo/mobilizon/mix.nix b/pkgs/by-name/mo/mobilizon/mix.nix
index 7c6f9cd65777..37a88c44f420 100644
--- a/pkgs/by-name/mo/mobilizon/mix.nix
+++ b/pkgs/by-name/mo/mobilizon/mix.nix
@@ -17,12 +17,12 @@ let
     {
       absinthe = buildMix rec {
         name = "absinthe";
-        version = "1.11.0";
+        version = "1.12.0";
 
         src = fetchHex {
           pkg = "absinthe";
           version = "${version}";
-          sha256 = "39b3b4b6e3eb405fa98b449feef0dacff81d89bf01c2866cfa513616c5530ba6";
+          sha256 = "b0672939fa75c24b6286c784edc01bec1bedfbe58885acdda5d097c7053b03c6";
         };
 
         beamDeps = [
@@ -35,12 +35,12 @@ let
 
       absinthe_phoenix = buildMix rec {
         name = "absinthe_phoenix";
-        version = "2.0.5";
+        version = "2.0.6";
 
         src = fetchHex {
           pkg = "absinthe_phoenix";
           version = "${version}";
-          sha256 = "086c6d4a1c32f7444713130d204c87b1b006169f5159026b73f02f7d38ccd05c";
+          sha256 = "dbf0316a40e397d2f46e1093bfff88ccf9543e81ed7a96bfe01dcae26b220f33";
         };
 
         beamDeps = [
@@ -100,12 +100,12 @@ let
 
       bandit = buildMix rec {
         name = "bandit";
-        version = "1.12.0";
+        version = "1.15.0";
 
         src = fetchHex {
           pkg = "bandit";
           version = "${version}";
-          sha256 = "45dac82dc86f45cf4a196dee9cc5a8b791d9c9469d996055f055e6ee36c66e20";
+          sha256 = "e3b29c4a5107f4bf7dfaa263c50b9b97ddcc132622197c110e2e10a921641c44";
         };
 
         beamDeps = [
@@ -132,16 +132,17 @@ let
 
       cachex = buildMix rec {
         name = "cachex";
-        version = "3.6.0";
+        version = "4.1.1";
 
         src = fetchHex {
           pkg = "cachex";
           version = "${version}";
-          sha256 = "ebf24e373883bc8e0c8d894a63bbe102ae13d918f790121f5cfe6e485cc8e2e2";
+          sha256 = "d6b7449ff98d6bb92dda58bd4fc3189cae9f99e7042054d669596f56dc503cd8";
         };
 
         beamDeps = [
           eternal
+          ex_hash_ring
           jumper
           sleeplocks
           unsafe
@@ -150,12 +151,12 @@ let
 
       castore = buildMix rec {
         name = "castore";
-        version = "1.0.19";
+        version = "1.0.22";
 
         src = fetchHex {
           pkg = "castore";
           version = "${version}";
-          sha256 = "3669e6cab13f54c2df26b3e6833745d647f35b6e30d8ddd5975df0d5c842ca98";
+          sha256 = "c2a4d42723b4affbc1c3e15d8f6df3f7d8f1f627c84de643383634cce58493d5";
         };
 
         beamDeps = [ ];
@@ -163,12 +164,12 @@ let
 
       certifi = buildRebar3 rec {
         name = "certifi";
-        version = "2.15.0";
+        version = "2.19.0";
 
         src = fetchHex {
           pkg = "certifi";
           version = "${version}";
-          sha256 = "b147ed22ce71d72eafdad94f055165c1c182f61a2ff49df28bcc71d1d5b94a60";
+          sha256 = "7bac57b76eae5c4b576d4a61a4fd083d186ba7f7918ee2c2b42cb02095e366a8";
         };
 
         beamDeps = [ ];
@@ -176,12 +177,12 @@ let
 
       cldr_utils = buildMix rec {
         name = "cldr_utils";
-        version = "2.29.7";
+        version = "2.29.8";
 
         src = fetchHex {
           pkg = "cldr_utils";
           version = "${version}";
-          sha256 = "4bddcd597fee34e2d2829ae9ef62bcfef8d97ae5f6b75f0c6ee37a3db31aa73a";
+          sha256 = "b07af39dab4492f9f597e00f55e39bbbac9b821d88f7ae4990272a03588c98cf";
         };
 
         beamDeps = [
@@ -294,12 +295,12 @@ let
 
       db_connection = buildMix rec {
         name = "db_connection";
-        version = "2.10.1";
+        version = "2.10.2";
 
         src = fetchHex {
           pkg = "db_connection";
           version = "${version}";
-          sha256 = "18ed94c6e627b4bf452dbd4df61b69a35a1e768525140bc1917b7a685026a6a3";
+          sha256 = "510b14482330f1af6490a2fa0efd8d4f1435d1529b165647df22ac0f2df0fa93";
         };
 
         beamDeps = [ telemetry ];
@@ -307,12 +308,12 @@ let
 
       decimal = buildMix rec {
         name = "decimal";
-        version = "2.4.1";
+        version = "3.2.0";
 
         src = fetchHex {
           pkg = "decimal";
           version = "${version}";
-          sha256 = "7e618897933a8455f19a727d7c5e50a2c071a544b700e5e724298ecb4340187f";
+          sha256 = "190bca80580ce61aa69bb0eacadd7677710205c770225c2c2c07e32a5c31b234";
         };
 
         beamDeps = [ ];
@@ -320,12 +321,12 @@ let
 
       dialyxir = buildMix rec {
         name = "dialyxir";
-        version = "1.4.7";
+        version = "1.4.9";
 
         src = fetchHex {
           pkg = "dialyxir";
           version = "${version}";
-          sha256 = "b34527202e6eb8cee198efec110996c25c5898f43a4094df157f8d28f27d9efe";
+          sha256 = "1c049c22b47680f4fff78ed0b0fe377073a762e96af153fdfe28bf00131de76d";
         };
 
         beamDeps = [ erlex ];
@@ -333,25 +334,28 @@ let
 
       digital_token = buildMix rec {
         name = "digital_token";
-        version = "2.0.0";
+        version = "1.0.0";
 
         src = fetchHex {
           pkg = "digital_token";
           version = "${version}";
-          sha256 = "cbd2fff52770284a8251540a4b4e529e9738c6fe052d7f3c3428eb5c817385cd";
+          sha256 = "8ed6f5a8c2fa7b07147b9963db506a1b4c7475d9afca6492136535b064c9e9e6";
         };
 
-        beamDeps = [ ];
+        beamDeps = [
+          cldr_utils
+          jason
+        ];
       };
 
       doctor = buildMix rec {
         name = "doctor";
-        version = "0.22.0";
+        version = "0.23.0";
 
         src = fetchHex {
           pkg = "doctor";
           version = "${version}";
-          sha256 = "96e22cf8c0df2e9777dc55ebaa5798329b9028889c4023fed3305688d902cd5b";
+          sha256 = "b8eb63380fa14d9aced609671600359b1fd057da167339c5031b683eb2bac973";
         };
 
         beamDeps = [ decimal ];
@@ -359,12 +363,12 @@ let
 
       earmark_parser = buildMix rec {
         name = "earmark_parser";
-        version = "1.4.45";
+        version = "1.4.46";
 
         src = fetchHex {
           pkg = "earmark_parser";
           version = "${version}";
-          sha256 = "d3ec045bf122965db20c0bdb420e19ee1415843135327124918473feb4b328e8";
+          sha256 = "9c44636e8a1c68c62f526b2dcd85d941dbbcee7ab82cf64ba06ce28bef8e89f5";
         };
 
         beamDeps = [ ];
@@ -385,12 +389,12 @@ let
 
       ecto = buildMix rec {
         name = "ecto";
-        version = "3.13.6";
+        version = "3.14.3";
 
         src = fetchHex {
           pkg = "ecto";
           version = "${version}";
-          sha256 = "8afa059bc16cd2c94739ec0a11e3e5df69d828125119109bef35f20a21a76af2";
+          sha256 = "da2548bd3ced0f56c27d54255389bbbb8f110150ce15cffc95ec0cafa364465c";
         };
 
         beamDeps = [
@@ -453,12 +457,12 @@ let
 
       ecto_shortuuid = buildMix rec {
         name = "ecto_shortuuid";
-        version = "0.4.0";
+        version = "0.4.1";
 
         src = fetchHex {
           pkg = "ecto_shortuuid";
           version = "${version}";
-          sha256 = "1edb0e17f689c564039cb780b6a7409076f179ad236ad96413f00c7613db8bb3";
+          sha256 = "26bfea6a2f5fe20f49e04efe6743a74e94d539718cc5191f75499048e56be7bf";
         };
 
         beamDeps = [
@@ -469,16 +473,17 @@ let
 
       ecto_sql = buildMix rec {
         name = "ecto_sql";
-        version = "3.13.5";
+        version = "3.14.0";
 
         src = fetchHex {
           pkg = "ecto_sql";
           version = "${version}";
-          sha256 = "aa36751f4e6a2b56ae79efb0e088042e010ff4935fc8684e74c23b1f49e25fdc";
+          sha256 = "f4d8d36faf294c9417b5a37ec7ac8217ee2abdef5fcf197ba690f361548d3949";
         };
 
         beamDeps = [
           db_connection
+          decimal
           ecto
           postgrex
           telemetry
@@ -500,12 +505,12 @@ let
 
       elixir_make = buildMix rec {
         name = "elixir_make";
-        version = "0.10.0";
+        version = "0.10.1";
 
         src = fetchHex {
           pkg = "elixir_make";
           version = "${version}";
-          sha256 = "dc1f09fb7fa68866b886abd5f0f3c83553b1a19a52359a899e92af1bb3b31982";
+          sha256 = "ce1eaa234bc87f0279718e793fd6f8ad35b4e8ee8d412329e3879eee8d40adba";
         };
 
         beamDeps = [ ];
@@ -552,12 +557,12 @@ let
 
       ex_cldr = buildMix rec {
         name = "ex_cldr";
-        version = "2.47.4";
+        version = "2.47.5";
 
         src = fetchHex {
           pkg = "ex_cldr";
           version = "${version}";
-          sha256 = "918aabc032955f3eac70abbdf2c5469433132edfaaaccee55451f074ee1ccdba";
+          sha256 = "8637e14a966fa68381e9765afd03d8fc703d6f3bc5c7c3e5fe59354566777595";
         };
 
         beamDeps = [
@@ -571,15 +576,16 @@ let
 
       ex_cldr_calendars = buildMix rec {
         name = "ex_cldr_calendars";
-        version = "2.4.3";
+        version = "2.4.4";
 
         src = fetchHex {
           pkg = "ex_cldr_calendars";
           version = "${version}";
-          sha256 = "b46ef6bd74f7e2dc3de27366f79372b1e630563bcf09b7803fec162e28d4a85e";
+          sha256 = "40a15cec56aa9c7752b4c9248cc321880f22ef2f3401b69c984c4da242b19a68";
         };
 
         beamDeps = [
+          digital_token
           ex_cldr_numbers
           ex_doc
           jason
@@ -604,12 +610,12 @@ let
 
       ex_cldr_dates_times = buildMix rec {
         name = "ex_cldr_dates_times";
-        version = "2.25.6";
+        version = "2.25.8";
 
         src = fetchHex {
           pkg = "ex_cldr_dates_times";
           version = "${version}";
-          sha256 = "926ff5662b849f86088832ee66b61a96aab0fa5a54d5e14240e08ad3030663e2";
+          sha256 = "2025418bf63841d758fd6faae12c79186b50fcdca10fa41b7b2121ce66900685";
         };
 
         beamDeps = [
@@ -636,15 +642,16 @@ let
 
       ex_cldr_numbers = buildMix rec {
         name = "ex_cldr_numbers";
-        version = "2.38.3";
+        version = "2.38.5";
 
         src = fetchHex {
           pkg = "ex_cldr_numbers";
           version = "${version}";
-          sha256 = "3a0d87ef2747c66d78ae8967023d415d3d76aa310981047ad601e3287e8fe73c";
+          sha256 = "4f186b45ee836b35a86fe45d79902bbe471c8e553382be619fce327ec45d3d6e";
         };
 
         beamDeps = [
+          cldr_utils
           decimal
           digital_token
           ex_cldr
@@ -673,12 +680,12 @@ let
 
       ex_doc = buildMix rec {
         name = "ex_doc";
-        version = "0.40.3";
+        version = "0.40.5";
 
         src = fetchHex {
           pkg = "ex_doc";
           version = "${version}";
-          sha256 = "2756e357742fecd9749b489b85d67c9ce99c465f2e75728d9e6dc8d704b973de";
+          sha256 = "38c7a1a951583ffd710ae34be654aceeff32c164666de53498f89d781bdc2689";
         };
 
         beamDeps = [
@@ -716,12 +723,12 @@ let
 
       ex_machina = buildMix rec {
         name = "ex_machina";
-        version = "2.8.0";
+        version = "2.8.2";
 
         src = fetchHex {
           pkg = "ex_machina";
           version = "${version}";
-          sha256 = "79fe1a9c64c0c1c1fab6c4fa5d871682cb90de5885320c187d117004627a7729";
+          sha256 = "42f551b2a3a26d138788160d44e391a6bf31266af48125c2b935f24521ebd644";
         };
 
         beamDeps = [
@@ -869,14 +876,33 @@ let
         beamDeps = [ ];
       };
 
+      finch = buildMix rec {
+        name = "finch";
+        version = "0.25.0";
+
+        src = fetchHex {
+          pkg = "finch";
+          version = "${version}";
+          sha256 = "9fd9a2c47a9033f4d70fad6e7d656948c08bc6652699de20e609a5917c0bb0a5";
+        };
+
+        beamDeps = [
+          mime
+          mint
+          nimble_options
+          nimble_pool
+          telemetry
+        ];
+      };
+
       floki = buildMix rec {
         name = "floki";
-        version = "0.38.4";
+        version = "0.38.5";
 
         src = fetchHex {
           pkg = "floki";
           version = "${version}";
-          sha256 = "bdb34645eee8e79845c7edaca2d4099a52804ee4d4a3ecc683a69451f0244973";
+          sha256 = "c8c5b04455f01b076cd489fee7dc26b49edf9851ef61146e743f4676114bf6b0";
         };
 
         beamDeps = [ ];
@@ -954,12 +980,12 @@ let
 
       geolix_adapter_mmdb2 = buildMix rec {
         name = "geolix_adapter_mmdb2";
-        version = "0.6.0";
+        version = "0.7.0";
 
         src = fetchHex {
           pkg = "geolix_adapter_mmdb2";
           version = "${version}";
-          sha256 = "06ff962feae8a310cffdf86b74bfcda6e2d0dccb439bb1f62df2b657b1c0269b";
+          sha256 = "1207cf34d69e11953dcf12553c808c7ec8960c79bc3432a896f2a6031c2c4f7f";
         };
 
         beamDeps = [
@@ -983,12 +1009,12 @@ let
 
       guardian = buildMix rec {
         name = "guardian";
-        version = "2.4.0";
+        version = "2.5.0";
 
         src = fetchHex {
           pkg = "guardian";
           version = "${version}";
-          sha256 = "5c80103a9c538fbc2505bf08421a82e8f815deba9eaedb6e734c66443154c518";
+          sha256 = "bc75cc9374825194060b0cd3230ce4440df23d8509d1f17472b210d3ee525790";
         };
 
         beamDeps = [
@@ -1031,38 +1057,52 @@ let
         ];
       };
 
+      h2 = buildRebar3 rec {
+        name = "h2";
+        version = "0.18.3";
+
+        src = fetchHex {
+          pkg = "h2";
+          version = "${version}";
+          sha256 = "cc53d7a6cb67dcca975dbaaa0b41c190677e77808a6748d11810cc1d76320e0f";
+        };
+
+        beamDeps = [ ];
+      };
+
       hackney = buildRebar3 rec {
         name = "hackney";
-        version = "1.25.0";
+        version = "4.12.4";
 
         src = fetchHex {
           pkg = "hackney";
           version = "${version}";
-          sha256 = "7209bfd75fd1f42467211ff8f59ea74d6f2a9e81cbcee95a56711ee79fd6b1d4";
+          sha256 = "33cbe8273c94fa8be2f0312184c697857c18981fdba71a049c094dd8a299241a";
         };
 
         beamDeps = [
           certifi
+          h2
           idna
-          metrics
           mimerl
           parse_trans
+          quic
           ssl_verify_fun
-          unicode_util_compat
+          webtransport
         ];
       };
 
       hammer = buildMix rec {
         name = "hammer";
-        version = "6.2.1";
+        version = "7.6.0";
 
         src = fetchHex {
           pkg = "hammer";
           version = "${version}";
-          sha256 = "b9476d0c13883d2dc0cc72e786bac6ac28911fba7cc2e04b70ce6a6d9c4b2bdc";
+          sha256 = "5777d22a2f96e53e489aa5a31aee73fe082da78464be52a688521772f96a934a";
         };
 
-        beamDeps = [ poolboy ];
+        beamDeps = [ ];
       };
 
       haversine = buildMix rec {
@@ -1080,12 +1120,12 @@ let
 
       hpax = buildMix rec {
         name = "hpax";
-        version = "1.0.3";
+        version = "1.1.0";
 
         src = fetchHex {
           pkg = "hpax";
           version = "${version}";
-          sha256 = "8eab6e1cfa8d5918c2ce4ba43588e894af35dbd8e91e6e55c817bca5847df34a";
+          sha256 = "0b8d0f05832f55571d65ac720f79bf8994138ffbb133209dc4685eae0ad456a8";
         };
 
         beamDeps = [ ];
@@ -1119,12 +1159,12 @@ let
 
       httpoison = buildMix rec {
         name = "httpoison";
-        version = "1.8.2";
+        version = "3.0.1";
 
         src = fetchHex {
           pkg = "httpoison";
           version = "${version}";
-          sha256 = "2bb350d26972e30c96e2ca74a1aaf8293d61d0742ff17f01e0279fef11599921";
+          sha256 = "2b937a4a789d822674b88c8667af6262a94b9a62cd2e6c1eaad499947af8154a";
         };
 
         beamDeps = [ hackney ];
@@ -1132,15 +1172,15 @@ let
 
       idna = buildRebar3 rec {
         name = "idna";
-        version = "6.1.1";
+        version = "8.0.0";
 
         src = fetchHex {
           pkg = "idna";
           version = "${version}";
-          sha256 = "92376eb7894412ed19ac475e4a86f7b413c1b9fbb5bd16dccd57934157944cea";
+          sha256 = "e0c5ce7846f14515af66142a55b8097d5f46d10df9235e781f168bef5622bcf9";
         };
 
-        beamDeps = [ unicode_util_compat ];
+        beamDeps = [ ];
       };
 
       inet_cidr = buildMix rec {
@@ -1184,12 +1224,12 @@ let
 
       jose = buildMix rec {
         name = "jose";
-        version = "1.11.12";
+        version = "1.11.13";
 
         src = fetchHex {
           pkg = "jose";
           version = "${version}";
-          sha256 = "31e92b653e9210b696765cdd885437457de1add2a9011d92f8cf63e4641bab7b";
+          sha256 = "15d8bd0f01ab29d1771e8da1f60f9c98725b23a17f7312cdd40e8e2757bd98c7";
         };
 
         beamDeps = [ ];
@@ -1236,12 +1276,12 @@ let
 
       makeup = buildMix rec {
         name = "makeup";
-        version = "1.2.1";
+        version = "1.2.3";
 
         src = fetchHex {
           pkg = "makeup";
           version = "${version}";
-          sha256 = "d36484867b0bae0fea568d10131197a4c2e47056a6fbe84922bf6ba71c8d17ce";
+          sha256 = "15970751b7021c2bcd7ed56a54b3def23affd3969fb7c214dffdf28e97ce6f76";
         };
 
         beamDeps = [ nimble_parsec ];
@@ -1289,19 +1329,6 @@ let
         beamDeps = [ ];
       };
 
-      metrics = buildRebar3 rec {
-        name = "metrics";
-        version = "1.0.1";
-
-        src = fetchHex {
-          pkg = "metrics";
-          version = "${version}";
-          sha256 = "69b09adddc4f74a40716ae54d140f93beb0fb8978d8636eaded0c31b6f099f16";
-        };
-
-        beamDeps = [ ];
-      };
-
       mime = buildMix rec {
         name = "mime";
         version = "2.0.7";
@@ -1341,6 +1368,22 @@ let
         beamDeps = [ ];
       };
 
+      mint = buildMix rec {
+        name = "mint";
+        version = "1.11.0";
+
+        src = fetchHex {
+          pkg = "mint";
+          version = "${version}";
+          sha256 = "c6279ba2d6aa3a383a1d4cfbe7b59f42e6efd400f58d8e2acfeac48a438693ab";
+        };
+
+        beamDeps = [
+          castore
+          hpax
+        ];
+      };
+
       mix_test_watch = buildMix rec {
         name = "mix_test_watch";
         version = "1.4.0";
@@ -1395,12 +1438,12 @@ let
 
       mox = buildMix rec {
         name = "mox";
-        version = "1.2.0";
+        version = "1.3.2";
 
         src = fetchHex {
           pkg = "mox";
           version = "${version}";
-          sha256 = "c7b92b3cc69ee24a7eeeaf944cd7be22013c52fcb580c1f33f50845ec821089a";
+          sha256 = "97918a185e727f3128a826f01827b5b8168e1b815bda19eb4192c3ffdb6a8054";
         };
 
         beamDeps = [ nimble_ownership ];
@@ -1421,12 +1464,12 @@ let
 
       nimble_options = buildMix rec {
         name = "nimble_options";
-        version = "1.1.1";
+        version = "1.2.0";
 
         src = fetchHex {
           pkg = "nimble_options";
           version = "${version}";
-          sha256 = "821b2470ca9442c4b6984882fe9bb0389371b8ddec4d45a9504f00a66f650b44";
+          sha256 = "3a784a75ef9e407619c8c9e98239b1acd29216deb737044a8c1063e2671ce6d9";
         };
 
         beamDeps = [ ];
@@ -1460,12 +1503,12 @@ let
 
       nimble_pool = buildMix rec {
         name = "nimble_pool";
-        version = "1.1.0";
+        version = "1.2.0";
 
         src = fetchHex {
           pkg = "nimble_pool";
           version = "${version}";
-          sha256 = "af2e4e6b34197db81f7aad230c1118eac993acc0dae6bc83bac0126d4ae0813a";
+          sha256 = "bc442e72578c21842589fa8e5886b6175fa5245fdbbad35fc08db277ac2b2c0d";
         };
 
         beamDeps = [ ];
@@ -1499,12 +1542,12 @@ let
 
       oban = buildMix rec {
         name = "oban";
-        version = "2.23.0";
+        version = "2.24.2";
 
         src = fetchHex {
           pkg = "oban";
           version = "${version}";
-          sha256 = "8e5f0cec5abecce78dd08cb14dc5438db90ec3884987b44773ce76fe60dd3f81";
+          sha256 = "605a3b61d554ab416e0cf462b5ea060f7d19ae3dbf1516ec6b5ee30aeb1a5d0b";
         };
 
         beamDeps = [
@@ -1517,12 +1560,12 @@ let
 
       oidcc = buildMix rec {
         name = "oidcc";
-        version = "3.7.2";
+        version = "3.9.2";
 
         src = fetchHex {
           pkg = "oidcc";
           version = "${version}";
-          sha256 = "e3f1ed91509fdeb31ec8b9de4ecda0e80cb68b463a9f5b7a9ee1ee40e521e445";
+          sha256 = "e469213a2518904e805ff4f8325a405ac740a74a381e711968d32636c10d9c9b";
         };
 
         beamDeps = [
@@ -1547,12 +1590,12 @@ let
 
       parse_trans = buildRebar3 rec {
         name = "parse_trans";
-        version = "3.4.1";
+        version = "3.4.2";
 
         src = fetchHex {
           pkg = "parse_trans";
           version = "${version}";
-          sha256 = "620a406ce75dada827b82e453c19cf06776be266f5a67cff34e1ef2cbb60e49a";
+          sha256 = "4c25347de3b7c35732d32e69ab43d1ceee0beae3f3b3ade1b59cbd3dd224d9ca";
         };
 
         beamDeps = [ ];
@@ -1560,12 +1603,12 @@ let
 
       phoenix = buildMix rec {
         name = "phoenix";
-        version = "1.8.8";
+        version = "1.8.17";
 
         src = fetchHex {
           pkg = "phoenix";
           version = "${version}";
-          sha256 = "f0c843037bd2e7012fc1d1ec9574dfa6972b7e3d09e9b77fd23aa283af0aa994";
+          sha256 = "21fd4d6a33c6af4e86b95156a49815a59140c2ba4ef8cf19565dbb7be881633e";
         };
 
         beamDeps = [
@@ -1601,12 +1644,12 @@ let
 
       phoenix_html = buildMix rec {
         name = "phoenix_html";
-        version = "4.3.0";
+        version = "4.4.0";
 
         src = fetchHex {
           pkg = "phoenix_html";
           version = "${version}";
-          sha256 = "3eaa290a78bab0f075f791a46a981bbe769d94bc776869f4f3063a14f30497ad";
+          sha256 = "94832038da7ab8f86d4c0d36f7797a269fd06fe611f25c69f55108c075505228";
         };
 
         beamDeps = [ ];
@@ -1630,12 +1673,12 @@ let
 
       phoenix_live_reload = buildMix rec {
         name = "phoenix_live_reload";
-        version = "1.6.2";
+        version = "1.7.0";
 
         src = fetchHex {
           pkg = "phoenix_live_reload";
           version = "${version}";
-          sha256 = "d1f89c18114c50d394721365ffb428cce24f1c13de0467ffa773e2ff4a30d5b9";
+          sha256 = "dc9f44271aa6fc4ab7797f2aa374ba096ef2c87520586280eb095626b7387a68";
         };
 
         beamDeps = [
@@ -1646,12 +1689,12 @@ let
 
       phoenix_live_view = buildMix rec {
         name = "phoenix_live_view";
-        version = "1.2.3";
+        version = "1.2.15";
 
         src = fetchHex {
           pkg = "phoenix_live_view";
           version = "${version}";
-          sha256 = "449affd6aea24daaa2f6b43748fc1e2c6a87610df996cc1f54e7b19a7a18e638";
+          sha256 = "06de7d327a964c81e93a4d64f67088852bf3512f30c04af563101feaac1deaf1";
         };
 
         beamDeps = [
@@ -1667,12 +1710,12 @@ let
 
       phoenix_pubsub = buildMix rec {
         name = "phoenix_pubsub";
-        version = "2.2.0";
+        version = "2.4.1";
 
         src = fetchHex {
           pkg = "phoenix_pubsub";
           version = "${version}";
-          sha256 = "adc313a5bf7136039f63cfd9668fde73bba0765e0614cba80c06ac9460ff3e96";
+          sha256 = "352fba7a87bf61395b6e97da66944ad9b1bfe5459e5981039f60d68270bd9700";
         };
 
         beamDeps = [ ];
@@ -1689,6 +1732,7 @@ let
         };
 
         beamDeps = [
+          finch
           hackney
           phoenix
           phoenix_html
@@ -1699,12 +1743,12 @@ let
 
       phoenix_template = buildMix rec {
         name = "phoenix_template";
-        version = "1.0.4";
+        version = "1.1.0";
 
         src = fetchHex {
           pkg = "phoenix_template";
           version = "${version}";
-          sha256 = "2c0c81f0e5c6753faf5cca2f229c9709919aba34fab866d3bc05060c9c444206";
+          sha256 = "eba70070de79b2c3501ef205a74a69f98ab352f3785aa15da9ed161f9fe0fd5d";
         };
 
         beamDeps = [ phoenix_html ];
@@ -1728,12 +1772,12 @@ let
 
       plug = buildMix rec {
         name = "plug";
-        version = "1.20.1";
+        version = "1.20.4";
 
         src = fetchHex {
           pkg = "plug";
           version = "${version}";
-          sha256 = "892d2a1a7a3f5368c5a3b9067bba1050c031495f48c430ec00b09691dbf211b7";
+          sha256 = "96ee42c0b8b35bcb14e3e65afb85abe9bb7745a8576e8c602802bbb01e5acf72";
         };
 
         beamDeps = [
@@ -1745,25 +1789,12 @@ let
 
       plug_crypto = buildMix rec {
         name = "plug_crypto";
-        version = "2.1.1";
+        version = "2.2.1";
 
         src = fetchHex {
           pkg = "plug_crypto";
           version = "${version}";
-          sha256 = "6470bce6ffe41c8bd497612ffde1a7e4af67f36a15eea5f921af71cf3e11247c";
-        };
-
-        beamDeps = [ ];
-      };
-
-      poolboy = buildRebar3 rec {
-        name = "poolboy";
-        version = "1.5.2";
-
-        src = fetchHex {
-          pkg = "poolboy";
-          version = "${version}";
-          sha256 = "dad79704ce5440f3d5a3681c8590b9dc25d1a561e8f5a9c995281012860901e3";
+          sha256 = "4417ccbd8f85e627321cd07d2ab9c4b621f1fd883b9905af241f9b4b780b94b6";
         };
 
         beamDeps = [ ];
@@ -1771,12 +1802,12 @@ let
 
       postgrex = buildMix rec {
         name = "postgrex";
-        version = "0.22.2";
+        version = "0.23.0";
 
         src = fetchHex {
           pkg = "postgrex";
           version = "${version}";
-          sha256 = "8946382ddb06294f56026ac4278b3cc212bac8a2c82ed68b4087819ed1abc53b";
+          sha256 = "f001ab3fd56f5ef2b8b3cd4a512005614fcaeccca068ddb29e57d338a7f104ec";
         };
 
         beamDeps = [
@@ -1788,25 +1819,38 @@ let
 
       progress_bar = buildMix rec {
         name = "progress_bar";
-        version = "3.0.0";
+        version = "3.1.0";
 
         src = fetchHex {
           pkg = "progress_bar";
           version = "${version}";
-          sha256 = "6981c2b25ab24aecc91a2dc46623658e1399c21a2ae24db986b90d678530f2b7";
+          sha256 = "72e8c5f1657b610891de01fb20e8ba7b07a327ca5a10358946f0cd54db5eab34";
         };
 
-        beamDeps = [ decimal ];
+        beamDeps = [ ];
+      };
+
+      quic = buildRebar3 rec {
+        name = "quic";
+        version = "3.3.2";
+
+        src = fetchHex {
+          pkg = "quic";
+          version = "${version}";
+          sha256 = "83675bfe6281abb6f0a68d208b8890ebd072e1d1110e80efb0794bfdb53b2fab";
+        };
+
+        beamDeps = [ idna ];
       };
 
       ranch = buildRebar3 rec {
         name = "ranch";
-        version = "2.2.0";
+        version = "2.4.0";
 
         src = fetchHex {
           pkg = "ranch";
           version = "${version}";
-          sha256 = "fa0b99a1780c80218a4197a59ea8d3bdae32fbff7e88527d7d8a4787eff4f8e7";
+          sha256 = "64d98b8c61d39b7b9a2e2cf92ae659b8623a69766f415ae13dc726864ec04ab9";
         };
 
         beamDeps = [ ];
@@ -1814,12 +1858,12 @@ let
 
       remote_ip = buildMix rec {
         name = "remote_ip";
-        version = "1.2.0";
+        version = "1.3.0";
 
         src = fetchHex {
           pkg = "remote_ip";
           version = "${version}";
-          sha256 = "2ff91de19c48149ce19ed230a81d377186e4412552a597d6a5137373e5877cb7";
+          sha256 = "6a94bd5a57acc81e64a3f4ee9b787c35a0a03943c5e81a48c20a232f9453c28e";
         };
 
         beamDeps = [
@@ -1843,15 +1887,16 @@ let
 
       sentry = buildMix rec {
         name = "sentry";
-        version = "11.0.4";
+        version = "13.5.1";
 
         src = fetchHex {
           pkg = "sentry";
           version = "${version}";
-          sha256 = "feaafc284dc204c82aadaddc884227aeaa3480decb274d30e184b9d41a700c66";
+          sha256 = "c8e104a67a72e0353c88a865baa3a163067e13aeb443a45258a43823a5acbf6e";
         };
 
         beamDeps = [
+          finch
           hackney
           jason
           nimble_options
@@ -1865,12 +1910,12 @@ let
 
       shortuuid = buildMix rec {
         name = "shortuuid";
-        version = "4.1.0";
+        version = "4.3.0";
 
         src = fetchHex {
           pkg = "shortuuid";
           version = "${version}";
-          sha256 = "7336719118b3cca1ac73e95810199b0b9b7d00f9d71bd2c2d27fed4c4f74388e";
+          sha256 = "be660d08094567b3189a3e6128b710c2a7cef105745fc38912b066962107c056";
         };
 
         beamDeps = [ ];
@@ -1930,12 +1975,12 @@ let
 
       sobelow = buildMix rec {
         name = "sobelow";
-        version = "0.14.1";
+        version = "0.19.0";
 
         src = fetchHex {
           pkg = "sobelow";
           version = "${version}";
-          sha256 = "8fac9a2bd90fdc4b15d6fca6e1608efb7f7c600fa75800813b794ee9364c87f2";
+          sha256 = "8d99af19f261075b790a356c41ac95a3c9bf6b0daf8f31babdb2114cb72275e5";
         };
 
         beamDeps = [ jason ];
@@ -1943,12 +1988,12 @@ let
 
       ssl_verify_fun = buildRebar3 rec {
         name = "ssl_verify_fun";
-        version = "1.1.7";
+        version = "1.1.9";
 
         src = fetchHex {
           pkg = "ssl_verify_fun";
           version = "${version}";
-          sha256 = "fe4c190e8f37401d30167c8c405eda19469f34577987c76dde613e838bbc67f8";
+          sha256 = "19f24ad715ef6255d530b2f0db8b2d2191ae435b6527234e943f523e84ed0895";
         };
 
         beamDeps = [ ];
@@ -1982,16 +2027,17 @@ let
 
       swoosh = buildMix rec {
         name = "swoosh";
-        version = "1.26.2";
+        version = "1.30.0";
 
         src = fetchHex {
           pkg = "swoosh";
           version = "${version}";
-          sha256 = "08c6a1636b82721d0f64259053a733526526d077011ff6a7776f80e21dc60757";
+          sha256 = "d1b553f5264ae39fb299e0da12e01e33aaba49c2509757065ca3aef06e659b0c";
         };
 
         beamDeps = [
           bandit
+          finch
           gen_smtp
           hackney
           idna
@@ -2004,12 +2050,12 @@ let
 
       telemetry = buildRebar3 rec {
         name = "telemetry";
-        version = "1.4.2";
+        version = "1.4.3";
 
         src = fetchHex {
           pkg = "telemetry";
           version = "${version}";
-          sha256 = "928f6495066506077862c0d1646609eed891a4326bee3126ba54b60af61febb1";
+          sha256 = "17a63581cf2e832a238287f5fe6811e8ca1f333249f1376ad653164a3c4770d4";
         };
 
         beamDeps = [ ];
@@ -2030,19 +2076,21 @@ let
 
       tesla = buildMix rec {
         name = "tesla";
-        version = "1.20.0";
+        version = "1.23.0";
 
         src = fetchHex {
           pkg = "tesla";
           version = "${version}";
-          sha256 = "3ecb41cb458772332752c3acdfe983e23abb991f5a43cfd69a64e9ea3f4b0061";
+          sha256 = "674fac7a2edfc4e7dbb0c42b18f73780447a3c7fe9fd644156df507f47bad13f";
         };
 
         beamDeps = [
           castore
+          finch
           hackney
           jason
           mime
+          mint
           mox
           telemetry
         ];
@@ -2050,12 +2098,12 @@ let
 
       thousand_island = buildMix rec {
         name = "thousand_island";
-        version = "1.5.0";
+        version = "1.6.0";
 
         src = fetchHex {
           pkg = "thousand_island";
           version = "${version}";
-          sha256 = "708923d40523e43cf99041ab37a0d4b0ec426ac6438fa3716ab23d919eaeb412";
+          sha256 = "4d4720470f091fc21a1311777c2ac66916c43621bffc068590c9f9bb3cd057a3";
         };
 
         beamDeps = [ telemetry ];
@@ -2080,12 +2128,12 @@ let
 
       tls_certificate_check = buildRebar3 rec {
         name = "tls_certificate_check";
-        version = "1.33.0";
+        version = "1.36.0";
 
         src = fetchHex {
           pkg = "tls_certificate_check";
           version = "${version}";
-          sha256 = "cab9a7439e2dbfe91b38104f2d8a4b6d61dbc4d3a5ad59ac364713a88c6cfd9b";
+          sha256 = "e58b8626336b9cd483f0fd8346af501de648a07093b077be442f29ef6db28ef1";
         };
 
         beamDeps = [ ssl_verify_fun ];
@@ -2093,30 +2141,30 @@ let
 
       tz_world = buildMix rec {
         name = "tz_world";
-        version = "1.4.2";
+        version = "2.3.0";
 
         src = fetchHex {
           pkg = "tz_world";
           version = "${version}";
-          sha256 = "ee260d860d475a1a0fa7cd5d76b114007dbbc902144b61d1ca24e6bc23432a4c";
+          sha256 = "4803fc62f1d2af63d38e14e78cf7ac6d56abb3f85380a47fe188936f6bf65984";
         };
 
         beamDeps = [
           castore
           certifi
           geo
-          jason
+          telemetry
         ];
       };
 
       tzdata = buildMix rec {
         name = "tzdata";
-        version = "1.1.4";
+        version = "1.2.2";
 
         src = fetchHex {
           pkg = "tzdata";
           version = "${version}";
-          sha256 = "ab48888699de8ff4a255522fd858abe81bac2e64690a375e6cb590112cf4a24e";
+          sha256 = "4a2435eb3614711b220a9f9f9b56204d14518c6a84e94278cc8b697ca62221a7";
         };
 
         beamDeps = [ hackney ];
@@ -2137,12 +2185,12 @@ let
 
       ueberauth_cas = buildMix rec {
         name = "ueberauth_cas";
-        version = "2.3.1";
+        version = "2.4.0";
 
         src = fetchHex {
           pkg = "ueberauth_cas";
           version = "${version}";
-          sha256 = "5068ae2b9e217c2f05aa9a67483a6531e21ba0be9a6f6c8749bb7fd1599be321";
+          sha256 = "49cff55431b4844cb3ea835903e542afaca70daeb609db3637b3289461260138";
         };
 
         beamDeps = [
@@ -2265,36 +2313,6 @@ let
         ];
       };
 
-      ueberauth_twitter = buildMix rec {
-        name = "ueberauth_twitter";
-        version = "0.4.1";
-
-        src = fetchHex {
-          pkg = "ueberauth_twitter";
-          version = "${version}";
-          sha256 = "83ca8ea3e1a3f976f1adbebfb323b9ebf53af453fbbf57d0486801a303b16065";
-        };
-
-        beamDeps = [
-          httpoison
-          oauther
-          ueberauth
-        ];
-      };
-
-      unicode_util_compat = buildRebar3 rec {
-        name = "unicode_util_compat";
-        version = "0.7.1";
-
-        src = fetchHex {
-          pkg = "unicode_util_compat";
-          version = "${version}";
-          sha256 = "b3a917854ce3ae233619744ad1e0102e05673136776fb2fa76234f3e03b23642";
-        };
-
-        beamDeps = [ ];
-      };
-
       unplug = buildMix rec {
         name = "unplug";
         version = "1.1.0";
@@ -2352,12 +2370,12 @@ let
 
       websock_adapter = buildMix rec {
         name = "websock_adapter";
-        version = "0.5.9";
+        version = "0.7.2";
 
         src = fetchHex {
           pkg = "websock_adapter";
           version = "${version}";
-          sha256 = "5534d5c9adad3c18a0f58a9371220d75a803bf0b9a3d87e6fe072faaeed76a08";
+          sha256 = "f9e80710008783864177c81e9d8418d05769ce10a26e9e538f5ed72e283f7358";
         };
 
         beamDeps = [
@@ -2367,14 +2385,30 @@ let
         ];
       };
 
+      webtransport = buildRebar3 rec {
+        name = "webtransport";
+        version = "0.5.13";
+
+        src = fetchHex {
+          pkg = "webtransport";
+          version = "${version}";
+          sha256 = "97c89ab850110df2edc000c37e880fedc629954e12e2a3beed7ef804b55a165b";
+        };
+
+        beamDeps = [
+          h2
+          quic
+        ];
+      };
+
       xml_builder = buildMix rec {
         name = "xml_builder";
-        version = "2.4.0";
+        version = "2.4.1";
 
         src = fetchHex {
           pkg = "xml_builder";
           version = "${version}";
-          sha256 = "833e325bb997f032b5a1b740d2fd6feed3c18ca74627f9f5f30513a9ae1a232d";
+          sha256 = "1b9a1146feb1e6c94e29d8acad0c8e7bf7d6df0ec68eb8c3501e47708da9eb00";
         };
 
         beamDeps = [ ];
diff --git a/pkgs/by-name/mo/mobilizon/package.nix b/pkgs/by-name/mo/mobilizon/package.nix
index 5df63c96cbc9..aa4fc73c277c 100644
--- a/pkgs/by-name/mo/mobilizon/package.nix
+++ b/pkgs/by-name/mo/mobilizon/package.nix
@@ -5,7 +5,6 @@
   beam,
   mix2nix,
   fetchFromGitHub,
-  applyPatches,
   git,
   cmake,
   nixosTests,
@@ -14,7 +13,9 @@
 }:
 
 let
-  beamPackages = beam.packages.erlang_27.overrideScope (final: prev: { elixir = final.elixir_1_18; });
+  beamPackages = beam.packages.erlang_27.overrideScope (
+    final: _prev: { elixir = final.elixir_1_18; }
+  );
 
   common = callPackage ./common.nix { };
 in
@@ -23,7 +24,6 @@ beamPackages.mixRelease rec {
     pname
     version
     src
-    patches
     ;
 
   nativeBuildInputs = [
@@ -52,9 +52,9 @@ beamPackages.mixRelease rec {
             owner = "elixir-cldr";
             repo = "cldr";
             rev = "v${old.version}";
-            hash =
-              assert old.version == "2.47.4";
-              "sha256-LIQK6pZRAW1T3Ej2XAjnuPo82hPJ2KiMPWYmHWgx008=";
+            hash = lib.throwIfNot (
+              old.version == "2.47.5"
+            ) "ex_cldr needs hash for ${old.version}" "sha256-nGVuv8jyGCMZS63ga2iObjl+ldIZmM/xDfpQbB/ZRjE=";
           };
           postInstall = ''
             cp $src/priv/cldr/locales/* $out/lib/erlang/lib/ex_cldr-${old.version}/priv/cldr/locales/
@@ -66,10 +66,10 @@ beamPackages.mixRelease rec {
           name = "web_push_encryption";
           version = "0.3.1";
           src = fetchFromGitHub {
-            owner = "danhper";
+            owner = "mobilizon-tools";
             repo = "elixir-web-push-encryption";
-            rev = "6e143dcde0a2854c4f0d72816b7ecab696432779";
-            hash = "sha256-Da+/28SPZuUQBi8fQj31zmMvhMrYUaQIW4U4E+mRtMg=";
+            rev = "f8cb3571af1b9d4e360a5a15039dac2b42abe19d";
+            hash = "sha256-KO5zQ4d4DyC/1k8FhoLYBsnw7FUTBYQCw7r4Ge65Z0g=";
           };
           beamDeps = with final; [
             httpoison
@@ -82,8 +82,8 @@ beamPackages.mixRelease rec {
           src = fetchFromGitHub {
             owner = "mobilizon-tools";
             repo = name;
-            rev = "b8fc5360b1755f60f2768d40f6aca949ef598a00";
-            hash = "sha256-UAdlYTRt1itkR/dmC2/AM89MlJIABJw9N0XfYR6IcVI=";
+            rev = "b352e47fa28fdefcf6f184ae70f9cb447c8b5eec";
+            hash = "sha256-UWEOmig/ALHhm/rYMQomx2osdNmK+mISprc8NrJwDZk=";
           };
           beamDeps = with final; [
             mix_test_watch
@@ -93,12 +93,12 @@ beamPackages.mixRelease rec {
         };
         rajska = beamPackages.buildMix rec {
           name = "rajska";
-          version = "1.3.3";
+          version = "1.3.5";
           src = fetchFromGitHub {
-            owner = "tcitworld";
+            owner = "mobilizon-tools";
             repo = name;
-            rev = "0c036448e261e8be6a512581c592fadf48982d84";
-            hash = "sha256-4pfply1vTAIT2Xvm3kONmrCK05xKfXFvcb8EKoSCXBE=";
+            rev = "7fcbb1a2dbe682fc72649b3c31bcfbfb256e92f5";
+            hash = "sha256-Fo5fpkJvs3e0m+6TsP9ECSco82eS01Ov+o0A+xkOp8k=";
           };
           beamDeps = with final; [
             ex_doc
@@ -113,10 +113,10 @@ beamPackages.mixRelease rec {
           name = "exkismet";
           version = "0.0.3";
           src = fetchFromGitHub {
-            owner = "tcitworld";
+            owner = "mobilizon-tools";
             repo = name;
-            rev = "8b5485fde00fafbde20f315bec387a77f7358334";
-            hash = "sha256-ttgCWoBKU7VTjZJBhZNtqVF4kN7psBr/qOeR65MbTqw=";
+            rev = "b7e2ed706e834e28b9390a801a08952158e9a3d8";
+            hash = "sha256-hD7h7QYrk2JVQCJuC/ca2fvFBNV0qXhKggHTr2UuxpE=";
           };
           beamDeps = with final; [
             httpoison
@@ -126,6 +126,21 @@ beamPackages.mixRelease rec {
             dialyxir
           ];
         };
+        ueberauth_twitter = beamPackages.buildMix rec {
+          name = "ueberauth_twitter";
+          version = "0.4.1";
+          src = fetchFromGitHub {
+            owner = "mobilizon-tools";
+            repo = name;
+            rev = "8217b7f0f9f602e64e908453dbfafcf3151a020c";
+            hash = "sha256-Ze1D7R5iDzZ+23xG82osOvuPEHmq+euOOkvGthzcIPM=";
+          };
+          beamDeps = with final; [
+            httpoison
+            oauther
+            ueberauth
+          ];
+        };
 
       }
     );
@@ -143,18 +158,12 @@ beamPackages.mixRelease rec {
 
   passthru = {
     tests = { inherit (nixosTests) mobilizon; };
-    updateScript =
-      let
-        patchedSource = applyPatches {
-          inherit src patches;
-        };
-      in
-      writeShellScriptBin "update-mobilizon" ''
-        set -euo pipefail
+    updateScript = writeShellScriptBin "update-mobilizon" ''
+      set -euo pipefail
 
-        ${lib.getExe mix2nix} '${patchedSource}/mix.lock' > pkgs/by-name/mo/mobilizon/mix.nix
-        ${lib.getExe nixfmt} pkgs/by-name/mo/mobilizon/mix.nix
-      '';
+      ${lib.getExe mix2nix} '${src}/mix.lock' > pkgs/by-name/mo/mobilizon/mix.nix
+      ${lib.getExe nixfmt} pkgs/by-name/mo/mobilizon/mix.nix
+    '';
     elixirPackage = beamPackages.elixir;
     inherit mixNixDeps;
   };
