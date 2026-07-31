From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mobilizon: 5.2.3 -> 5.2.4
Date: Fri, 31 Jul 2026 11:25:08 +0000
Message-ID: <547720.patch.3d24d4e4fd94@nixpkgs.nixlore.dev>
In-Reply-To: <547720@nixpkgs.nixlore.dev>
References: <547720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547720/commits/3d24d4e4fd94456556ca33964ebca7adfb474375
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://framagit.org/kaihuri/mobilizon/-/releases/5.2.4
---
 nixos/modules/services/web-apps/mobilizon.nix |   4 +
 nixos/tests/mobilizon.nix                     |   5 +-
 pkgs/by-name/mo/mobilizon/alias.patch         |  13 --
 pkgs/by-name/mo/mobilizon/common.nix          |  11 +-
 pkgs/by-name/mo/mobilizon/frontend.nix        |   9 +-
 pkgs/by-name/mo/mobilizon/json_polyfill.patch |  25 +++
 pkgs/by-name/mo/mobilizon/mix.nix             | 210 +++++++++++-------
 pkgs/by-name/mo/mobilizon/package.nix         |  33 ++-
 8 files changed, 197 insertions(+), 113 deletions(-)
 delete mode 100644 pkgs/by-name/mo/mobilizon/alias.patch
 create mode 100644 pkgs/by-name/mo/mobilizon/json_polyfill.patch

diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
index 77a19e60a074..8803ec71d35c 100644
--- a/nixos/modules/services/web-apps/mobilizon.nix
+++ b/nixos/modules/services/web-apps/mobilizon.nix
@@ -241,6 +241,10 @@ in
           );
         message = "Setting the IP mobilizon listens on is only possible when the nginx config is not used, as it is hardcoded there.";
       }
+      {
+        assertion = lib.versionOlder config.services.postgresql.finalPackage.version "18";
+        message = "Mobilizon currently doesn't support PostgreSQL versions above 18. See https://framagit.org/kaihuri/mobilizon/-/work_items/2070 for the upstream issue.";
+      }
     ];
 
     services.mobilizon.settings = {
diff --git a/nixos/tests/mobilizon.nix b/nixos/tests/mobilizon.nix
index 5800ac702f16..c5a9779ac798 100644
--- a/nixos/tests/mobilizon.nix
+++ b/nixos/tests/mobilizon.nix
@@ -13,7 +13,7 @@ in
   ];
 
   nodes.server =
-    { ... }:
+    { pkgs, ... }:
     {
       services.mobilizon = {
         enable = true;
@@ -37,6 +37,9 @@ in
       };
 
       networking.hosts."::1" = [ mobilizonDomain ];
+
+      # https://framagit.org/kaihuri/mobilizon/-/work_items/2070
+      services.postgresql.package = pkgs.postgresql_17;
     };
 
   testScript = ''
diff --git a/pkgs/by-name/mo/mobilizon/alias.patch b/pkgs/by-name/mo/mobilizon/alias.patch
deleted file mode 100644
index 02319e461c95..000000000000
--- a/pkgs/by-name/mo/mobilizon/alias.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/lib/federation/activity_pub/types/resources.ex b/lib/federation/activity_pub/types/resources.ex
-index fd1831e68..0fa00129a 100644
---- a/lib/federation/activity_pub/types/resources.ex
-+++ b/lib/federation/activity_pub/types/resources.ex
-@@ -4,7 +4,7 @@ defmodule Mobilizon.Federation.ActivityPub.Types.Resources do
-   alias Mobilizon.Actors.Actor
-   alias Mobilizon.Federation.ActivityPub.Permission
-   alias Mobilizon.Federation.ActivityPub.Types.Entity
--  alias alias Mobilizon.Federation.ActivityStream
-+  alias Mobilizon.Federation.ActivityStream
-   alias Mobilizon.Federation.ActivityStream.Convertible
-   alias Mobilizon.Resources.Resource
-   alias Mobilizon.Service.Activity.Resource, as: ResourceActivity
diff --git a/pkgs/by-name/mo/mobilizon/common.nix b/pkgs/by-name/mo/mobilizon/common.nix
index bcc8494681e0..cb26dbf9fcc7 100644
--- a/pkgs/by-name/mo/mobilizon/common.nix
+++ b/pkgs/by-name/mo/mobilizon/common.nix
@@ -2,13 +2,20 @@
 rec {
 
   pname = "mobilizon";
-  version = "5.2.3";
+  version = "5.2.4";
 
   src = fetchFromGitLab {
     domain = "framagit.org";
     owner = "kaihuri";
     repo = pname;
     tag = version;
-    hash = "sha256-uMMmRP3T9KlF+S0xDk2rY2bqEjjM8zWJVRbegth4pdw=";
+    hash = "sha256-qsyuk3RnJXXG7ZYgtZlGvY3Wtq9aLKCrFiG/9nONUPw=";
   };
+
+  patches = [
+    # Portion of
+    # https://framagit.org/kaihuri/mobilizon/-/commit/df7f9ce8081aedf94856b6c58067b3db6ce0eb39,
+    # but framagit put Anubis in front of everything, so we can't download the patch anymore…
+    ./json_polyfill.patch
+  ];
 }
diff --git a/pkgs/by-name/mo/mobilizon/frontend.nix b/pkgs/by-name/mo/mobilizon/frontend.nix
index 6861254546bd..0ba21f8b8f77 100644
--- a/pkgs/by-name/mo/mobilizon/frontend.nix
+++ b/pkgs/by-name/mo/mobilizon/frontend.nix
@@ -9,9 +9,14 @@ let
   common = callPackage ./common.nix { };
 in
 buildNpmPackage {
-  inherit (common) pname version src;
+  inherit (common)
+    pname
+    version
+    src
+    patches
+    ;
 
-  npmDepsHash = "sha256-nqjqRdIF583cmUd/mg9+PogA8Tpo5mfh0R9IylDpWZg=";
+  npmDepsHash = "sha256-gvAHUgfS21UrZYUL/QUsAMymqh4g/Moo/+vTl6RH/7I=";
 
   nativeBuildInputs = [ imagemagick ];
 
diff --git a/pkgs/by-name/mo/mobilizon/json_polyfill.patch b/pkgs/by-name/mo/mobilizon/json_polyfill.patch
new file mode 100644
index 000000000000..3f046dbab5b6
--- /dev/null
+++ b/pkgs/by-name/mo/mobilizon/json_polyfill.patch
@@ -0,0 +1,25 @@
+diff --git a/mix.exs b/mix.exs
+index 82fd7bf11..31d40fd26 100644
+--- a/mix.exs
++++ b/mix.exs
+@@ -246,8 +246,7 @@ defmodule Mobilizon.Mixfile do
+       {:haversine, "~> 0.1.0"},
+       {:ecto_dev_logger, "~> 0.7"},
+       {:castore, "~> 1.0"},
+-      {:credo_code_climate, "~> 0.1.0", only: [:dev, :test]},
+-      {:json_polyfill, "~> 0.2"}
++      {:credo_code_climate, "~> 0.1.0", only: [:dev, :test]}
+     ] ++ oauth_deps()
+   end
+
+--- a/mix.lock
++++ b/mix.lock
+@@ -82,7 +82,6 @@
+   "ip_reserved": {:hex, :ip_reserved, "0.1.1", "e5112d71f1abf05207f82fd9597d369a5fde1e0b6d1bbe77c02a99bb26ecdc33", [:mix], [{:inet_cidr, "~> 1.0.0", [hex: :inet_cidr, repo: "hexpm", optional: false]}], "hexpm", "55fcd2b6e211caef09ea3f54ef37d43030bec486325d12fe865ab5ed8140a4fe"},
+   "jason": {:hex, :jason, "1.4.5", "2e3a008590b0b8d7388c20293e9dcc9cf3e5d642fd2a114e4cbbb52e595d940a", [:mix], [{:decimal, "~> 1.0 or ~> 2.0 or ~> 3.0", [hex: :decimal, repo: "hexpm", optional: true]}], "hexpm", "b0c823996102bcd0239b3c2444eb00409b72f6a140c1950bc8b457d836b30684"},
+   "jose": {:hex, :jose, "1.11.12", "06e62b467b61d3726cbc19e9b5489f7549c37993de846dfb3ee8259f9ed208b3", [:mix, :rebar3], [], "hexpm", "31e92b653e9210b696765cdd885437457de1add2a9011d92f8cf63e4641bab7b"},
+-  "json_polyfill": {:hex, :json_polyfill, "0.2.2", "789016c5b87a043f12196c840480264e630b1955e2e28f124cd38df7b0a95b25", [:rebar3], [], "hexpm", "33cb73ade53df5967375817e64e8af3c6ba35524b2f8b31eb94c265291e724d9"},
+   "jumper": {:hex, :jumper, "1.0.2", "68cdcd84472a00ac596b4e6459a41b3062d4427cbd4f1e8c8793c5b54f1406a7", [:mix], [], "hexpm", "9b7782409021e01ab3c08270e26f36eb62976a38c1aa64b2eaf6348422f165e1"},
+   "junit_formatter": {:hex, :junit_formatter, "3.4.0", "d0e8db6c34dab6d3c4154c3b46b21540db1109ae709d6cf99ba7e7a2ce4b1ac2", [:mix], [], "hexpm", "bb36e2ae83f1ced6ab931c4ce51dd3dbef1ef61bb4932412e173b0cfa259dacd"},
+   "linkify": {:hex, :linkify, "0.5.3", "5f8143d8f61f5ff08d3aeeff47ef6509492b4948d8f08007fbf66e4d2246a7f2", [:mix], [], "hexpm", "3ef35a1377d47c25506e07c1c005ea9d38d700699d92ee92825f024434258177"},
+
diff --git a/pkgs/by-name/mo/mobilizon/mix.nix b/pkgs/by-name/mo/mobilizon/mix.nix
index f62eed115866..7c6f9cd65777 100644
--- a/pkgs/by-name/mo/mobilizon/mix.nix
+++ b/pkgs/by-name/mo/mobilizon/mix.nix
@@ -17,12 +17,12 @@ let
     {
       absinthe = buildMix rec {
         name = "absinthe";
-        version = "1.9.1";
+        version = "1.11.0";
 
         src = fetchHex {
           pkg = "absinthe";
           version = "${version}";
-          sha256 = "d93e1aa61d68b974f48d5660104cb911ae045ee3a5d69954d251f91f3dbe2077";
+          sha256 = "39b3b4b6e3eb405fa98b449feef0dacff81d89bf01c2866cfa513616c5530ba6";
         };
 
         beamDeps = [
@@ -35,12 +35,12 @@ let
 
       absinthe_phoenix = buildMix rec {
         name = "absinthe_phoenix";
-        version = "2.0.4";
+        version = "2.0.5";
 
         src = fetchHex {
           pkg = "absinthe_phoenix";
           version = "${version}";
-          sha256 = "66617ee63b725256ca16264364148b10b19e2ecb177488cd6353584f2e6c1cf3";
+          sha256 = "086c6d4a1c32f7444713130d204c87b1b006169f5159026b73f02f7d38ccd05c";
         };
 
         beamDeps = [
@@ -55,12 +55,12 @@ let
 
       absinthe_plug = buildMix rec {
         name = "absinthe_plug";
-        version = "1.5.9";
+        version = "1.5.10";
 
         src = fetchHex {
           pkg = "absinthe_plug";
           version = "${version}";
-          sha256 = "dcdc84334b0e9e2cd439bd2653678a822623f212c71088edf0a4a7d03f1fa225";
+          sha256 = "489ac1951c8e4128571141c60a0669a720619bc161f801a8c6be8cfaf7ab0979";
         };
 
         beamDeps = [
@@ -100,12 +100,12 @@ let
 
       bandit = buildMix rec {
         name = "bandit";
-        version = "1.10.3";
+        version = "1.12.0";
 
         src = fetchHex {
           pkg = "bandit";
           version = "${version}";
-          sha256 = "99a52d909c48db65ca598e1962797659e3c0f1d06e825a50c3d75b74a5e2db18";
+          sha256 = "45dac82dc86f45cf4a196dee9cc5a8b791d9c9469d996055f055e6ee36c66e20";
         };
 
         beamDeps = [
@@ -150,12 +150,12 @@ let
 
       castore = buildMix rec {
         name = "castore";
-        version = "1.0.18";
+        version = "1.0.19";
 
         src = fetchHex {
           pkg = "castore";
           version = "${version}";
-          sha256 = "f393e4fe6317829b158fb74d86eb681f737d2fe326aa61ccf6293c4104957e34";
+          sha256 = "3669e6cab13f54c2df26b3e6833745d647f35b6e30d8ddd5975df0d5c842ca98";
         };
 
         beamDeps = [ ];
@@ -176,12 +176,12 @@ let
 
       cldr_utils = buildMix rec {
         name = "cldr_utils";
-        version = "2.29.5";
+        version = "2.29.7";
 
         src = fetchHex {
           pkg = "cldr_utils";
           version = "${version}";
-          sha256 = "962d3a2028b232ee0a5373941dc411028a9442f53444a4d5d2c354f687db1835";
+          sha256 = "4bddcd597fee34e2d2829ae9ef62bcfef8d97ae5f6b75f0c6ee37a3db31aa73a";
         };
 
         beamDeps = [
@@ -245,12 +245,12 @@ let
 
       credo = buildMix rec {
         name = "credo";
-        version = "1.7.17";
+        version = "1.7.19";
 
         src = fetchHex {
           pkg = "credo";
           version = "${version}";
-          sha256 = "1eb5645c835f0b6c9b5410f94b5a185057bcf6d62a9c2b476da971cde8749645";
+          sha256 = "2d8bc95d5a7bb99dd2613621d4f08c6a3575c3fd4b62e6a2b48a100352a557b8";
         };
 
         beamDeps = [
@@ -294,12 +294,12 @@ let
 
       db_connection = buildMix rec {
         name = "db_connection";
-        version = "2.9.0";
+        version = "2.10.1";
 
         src = fetchHex {
           pkg = "db_connection";
           version = "${version}";
-          sha256 = "17d502eacaf61829db98facf6f20808ed33da6ccf495354a41e64fe42f9c509c";
+          sha256 = "18ed94c6e627b4bf452dbd4df61b69a35a1e768525140bc1917b7a685026a6a3";
         };
 
         beamDeps = [ telemetry ];
@@ -307,12 +307,12 @@ let
 
       decimal = buildMix rec {
         name = "decimal";
-        version = "2.3.0";
+        version = "2.4.1";
 
         src = fetchHex {
           pkg = "decimal";
           version = "${version}";
-          sha256 = "a4d66355cb29cb47c3cf30e71329e58361cfcb37c34235ef3bf1d7bf3773aeac";
+          sha256 = "7e618897933a8455f19a727d7c5e50a2c071a544b700e5e724298ecb4340187f";
         };
 
         beamDeps = [ ];
@@ -333,18 +333,15 @@ let
 
       digital_token = buildMix rec {
         name = "digital_token";
-        version = "1.0.0";
+        version = "2.0.0";
 
         src = fetchHex {
           pkg = "digital_token";
           version = "${version}";
-          sha256 = "8ed6f5a8c2fa7b07147b9963db506a1b4c7475d9afca6492136535b064c9e9e6";
+          sha256 = "cbd2fff52770284a8251540a4b4e529e9738c6fe052d7f3c3428eb5c817385cd";
         };
 
-        beamDeps = [
-          cldr_utils
-          jason
-        ];
+        beamDeps = [ ];
       };
 
       doctor = buildMix rec {
@@ -362,12 +359,12 @@ let
 
       earmark_parser = buildMix rec {
         name = "earmark_parser";
-        version = "1.4.44";
+        version = "1.4.45";
 
         src = fetchHex {
           pkg = "earmark_parser";
           version = "${version}";
-          sha256 = "4778ac752b4701a5599215f7030989c989ffdc4f6df457c5f36938cc2d2a2750";
+          sha256 = "d3ec045bf122965db20c0bdb420e19ee1415843135327124918473feb4b328e8";
         };
 
         beamDeps = [ ];
@@ -388,12 +385,12 @@ let
 
       ecto = buildMix rec {
         name = "ecto";
-        version = "3.13.5";
+        version = "3.13.6";
 
         src = fetchHex {
           pkg = "ecto";
           version = "${version}";
-          sha256 = "df9efebf70cf94142739ba357499661ef5dbb559ef902b68ea1f3c1fabce36de";
+          sha256 = "8afa059bc16cd2c94739ec0a11e3e5df69d828125119109bef35f20a21a76af2";
         };
 
         beamDeps = [
@@ -503,12 +500,12 @@ let
 
       elixir_make = buildMix rec {
         name = "elixir_make";
-        version = "0.9.0";
+        version = "0.10.0";
 
         src = fetchHex {
           pkg = "elixir_make";
           version = "${version}";
-          sha256 = "db23d4fd8b757462ad02f8aa73431a426fe6671c80b200d9710caf3d1dd0ffdb";
+          sha256 = "dc1f09fb7fa68866b886abd5f0f3c83553b1a19a52359a899e92af1bb3b31982";
         };
 
         beamDeps = [ ];
@@ -516,12 +513,12 @@ let
 
       erlex = buildMix rec {
         name = "erlex";
-        version = "0.2.8";
+        version = "0.2.9";
 
         src = fetchHex {
           pkg = "erlex";
           version = "${version}";
-          sha256 = "9d66ff9fedf69e49dc3fd12831e12a8a37b76f8651dd21cd45fcf5561a8a7590";
+          sha256 = "8cfffc0ec7159e6d73de2ab28a588064de80f88b2798d5cbe4482cbbc200178b";
         };
 
         beamDeps = [ ];
@@ -555,12 +552,12 @@ let
 
       ex_cldr = buildMix rec {
         name = "ex_cldr";
-        version = "2.47.2";
+        version = "2.47.4";
 
         src = fetchHex {
           pkg = "ex_cldr";
           version = "${version}";
-          sha256 = "4a7cef380a1c2546166b45d6ee5e8e2f707ea695b12ae6dadd250201588b4f16";
+          sha256 = "918aabc032955f3eac70abbdf2c5469433132edfaaaccee55451f074ee1ccdba";
         };
 
         beamDeps = [
@@ -574,12 +571,12 @@ let
 
       ex_cldr_calendars = buildMix rec {
         name = "ex_cldr_calendars";
-        version = "2.4.2";
+        version = "2.4.3";
 
         src = fetchHex {
           pkg = "ex_cldr_calendars";
           version = "${version}";
-          sha256 = "ab69fd04bc1ae18baf9d2e57335d4754c5ac263076ea397eb112621702251fe5";
+          sha256 = "b46ef6bd74f7e2dc3de27366f79372b1e630563bcf09b7803fec162e28d4a85e";
         };
 
         beamDeps = [
@@ -591,12 +588,12 @@ let
 
       ex_cldr_currencies = buildMix rec {
         name = "ex_cldr_currencies";
-        version = "2.17.1";
+        version = "2.17.2";
 
         src = fetchHex {
           pkg = "ex_cldr_currencies";
           version = "${version}";
-          sha256 = "e266a0a61f4c7d83608154d49b59e4d7485b2aaa7ba1d0e17b3c55910595de51";
+          sha256 = "797095c106a2fe6632981531e29cfb1d2f8ee7de626f4d6243f974d6f74a0112";
         };
 
         beamDeps = [
@@ -639,12 +636,12 @@ let
 
       ex_cldr_numbers = buildMix rec {
         name = "ex_cldr_numbers";
-        version = "2.38.1";
+        version = "2.38.3";
 
         src = fetchHex {
           pkg = "ex_cldr_numbers";
           version = "${version}";
-          sha256 = "4f95738f1dc4e821485e52226666f7691c9276bf6eba49cba8d23c8a2db05e84";
+          sha256 = "3a0d87ef2747c66d78ae8967023d415d3d76aa310981047ad601e3287e8fe73c";
         };
 
         beamDeps = [
@@ -658,12 +655,12 @@ let
 
       ex_cldr_plugs = buildMix rec {
         name = "ex_cldr_plugs";
-        version = "1.3.4";
+        version = "1.4.0";
 
         src = fetchHex {
           pkg = "ex_cldr_plugs";
           version = "${version}";
-          sha256 = "30829e097eac403013101dc087e6cabf5e01a1c5e3a6b23ea4562e85521ff52a";
+          sha256 = "0859ccd533bddd00a36008ea970ba2d6440c8f01b1d73b115f445015046277bc";
         };
 
         beamDeps = [
@@ -676,12 +673,12 @@ let
 
       ex_doc = buildMix rec {
         name = "ex_doc";
-        version = "0.40.1";
+        version = "0.40.3";
 
         src = fetchHex {
           pkg = "ex_doc";
           version = "${version}";
-          sha256 = "bcef0e2d360d93ac19f01a85d58f91752d930c0a30e2681145feea6bd3516e00";
+          sha256 = "2756e357742fecd9749b489b85d67c9ce99c465f2e75728d9e6dc8d704b973de";
         };
 
         beamDeps = [
@@ -874,12 +871,12 @@ let
 
       floki = buildMix rec {
         name = "floki";
-        version = "0.38.1";
+        version = "0.38.4";
 
         src = fetchHex {
           pkg = "floki";
           version = "${version}";
-          sha256 = "e744bf0db7ee34b2c8b62767f04071107af0516a81144b9a2f73fe0494200e5b";
+          sha256 = "bdb34645eee8e79845c7edaca2d4099a52804ee4d4a3ecc683a69451f0244973";
         };
 
         beamDeps = [ ];
@@ -944,12 +941,12 @@ let
 
       geolix = buildMix rec {
         name = "geolix";
-        version = "2.0.0";
+        version = "2.1.0";
 
         src = fetchHex {
           pkg = "geolix";
           version = "${version}";
-          sha256 = "8742bf588ed0bb7def2c443204d09d355990846c6efdff96ded66aac24c301df";
+          sha256 = "0b871bc2db8efd0114d1fd7087c83180056a1fff20d90946c89d32200e368651";
         };
 
         beamDeps = [ ];
@@ -1109,15 +1106,15 @@ let
 
       http_signatures = buildMix rec {
         name = "http_signatures";
-        version = "0.1.2";
+        version = "0.1.3";
 
         src = fetchHex {
           pkg = "http_signatures";
           version = "${version}";
-          sha256 = "f08aa9ac121829dae109d608d83c84b940ef2f183ae50f2dd1e9a8bc619d8be7";
+          sha256 = "20313a65516db88006f85b090f6f76cc5b04e9609b45943657e6781eb91174f4";
         };
 
-        beamDeps = [ ];
+        beamDeps = [ plug ];
       };
 
       httpoison = buildMix rec {
@@ -1174,12 +1171,12 @@ let
 
       jason = buildMix rec {
         name = "jason";
-        version = "1.4.4";
+        version = "1.4.5";
 
         src = fetchHex {
           pkg = "jason";
           version = "${version}";
-          sha256 = "c5eb0cab91f094599f94d55bc63409236a8ec69a21a67814529e8d5f6cc90b3b";
+          sha256 = "b0c823996102bcd0239b3c2444eb00409b72f6a140c1950bc8b457d836b30684";
         };
 
         beamDeps = [ decimal ];
@@ -1268,12 +1265,12 @@ let
 
       makeup_erlang = buildMix rec {
         name = "makeup_erlang";
-        version = "1.0.3";
+        version = "1.1.0";
 
         src = fetchHex {
           pkg = "makeup_erlang";
           version = "${version}";
-          sha256 = "953297c02582a33411ac6208f2c6e55f0e870df7f80da724ed613f10e6706afd";
+          sha256 = "1cd6780fb1dd1a03979abaed0fe82712b0625118fd5257d3ebbf73f960c73c3c";
         };
 
         beamDeps = [ makeup ];
@@ -1320,12 +1317,12 @@ let
 
       mimerl = buildRebar3 rec {
         name = "mimerl";
-        version = "1.4.0";
+        version = "1.5.0";
 
         src = fetchHex {
           pkg = "mimerl";
           version = "${version}";
-          sha256 = "13af15f9f68c65884ecca3a3891d50a7b57d82152792f3e19d88650aa126b144";
+          sha256 = "db648ce065bae14ea84ca8b5dd123f42f49417cef693541110bf6f9e9be9ecc4";
         };
 
         beamDeps = [ ];
@@ -1476,12 +1473,12 @@ let
 
       oauth2 = buildMix rec {
         name = "oauth2";
-        version = "2.1.0";
+        version = "2.1.1";
 
         src = fetchHex {
           pkg = "oauth2";
           version = "${version}";
-          sha256 = "8ac07f85b3307dd1acfeb0ec852f64161b22f57d0ce0c15e616a1dfc8ebe2b41";
+          sha256 = "1d5997cb1ff1643dac17076b6c00c91e4381d8389f3c49a8c390984606dad439";
         };
 
         beamDeps = [ tesla ];
@@ -1502,12 +1499,12 @@ let
 
       oban = buildMix rec {
         name = "oban";
-        version = "2.20.3";
+        version = "2.23.0";
 
         src = fetchHex {
           pkg = "oban";
           version = "${version}";
-          sha256 = "075ffbf1279a96bec495bc63d647b08929837d70bcc0427249ffe4d1dddaec33";
+          sha256 = "8e5f0cec5abecce78dd08cb14dc5438db90ec3884987b44773ce76fe60dd3f81";
         };
 
         beamDeps = [
@@ -1518,6 +1515,23 @@ let
         ];
       };
 
+      oidcc = buildMix rec {
+        name = "oidcc";
+        version = "3.7.2";
+
+        src = fetchHex {
+          pkg = "oidcc";
+          version = "${version}";
+          sha256 = "e3f1ed91509fdeb31ec8b9de4ecda0e80cb68b463a9f5b7a9ee1ee40e521e445";
+        };
+
+        beamDeps = [
+          jose
+          telemetry
+          telemetry_registry
+        ];
+      };
+
       paasaa = buildMix rec {
         name = "paasaa";
         version = "1.0.0";
@@ -1546,12 +1560,12 @@ let
 
       phoenix = buildMix rec {
         name = "phoenix";
-        version = "1.8.5";
+        version = "1.8.8";
 
         src = fetchHex {
           pkg = "phoenix";
           version = "${version}";
-          sha256 = "83b2bb125127e02e9f475c8e3e92736325b5b01b0b9b05407bcb4083b7a32485";
+          sha256 = "f0c843037bd2e7012fc1d1ec9574dfa6972b7e3d09e9b77fd23aa283af0aa994";
         };
 
         beamDeps = [
@@ -1632,12 +1646,12 @@ let
 
       phoenix_live_view = buildMix rec {
         name = "phoenix_live_view";
-        version = "1.1.27";
+        version = "1.2.3";
 
         src = fetchHex {
           pkg = "phoenix_live_view";
           version = "${version}";
-          sha256 = "415735d0b2c612c9104108b35654e977626a0cb346711e1e4f1ed16e3c827ede";
+          sha256 = "449affd6aea24daaa2f6b43748fc1e2c6a87610df996cc1f54e7b19a7a18e638";
         };
 
         beamDeps = [
@@ -1714,12 +1728,12 @@ let
 
       plug = buildMix rec {
         name = "plug";
-        version = "1.19.1";
+        version = "1.20.1";
 
         src = fetchHex {
           pkg = "plug";
           version = "${version}";
-          sha256 = "560a0017a8f6d5d30146916862aaf9300b7280063651dd7e532b8be168511e62";
+          sha256 = "892d2a1a7a3f5368c5a3b9067bba1050c031495f48c430ec00b09691dbf211b7";
         };
 
         beamDeps = [
@@ -1757,12 +1771,12 @@ let
 
       postgrex = buildMix rec {
         name = "postgrex";
-        version = "0.22.0";
+        version = "0.22.2";
 
         src = fetchHex {
           pkg = "postgrex";
           version = "${version}";
-          sha256 = "a68c4261e299597909e03e6f8ff5a13876f5caadaddd0d23af0d0a61afcc5d84";
+          sha256 = "8946382ddb06294f56026ac4278b3cc212bac8a2c82ed68b4087819ed1abc53b";
         };
 
         beamDeps = [
@@ -1877,12 +1891,12 @@ let
 
       sleeplocks = buildRebar3 rec {
         name = "sleeplocks";
-        version = "1.1.3";
+        version = "1.1.4";
 
         src = fetchHex {
           pkg = "sleeplocks";
           version = "${version}";
-          sha256 = "d3b3958552e6eb16f463921e70ae7c767519ef8f5be46d7696cc1ed649421321";
+          sha256 = "bc12752ab0693ea4e4a3bcf4e063cef408d71197a3c0fad75497fabd475f5481";
         };
 
         beamDeps = [ ];
@@ -1968,12 +1982,12 @@ let
 
       swoosh = buildMix rec {
         name = "swoosh";
-        version = "1.23.1";
+        version = "1.26.2";
 
         src = fetchHex {
           pkg = "swoosh";
           version = "${version}";
-          sha256 = "3193813b462d6dd519e907c680df04988c47bae372b4159e0c4c9f1c42dffea3";
+          sha256 = "08c6a1636b82721d0f64259053a733526526d077011ff6a7776f80e21dc60757";
         };
 
         beamDeps = [
@@ -1990,25 +2004,38 @@ let
 
       telemetry = buildRebar3 rec {
         name = "telemetry";
-        version = "1.4.1";
+        version = "1.4.2";
 
         src = fetchHex {
           pkg = "telemetry";
           version = "${version}";
-          sha256 = "2172e05a27531d3d31dd9782841065c50dd5c3c7699d95266b2edd54c2dafa1c";
+          sha256 = "928f6495066506077862c0d1646609eed891a4326bee3126ba54b60af61febb1";
         };
 
         beamDeps = [ ];
       };
 
+      telemetry_registry = buildMix rec {
+        name = "telemetry_registry";
+        version = "0.3.2";
+
+        src = fetchHex {
+          pkg = "telemetry_registry";
+          version = "${version}";
+          sha256 = "e7ed191eb1d115a3034af8e1e35e4e63d5348851d556646d46ca3d1b4e16bab9";
+        };
+
+        beamDeps = [ telemetry ];
+      };
+
       tesla = buildMix rec {
         name = "tesla";
-        version = "1.16.0";
+        version = "1.20.0";
 
         src = fetchHex {
           pkg = "tesla";
           version = "${version}";
-          sha256 = "eb3bdfc0c6c8a23b4e3d86558e812e3577acff1cb4acb6cfe2da1985a1035b89";
+          sha256 = "3ecb41cb458772332752c3acdfe983e23abb991f5a43cfd69a64e9ea3f4b0061";
         };
 
         beamDeps = [
@@ -2023,12 +2050,12 @@ let
 
       thousand_island = buildMix rec {
         name = "thousand_island";
-        version = "1.4.3";
+        version = "1.5.0";
 
         src = fetchHex {
           pkg = "thousand_island";
           version = "${version}";
-          sha256 = "6e4ce09b0fd761a58594d02814d40f77daff460c48a7354a15ab353bb998ea0b";
+          sha256 = "708923d40523e43cf99041ab37a0d4b0ec426ac6438fa3716ab23d919eaeb412";
         };
 
         beamDeps = [ telemetry ];
@@ -2053,12 +2080,12 @@ let
 
       tls_certificate_check = buildRebar3 rec {
         name = "tls_certificate_check";
-        version = "1.32.0";
+        version = "1.33.0";
 
         src = fetchHex {
           pkg = "tls_certificate_check";
           version = "${version}";
-          sha256 = "38e38db768244d808e11ed27f812e7d927ea5f999007b07d0473db44d7f7cc51";
+          sha256 = "cab9a7439e2dbfe91b38104f2d8a4b6d61dbc4d3a5ad59ac364713a88c6cfd9b";
         };
 
         beamDeps = [ ssl_verify_fun ];
@@ -2084,12 +2111,12 @@ let
 
       tzdata = buildMix rec {
         name = "tzdata";
-        version = "1.1.3";
+        version = "1.1.4";
 
         src = fetchHex {
           pkg = "tzdata";
           version = "${version}";
-          sha256 = "d4ca85575a064d29d4e94253ee95912edfb165938743dbf002acdf0dcecb0c28";
+          sha256 = "ab48888699de8ff4a255522fd858abe81bac2e64690a375e6cb590112cf4a24e";
         };
 
         beamDeps = [ hackney ];
@@ -2221,6 +2248,23 @@ let
         ];
       };
 
+      ueberauth_oidcc = buildMix rec {
+        name = "ueberauth_oidcc";
+        version = "0.4.2";
+
+        src = fetchHex {
+          pkg = "ueberauth_oidcc";
+          version = "${version}";
+          sha256 = "b9ea3c981464a5052e4f4fbf0a3c716e124da056aca30b9754654c5c6f90f8c2";
+        };
+
+        beamDeps = [
+          oidcc
+          plug
+          ueberauth
+        ];
+      };
+
       ueberauth_twitter = buildMix rec {
         name = "ueberauth_twitter";
         version = "0.4.1";
diff --git a/pkgs/by-name/mo/mobilizon/package.nix b/pkgs/by-name/mo/mobilizon/package.nix
index 3409d5b8b97c..7869ea7fc009 100644
--- a/pkgs/by-name/mo/mobilizon/package.nix
+++ b/pkgs/by-name/mo/mobilizon/package.nix
@@ -1,10 +1,11 @@
 {
   lib,
   callPackage,
-  writeScript,
+  writeShellScriptBin,
   beam,
   mix2nix,
   fetchFromGitHub,
+  applyPatches,
   git,
   cmake,
   nixosTests,
@@ -18,10 +19,12 @@ let
   common = callPackage ./common.nix { };
 in
 beamPackages.mixRelease rec {
-  inherit (common) pname version src;
-
-  # A typo that is a build failure on elixir 1.18
-  patches = [ ./alias.patch ];
+  inherit (common)
+    pname
+    version
+    src
+    patches
+    ;
 
   nativeBuildInputs = [
     git
@@ -51,8 +54,8 @@ beamPackages.mixRelease rec {
             repo = "cldr";
             rev = "v${old.version}";
             hash =
-              assert old.version == "2.47.2";
-              "sha256-XiShurm4i/Qxop1nE4Z/8tMj5953kUqn+4kBrILxO+Y=";
+              assert old.version == "2.47.4";
+              "sha256-LIQK6pZRAW1T3Ej2XAjnuPo82hPJ2KiMPWYmHWgx008=";
           };
           postInstall = ''
             cp $src/priv/cldr/locales/* $out/lib/erlang/lib/ex_cldr-${old.version}/priv/cldr/locales/
@@ -141,12 +144,18 @@ beamPackages.mixRelease rec {
 
   passthru = {
     tests = { inherit (nixosTests) mobilizon; };
-    updateScript = writeScript "update-mobilizon" ''
-      set -euo pipefail
+    updateScript =
+      let
+        patchedSource = applyPatches {
+          inherit src patches;
+        };
+      in
+      writeShellScriptBin "update-mobilizon" ''
+        set -euo pipefail
 
-      ${lib.getExe mix2nix} '${src}/mix.lock' > pkgs/by-name/mo/mobilizon/mix.nix
-      ${lib.getExe nixfmt} pkgs/by-name/mo/mobilizon/mix.nix
-    '';
+        ${lib.getExe mix2nix} '${patchedSource}/mix.lock' > pkgs/by-name/mo/mobilizon/mix.nix
+        ${lib.getExe nixfmt} pkgs/by-name/mo/mobilizon/mix.nix
+      '';
     elixirPackage = beamPackages.elixir;
     inherit mixNixDeps;
   };
