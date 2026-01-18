From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mobilizon: 5.2.0 -> 5.2.2
Date: Sun, 18 Jan 2026 11:13:51 +0000
Message-ID: <481282.patch.b23055caa441@nixpkgs.nixlore.dev>
In-Reply-To: <481282@nixpkgs.nixlore.dev>
References: <481282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481282/commits/b23055caa4416a2a741f28d5f492cd6e4fb2925c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://framagit.org/kaihuri/mobilizon/-/releases/5.2.2
(cherry picked from commit 287300f73209f35a2f9b2bcfbcf02a15123e21e0)
---
 pkgs/servers/mobilizon/alias.patch  |  13 +
 pkgs/servers/mobilizon/common.nix   |   4 +-
 pkgs/servers/mobilizon/default.nix  |  11 +-
 pkgs/servers/mobilizon/frontend.nix |   2 +-
 pkgs/servers/mobilizon/mix.nix      | 453 ++++++++++++++++------------
 pkgs/top-level/all-packages.nix     |   2 +-
 6 files changed, 279 insertions(+), 206 deletions(-)
 create mode 100644 pkgs/servers/mobilizon/alias.patch

diff --git a/pkgs/servers/mobilizon/alias.patch b/pkgs/servers/mobilizon/alias.patch
new file mode 100644
index 000000000000..02319e461c95
--- /dev/null
+++ b/pkgs/servers/mobilizon/alias.patch
@@ -0,0 +1,13 @@
+diff --git a/lib/federation/activity_pub/types/resources.ex b/lib/federation/activity_pub/types/resources.ex
+index fd1831e68..0fa00129a 100644
+--- a/lib/federation/activity_pub/types/resources.ex
++++ b/lib/federation/activity_pub/types/resources.ex
+@@ -4,7 +4,7 @@ defmodule Mobilizon.Federation.ActivityPub.Types.Resources do
+   alias Mobilizon.Actors.Actor
+   alias Mobilizon.Federation.ActivityPub.Permission
+   alias Mobilizon.Federation.ActivityPub.Types.Entity
+-  alias alias Mobilizon.Federation.ActivityStream
++  alias Mobilizon.Federation.ActivityStream
+   alias Mobilizon.Federation.ActivityStream.Convertible
+   alias Mobilizon.Resources.Resource
+   alias Mobilizon.Service.Activity.Resource, as: ResourceActivity
diff --git a/pkgs/servers/mobilizon/common.nix b/pkgs/servers/mobilizon/common.nix
index 54f59210b2a6..eceabe6fc7e4 100644
--- a/pkgs/servers/mobilizon/common.nix
+++ b/pkgs/servers/mobilizon/common.nix
@@ -2,13 +2,13 @@
 rec {
 
   pname = "mobilizon";
-  version = "5.2.0";
+  version = "5.2.2";
 
   src = fetchFromGitLab {
     domain = "framagit.org";
     owner = "kaihuri";
     repo = pname;
     tag = version;
-    hash = "sha256-wsiu0f0M0SMjgskMJuA/wUx6IxT7bTzHrOnxX8eFq9g=";
+    hash = "sha256-SPkkanqEuxcZ7x0rqRk0pcB2c2rg08DcTO+SWP4cEqk=";
   };
 }
diff --git a/pkgs/servers/mobilizon/default.nix b/pkgs/servers/mobilizon/default.nix
index c86bfa453768..c6fe27b0bbfc 100644
--- a/pkgs/servers/mobilizon/default.nix
+++ b/pkgs/servers/mobilizon/default.nix
@@ -19,6 +19,9 @@ in
 mixRelease rec {
   inherit (common) pname version src;
 
+  # A typo that is a build failure on elixir 1.18
+  patches = [ ./alias.patch ];
+
   nativeBuildInputs = [
     git
     cmake
@@ -46,17 +49,13 @@ mixRelease rec {
             repo = "cldr";
             rev = "v${old.version}";
             hash =
-              assert old.version == "2.37.5";
-              "sha256-T5Qvuo+xPwpgBsqHNZYnTCA4loToeBn1LKTMsDcCdYs=";
+              assert old.version == "2.44.1";
+              "sha256-5XLPQYDW9yV0ZkWbyiB2s213GTccFjdqckBmx09n4eE=";
           };
           postInstall = ''
             cp $src/priv/cldr/locales/* $out/lib/erlang/lib/ex_cldr-${old.version}/priv/cldr/locales/
           '';
         });
-        # Upstream issue: https://github.com/bryanjos/geo_postgis/pull/87
-        geo_postgis = prev.geo_postgis.overrideAttrs (old: {
-          propagatedBuildInputs = old.propagatedBuildInputs ++ [ final.ecto ];
-        });
 
         # The remainder are Git dependencies (and their deps) that are not supported by mix2nix currently.
         web_push_encryption = buildMix {
diff --git a/pkgs/servers/mobilizon/frontend.nix b/pkgs/servers/mobilizon/frontend.nix
index 73539c19e9e5..fa13cd878b9f 100644
--- a/pkgs/servers/mobilizon/frontend.nix
+++ b/pkgs/servers/mobilizon/frontend.nix
@@ -11,7 +11,7 @@ in
 buildNpmPackage {
   inherit (common) pname version src;
 
-  npmDepsHash = "sha256-0eemOn96ciiqdNBZC+cFbcaEvZ5nkV9IndsXOzIgelQ=";
+  npmDepsHash = "sha256-zcYx7Iv+fWMSr1BeX4C9DXwugRq8z+lNhNcwoCz1Pug=";
 
   nativeBuildInputs = [ imagemagick ];
 
diff --git a/pkgs/servers/mobilizon/mix.nix b/pkgs/servers/mobilizon/mix.nix
index 2df0969e9094..2c1c2e27e078 100644
--- a/pkgs/servers/mobilizon/mix.nix
+++ b/pkgs/servers/mobilizon/mix.nix
@@ -17,12 +17,12 @@ let
     {
       absinthe = buildMix rec {
         name = "absinthe";
-        version = "1.7.6";
+        version = "1.9.0";
 
         src = fetchHex {
           pkg = "absinthe";
           version = "${version}";
-          sha256 = "e7626951ca5eec627da960615b51009f3a774765406ff02722b1d818f17e5778";
+          sha256 = "db65993420944ad90e932827663d4ab704262b007d4e3900cd69615f14ccc8ce";
         };
 
         beamDeps = [
@@ -35,12 +35,12 @@ let
 
       absinthe_phoenix = buildMix rec {
         name = "absinthe_phoenix";
-        version = "2.0.2";
+        version = "2.0.4";
 
         src = fetchHex {
           pkg = "absinthe_phoenix";
           version = "${version}";
-          sha256 = "d36918925c380dc7d2ed7d039c9a3b4182ec36723f7417a68745ade5aab22f8d";
+          sha256 = "66617ee63b725256ca16264364148b10b19e2ecb177488cd6353584f2e6c1cf3";
         };
 
         beamDeps = [
@@ -55,12 +55,12 @@ let
 
       absinthe_plug = buildMix rec {
         name = "absinthe_plug";
-        version = "1.5.8";
+        version = "1.5.9";
 
         src = fetchHex {
           pkg = "absinthe_plug";
           version = "${version}";
-          sha256 = "bbb04176647b735828861e7b2705465e53e2cf54ccf5a73ddd1ebd855f996e5a";
+          sha256 = "dcdc84334b0e9e2cd439bd2653678a822623f212c71088edf0a4a7d03f1fa225";
         };
 
         beamDeps = [
@@ -71,12 +71,12 @@ let
 
       argon2_elixir = buildMix rec {
         name = "argon2_elixir";
-        version = "4.0.0";
+        version = "4.1.3";
 
         src = fetchHex {
           pkg = "argon2_elixir";
           version = "${version}";
-          sha256 = "f9da27cf060c9ea61b1bd47837a28d7e48a8f6fa13a745e252556c14f9132c7f";
+          sha256 = "7c295b8d8e0eaf6f43641698f962526cdf87c6feb7d14bd21e599271b510608c";
         };
 
         beamDeps = [
@@ -100,12 +100,12 @@ let
 
       bandit = buildMix rec {
         name = "bandit";
-        version = "1.2.3";
+        version = "1.10.1";
 
         src = fetchHex {
           pkg = "bandit";
           version = "${version}";
-          sha256 = "3e29150245a9b5f56944434e5240966e75c917dad248f689ab589b32187a81af";
+          sha256 = "4b4c35f273030e44268ace53bf3d5991dfc385c77374244e2f960876547671aa";
         };
 
         beamDeps = [
@@ -150,12 +150,12 @@ let
 
       castore = buildMix rec {
         name = "castore";
-        version = "1.0.5";
+        version = "1.0.17";
 
         src = fetchHex {
           pkg = "castore";
           version = "${version}";
-          sha256 = "8d7c597c3e4a64c395980882d4bca3cebb8d74197c590dc272cfd3b6a6310578";
+          sha256 = "12d24b9d80b910dd3953e165636d68f147a31db945d2dcb9365e441f8b5351e5";
         };
 
         beamDeps = [ ];
@@ -163,12 +163,12 @@ let
 
       certifi = buildRebar3 rec {
         name = "certifi";
-        version = "2.12.0";
+        version = "2.15.0";
 
         src = fetchHex {
           pkg = "certifi";
           version = "${version}";
-          sha256 = "ee68d85df22e554040cdb4be100f33873ac6051387baf6a8f6ce82272340ff1c";
+          sha256 = "b147ed22ce71d72eafdad94f055165c1c182f61a2ff49df28bcc71d1d5b94a60";
         };
 
         beamDeps = [ ];
@@ -176,12 +176,12 @@ let
 
       cldr_utils = buildMix rec {
         name = "cldr_utils";
-        version = "2.24.2";
+        version = "2.29.1";
 
         src = fetchHex {
           pkg = "cldr_utils";
           version = "${version}";
-          sha256 = "3362b838836a9f0fa309de09a7127e36e67310e797d556db92f71b548832c7cf";
+          sha256 = "3844a0a0ed7f42e6590ddd8bd37eb4b1556b112898f67dea3ba068c29aabd6c2";
         };
 
         beamDeps = [
@@ -193,12 +193,12 @@ let
 
       codepagex = buildMix rec {
         name = "codepagex";
-        version = "0.1.6";
+        version = "0.1.13";
 
         src = fetchHex {
           pkg = "codepagex";
           version = "${version}";
-          sha256 = "1521461097dde281edf084062f525a4edc6a5e49f4fd1f5ec41c9c4955d5bd59";
+          sha256 = "c328170767e3ec04682193e7a07a8074c934a995a903d1836777c0ca5edf0d46";
         };
 
         beamDeps = [ ];
@@ -219,12 +219,12 @@ let
 
       comeonin = buildMix rec {
         name = "comeonin";
-        version = "5.4.0";
+        version = "5.5.1";
 
         src = fetchHex {
           pkg = "comeonin";
           version = "${version}";
-          sha256 = "796393a9e50d01999d56b7b8420ab0481a7538d0caf80919da493b4a6e51faf1";
+          sha256 = "65aac8f19938145377cee73973f192c5645873dcf550a8a6b18187d17c13ccdb";
         };
 
         beamDeps = [ ];
@@ -245,12 +245,12 @@ let
 
       credo = buildMix rec {
         name = "credo";
-        version = "1.7.5";
+        version = "1.7.15";
 
         src = fetchHex {
           pkg = "credo";
           version = "${version}";
-          sha256 = "f799e9b5cd1891577d8c773d245668aa74a2fcd15eb277f51a0131690ebfb3fd";
+          sha256 = "291e8645ea3fea7481829f1e1eb0881b8395db212821338e577a90bf225c5607";
         };
 
         beamDeps = [
@@ -278,12 +278,12 @@ let
 
       dataloader = buildMix rec {
         name = "dataloader";
-        version = "2.0.0";
+        version = "2.0.2";
 
         src = fetchHex {
           pkg = "dataloader";
           version = "${version}";
-          sha256 = "09d61781b76ce216e395cdbc883ff00d00f46a503e215c22722dba82507dfef0";
+          sha256 = "4c6cabc0b55e96e7de74d14bf37f4a5786f0ab69aa06764a1f39dda40079b098";
         };
 
         beamDeps = [
@@ -294,12 +294,12 @@ let
 
       db_connection = buildMix rec {
         name = "db_connection";
-        version = "2.6.0";
+        version = "2.8.1";
 
         src = fetchHex {
           pkg = "db_connection";
           version = "${version}";
-          sha256 = "c2f992d15725e721ec7fbc1189d4ecdb8afef76648c746a8e1cad35e3b8a35f3";
+          sha256 = "a61a3d489b239d76f326e03b98794fb8e45168396c925ef25feb405ed09da8fd";
         };
 
         beamDeps = [ telemetry ];
@@ -307,12 +307,12 @@ let
 
       decimal = buildMix rec {
         name = "decimal";
-        version = "2.1.1";
+        version = "2.3.0";
 
         src = fetchHex {
           pkg = "decimal";
           version = "${version}";
-          sha256 = "53cfe5f497ed0e7771ae1a475575603d77425099ba5faef9394932b35020ffcc";
+          sha256 = "a4d66355cb29cb47c3cf30e71329e58361cfcb37c34235ef3bf1d7bf3773aeac";
         };
 
         beamDeps = [ ];
@@ -320,12 +320,12 @@ let
 
       dialyxir = buildMix rec {
         name = "dialyxir";
-        version = "1.4.3";
+        version = "1.4.7";
 
         src = fetchHex {
           pkg = "dialyxir";
           version = "${version}";
-          sha256 = "bf2cfb75cd5c5006bec30141b131663299c661a864ec7fbbc72dfa557487a986";
+          sha256 = "b34527202e6eb8cee198efec110996c25c5898f43a4094df157f8d28f27d9efe";
         };
 
         beamDeps = [ erlex ];
@@ -333,12 +333,12 @@ let
 
       digital_token = buildMix rec {
         name = "digital_token";
-        version = "0.6.0";
+        version = "1.0.0";
 
         src = fetchHex {
           pkg = "digital_token";
           version = "${version}";
-          sha256 = "2455d626e7c61a128b02a4a8caddb092548c3eb613ac6f6a85e4cbb6caddc4d1";
+          sha256 = "8ed6f5a8c2fa7b07147b9963db506a1b4c7475d9afca6492136535b064c9e9e6";
         };
 
         beamDeps = [
@@ -349,12 +349,12 @@ let
 
       doctor = buildMix rec {
         name = "doctor";
-        version = "0.21.0";
+        version = "0.22.0";
 
         src = fetchHex {
           pkg = "doctor";
           version = "${version}";
-          sha256 = "a227831daa79784eb24cdeedfa403c46a4cb7d0eab0e31232ec654314447e4e0";
+          sha256 = "96e22cf8c0df2e9777dc55ebaa5798329b9028889c4023fed3305688d902cd5b";
         };
 
         beamDeps = [ decimal ];
@@ -362,12 +362,12 @@ let
 
       earmark_parser = buildMix rec {
         name = "earmark_parser";
-        version = "1.4.39";
+        version = "1.4.44";
 
         src = fetchHex {
           pkg = "earmark_parser";
           version = "${version}";
-          sha256 = "06553a88d1f1846da9ef066b87b57c6f605552cfbe40d20bd8d59cc6bde41944";
+          sha256 = "4778ac752b4701a5599215f7030989c989ffdc4f6df457c5f36938cc2d2a2750";
         };
 
         beamDeps = [ ];
@@ -388,12 +388,12 @@ let
 
       ecto = buildMix rec {
         name = "ecto";
-        version = "3.11.1";
+        version = "3.13.5";
 
         src = fetchHex {
           pkg = "ecto";
           version = "${version}";
-          sha256 = "ebd3d3772cd0dfcd8d772659e41ed527c28b2a8bde4b00fe03e0463da0f1983b";
+          sha256 = "df9efebf70cf94142739ba357499661ef5dbb559ef902b68ea1f3c1fabce36de";
         };
 
         beamDeps = [
@@ -421,17 +421,19 @@ let
 
       ecto_dev_logger = buildMix rec {
         name = "ecto_dev_logger";
-        version = "0.10.0";
+        version = "0.15.0";
 
         src = fetchHex {
           pkg = "ecto_dev_logger";
           version = "${version}";
-          sha256 = "a55e58bad5d5c9b8ef2a3c3347dbdf7efa880a5371cf1457e44b41f489a43927";
+          sha256 = "b2c807d7d599a4fcf288139851c09262333b193bdb41f8d65f515853d117e88a";
         };
 
         beamDeps = [
           ecto
+          geo
           jason
+          postgrex
         ];
       };
 
@@ -454,12 +456,12 @@ let
 
       ecto_shortuuid = buildMix rec {
         name = "ecto_shortuuid";
-        version = "0.2.0";
+        version = "0.4.0";
 
         src = fetchHex {
           pkg = "ecto_shortuuid";
           version = "${version}";
-          sha256 = "b92e3b71e86be92f5a7ef6f3de170e7864454e630f7b01dd930414baf38efb65";
+          sha256 = "1edb0e17f689c564039cb780b6a7409076f179ad236ad96413f00c7613db8bb3";
         };
 
         beamDeps = [
@@ -470,12 +472,12 @@ let
 
       ecto_sql = buildMix rec {
         name = "ecto_sql";
-        version = "3.11.1";
+        version = "3.13.4";
 
         src = fetchHex {
           pkg = "ecto_sql";
           version = "${version}";
-          sha256 = "ce14063ab3514424276e7e360108ad6c2308f6d88164a076aac8a387e1fea634";
+          sha256 = "2b38cf0749ca4d1c5a8bcbff79bbe15446861ca12a61f9fba604486cb6b62a14";
         };
 
         beamDeps = [
@@ -501,28 +503,25 @@ let
 
       elixir_make = buildMix rec {
         name = "elixir_make";
-        version = "0.7.8";
+        version = "0.9.0";
 
         src = fetchHex {
           pkg = "elixir_make";
           version = "${version}";
-          sha256 = "7a71945b913d37ea89b06966e1342c85cfe549b15e6d6d081e8081c493062c07";
+          sha256 = "db23d4fd8b757462ad02f8aa73431a426fe6671c80b200d9710caf3d1dd0ffdb";
         };
 
-        beamDeps = [
-          castore
-          certifi
-        ];
+        beamDeps = [ ];
       };
 
       erlex = buildMix rec {
         name = "erlex";
-        version = "0.2.6";
+        version = "0.2.8";
 
         src = fetchHex {
           pkg = "erlex";
           version = "${version}";
-          sha256 = "2ed2e25711feb44d52b17d2780eabf998452f6efda104877a3881c2f8c0c0c75";
+          sha256 = "9d66ff9fedf69e49dc3fd12831e12a8a37b76f8651dd21cd45fcf5561a8a7590";
         };
 
         beamDeps = [ ];
@@ -556,12 +555,12 @@ let
 
       ex_cldr = buildMix rec {
         name = "ex_cldr";
-        version = "2.37.5";
+        version = "2.44.1";
 
         src = fetchHex {
           pkg = "ex_cldr";
           version = "${version}";
-          sha256 = "74ad5ddff791112ce4156382e171a5f5d3766af9d5c4675e0571f081fe136479";
+          sha256 = "3880cd6137ea21c74250cd870d3330c4a9fdec07fabd5e37d1b239547929e29b";
         };
 
         beamDeps = [
@@ -575,12 +574,12 @@ let
 
       ex_cldr_calendars = buildMix rec {
         name = "ex_cldr_calendars";
-        version = "1.23.0";
+        version = "2.4.1";
 
         src = fetchHex {
           pkg = "ex_cldr_calendars";
           version = "${version}";
-          sha256 = "06d2407e699032d5cdc515593b7ce7869f10ce28e98a4ed68d9b21e5001036d4";
+          sha256 = "e29b2b186ce2832cc0da1574944cf206dd221da13b3da98c80da62d6ab71b343";
         };
 
         beamDeps = [
@@ -592,12 +591,12 @@ let
 
       ex_cldr_currencies = buildMix rec {
         name = "ex_cldr_currencies";
-        version = "2.15.1";
+        version = "2.16.5";
 
         src = fetchHex {
           pkg = "ex_cldr_currencies";
           version = "${version}";
-          sha256 = "31df8bd37688340f8819bdd770eb17d659652078d34db632b85d4a32864d6a25";
+          sha256 = "4397179028f0a7389de278afd0239771f39ba8d1984ce072bc9b715fa28f30d3";
         };
 
         beamDeps = [
@@ -608,17 +607,16 @@ let
 
       ex_cldr_dates_times = buildMix rec {
         name = "ex_cldr_dates_times";
-        version = "2.16.0";
+        version = "2.25.2";
 
         src = fetchHex {
           pkg = "ex_cldr_dates_times";
           version = "${version}";
-          sha256 = "0f2f250d479cadda4e0ef3a5e3d936ae7ba1a3f1199db6791e284e86203495b1";
+          sha256 = "3766037b28d0ba576a33ba432f2d5c4c437ed79ab18c343df543e34a23858d0a";
         };
 
         beamDeps = [
           ex_cldr_calendars
-          ex_cldr_numbers
           jason
         ];
       };
@@ -641,12 +639,12 @@ let
 
       ex_cldr_numbers = buildMix rec {
         name = "ex_cldr_numbers";
-        version = "2.32.4";
+        version = "2.37.0";
 
         src = fetchHex {
           pkg = "ex_cldr_numbers";
           version = "${version}";
-          sha256 = "6fd5a82f0785418fa8b698c0be2b1845dff92b77f1b3172c763d37868fb503d2";
+          sha256 = "adc011aad34ab545e1d53ae248891479efcd25ba51f662822ec7c5083d0122f8";
         };
 
         beamDeps = [
@@ -660,12 +658,12 @@ let
 
       ex_cldr_plugs = buildMix rec {
         name = "ex_cldr_plugs";
-        version = "1.3.1";
+        version = "1.3.4";
 
         src = fetchHex {
           pkg = "ex_cldr_plugs";
           version = "${version}";
-          sha256 = "4f7b4a5fe061734cef7b62ff29118ed6ac72698cdd7bcfc97495db73611fe0fe";
+          sha256 = "30829e097eac403013101dc087e6cabf5e01a1c5e3a6b23ea4562e85521ff52a";
         };
 
         beamDeps = [
@@ -678,12 +676,12 @@ let
 
       ex_doc = buildMix rec {
         name = "ex_doc";
-        version = "0.31.1";
+        version = "0.39.3";
 
         src = fetchHex {
           pkg = "ex_doc";
           version = "${version}";
-          sha256 = "3178c3a407c557d8343479e1ff117a96fd31bafe52a039079593fb0524ef61b0";
+          sha256 = "0590955cf7ad3b625780ee1c1ea627c28a78948c6c0a9b0322bd976a079996e1";
         };
 
         beamDeps = [
@@ -693,6 +691,19 @@ let
         ];
       };
 
+      ex_hash_ring = buildMix rec {
+        name = "ex_hash_ring";
+        version = "6.0.4";
+
+        src = fetchHex {
+          pkg = "ex_hash_ring";
+          version = "${version}";
+          sha256 = "89adabf31f7d3dfaa36802ce598ce918e9b5b33bae8909ac1a4d052e1e567d18";
+        };
+
+        beamDeps = [ ];
+      };
+
       ex_ical = buildMix rec {
         name = "ex_ical";
         version = "0.2.0";
@@ -708,12 +719,12 @@ let
 
       ex_machina = buildMix rec {
         name = "ex_machina";
-        version = "2.7.0";
+        version = "2.8.0";
 
         src = fetchHex {
           pkg = "ex_machina";
           version = "${version}";
-          sha256 = "419aa7a39bde11894c87a615c4ecaa52d8f107bbdd81d810465186f783245bf8";
+          sha256 = "79fe1a9c64c0c1c1fab6c4fa5d871682cb90de5885320c187d117004627a7729";
         };
 
         beamDeps = [
@@ -737,12 +748,12 @@ let
 
       ex_unit_notifier = buildMix rec {
         name = "ex_unit_notifier";
-        version = "1.3.0";
+        version = "1.3.1";
 
         src = fetchHex {
           pkg = "ex_unit_notifier";
           version = "${version}";
-          sha256 = "55fffd6062e8d962fc44e8b06fa30a87dc7251ee2a69f520781a3bb29858c365";
+          sha256 = "87eb1cea911ed1753e1cc046cbf1c7f86af9058e30672a355f0699b41e5e119d";
         };
 
         beamDeps = [ ];
@@ -750,12 +761,12 @@ let
 
       excoveralls = buildMix rec {
         name = "excoveralls";
-        version = "0.18.0";
+        version = "0.18.5";
 
         src = fetchHex {
           pkg = "excoveralls";
           version = "${version}";
-          sha256 = "1109bb911f3cb583401760be49c02cbbd16aed66ea9509fc5479335d284da60b";
+          sha256 = "523fe8a15603f86d64852aab2abe8ddbd78e68579c8525ae765facc5eae01562";
         };
 
         beamDeps = [
@@ -779,12 +790,12 @@ let
 
       expo = buildMix rec {
         name = "expo";
-        version = "0.5.2";
+        version = "1.1.1";
 
         src = fetchHex {
           pkg = "expo";
           version = "${version}";
-          sha256 = "8c9bfa06ca017c9cb4020fabe980bc7fdb1aaec059fd004c2ab3bff03b1c599c";
+          sha256 = "5fb308b9cb359ae200b7e23d37c76978673aa1b06e2b3075d814ce12c5811640";
         };
 
         beamDeps = [ ];
@@ -805,12 +816,12 @@ let
 
       fast_html = buildMix rec {
         name = "fast_html";
-        version = "2.3.0";
+        version = "2.5.0";
 
         src = fetchHex {
           pkg = "fast_html";
           version = "${version}";
-          sha256 = "f18e3c7668f82d3ae0b15f48d48feeb257e28aa5ab1b0dbf781c7312e5da029d";
+          sha256 = "69eb46ed98a5d9cca1ccd4a5ac94ce5dd626fc29513fbaa0a16cd8b2da67ae3e";
         };
 
         beamDeps = [
@@ -850,12 +861,12 @@ let
 
       file_system = buildMix rec {
         name = "file_system";
-        version = "0.2.10";
+        version = "1.1.1";
 
         src = fetchHex {
           pkg = "file_system";
           version = "${version}";
-          sha256 = "41195edbfb562a593726eda3b3e8b103a309b733ad25f3d642ba49696bf715dc";
+          sha256 = "7a15ff97dfe526aeefb090a7a9d3d03aa907e100e262a0f8f7746b78f8f87a5d";
         };
 
         beamDeps = [ ];
@@ -863,12 +874,12 @@ let
 
       floki = buildMix rec {
         name = "floki";
-        version = "0.35.4";
+        version = "0.38.0";
 
         src = fetchHex {
           pkg = "floki";
           version = "${version}";
-          sha256 = "27fa185d3469bd8fc5947ef0f8d5c4e47f0af02eb6b070b63c868f69e3af0204";
+          sha256 = "a5943ee91e93fb2d635b612caf5508e36d37548e84928463ef9dd986f0d1abd9";
         };
 
         beamDeps = [ ];
@@ -876,12 +887,12 @@ let
 
       gen_smtp = buildRebar3 rec {
         name = "gen_smtp";
-        version = "1.2.0";
+        version = "1.3.0";
 
         src = fetchHex {
           pkg = "gen_smtp";
           version = "${version}";
-          sha256 = "5ee0375680bca8f20c4d85f58c2894441443a743355430ff33a783fe03296779";
+          sha256 = "0b73fbf069864ecbce02fe653b16d3f35fd889d0fdd4e14527675565c39d84e6";
         };
 
         beamDeps = [ ranch ];
@@ -889,12 +900,12 @@ let
 
       geo = buildMix rec {
         name = "geo";
-        version = "3.6.0";
+        version = "4.1.0";
 
         src = fetchHex {
           pkg = "geo";
           version = "${version}";
-          sha256 = "1dbdebf617183b54bc3c8ad7a36531a9a76ada8ca93f75f573b0ae94006168da";
+          sha256 = "19edb2b3398ca9f701b573b1fb11bc90951ebd64f18b06bd1bf35abe509a2934";
         };
 
         beamDeps = [ jason ];
@@ -902,12 +913,12 @@ let
 
       geo_postgis = buildMix rec {
         name = "geo_postgis";
-        version = "3.5.0";
+        version = "3.7.1";
 
         src = fetchHex {
           pkg = "geo_postgis";
           version = "${version}";
-          sha256 = "0bebc5b00f8b11835066bd6213fbeeec03704b4a1c206920b81c1ec2201d185f";
+          sha256 = "c20d823c600d35b7fe9ddd5be03052bb7136c57d6f1775dbd46871545e405280";
         };
 
         beamDeps = [
@@ -920,12 +931,12 @@ let
 
       geohax = buildMix rec {
         name = "geohax";
-        version = "1.0.0";
+        version = "1.0.2";
 
         src = fetchHex {
           pkg = "geohax";
           version = "${version}";
-          sha256 = "893ef2f905213acb67c615d2c955d926b1be3676bfc2bd5ed7271b641dfa2224";
+          sha256 = "4c782de1e1ee781e2fa07ba6ebfbfb66b91c215b901073defe6196184b8b60a4";
         };
 
         beamDeps = [ ];
@@ -962,12 +973,12 @@ let
 
       gettext = buildMix rec {
         name = "gettext";
-        version = "0.24.0";
+        version = "0.26.2";
 
         src = fetchHex {
           pkg = "gettext";
           version = "${version}";
-          sha256 = "bdf75cdfcbe9e4622dd18e034b227d77dd17f0f133853a1c73b97b3d6c770e8b";
+          sha256 = "aa978504bcf76511efdc22d580ba08e2279caab1066b76bb9aa81c4a1e0a32a5";
         };
 
         beamDeps = [ expo ];
@@ -975,12 +986,12 @@ let
 
       guardian = buildMix rec {
         name = "guardian";
-        version = "2.3.2";
+        version = "2.4.0";
 
         src = fetchHex {
           pkg = "guardian";
           version = "${version}";
-          sha256 = "b189ff38cd46a22a8a824866a6867ca8722942347f13c33f7d23126af8821b52";
+          sha256 = "5c80103a9c538fbc2505bf08421a82e8f815deba9eaedb6e734c66443154c518";
         };
 
         beamDeps = [
@@ -1025,12 +1036,12 @@ let
 
       hackney = buildRebar3 rec {
         name = "hackney";
-        version = "1.20.1";
+        version = "1.25.0";
 
         src = fetchHex {
           pkg = "hackney";
           version = "${version}";
-          sha256 = "fe9094e5f1a2a2c0a7d10918fee36bfec0ec2a979994cff8cfe8058cd9af38e3";
+          sha256 = "7209bfd75fd1f42467211ff8f59ea74d6f2a9e81cbcee95a56711ee79fd6b1d4";
         };
 
         beamDeps = [
@@ -1072,12 +1083,12 @@ let
 
       hpax = buildMix rec {
         name = "hpax";
-        version = "0.1.2";
+        version = "1.0.3";
 
         src = fetchHex {
           pkg = "hpax";
           version = "${version}";
-          sha256 = "2c87843d5a23f5f16748ebe77969880e29809580efdaccd615cd3bed628a8c13";
+          sha256 = "8eab6e1cfa8d5918c2ce4ba43588e894af35dbd8e91e6e55c817bca5847df34a";
         };
 
         beamDeps = [ ];
@@ -1137,12 +1148,12 @@ let
 
       inet_cidr = buildMix rec {
         name = "inet_cidr";
-        version = "1.0.8";
+        version = "1.0.9";
 
         src = fetchHex {
           pkg = "inet_cidr";
           version = "${version}";
-          sha256 = "d5b26da66603bb56c933c65214c72152f0de9a6ea53618b56d63302a68f6a90e";
+          sha256 = "172da15ff7cf635b1feaf14f5818be28c811b37cc5fb7c5f7c01058c1c1066cc";
         };
 
         beamDeps = [ ];
@@ -1163,12 +1174,12 @@ let
 
       jason = buildMix rec {
         name = "jason";
-        version = "1.4.1";
+        version = "1.4.4";
 
         src = fetchHex {
           pkg = "jason";
           version = "${version}";
-          sha256 = "fbb01ecdfd565b56261302f7e1fcc27c4fb8f32d56eab74db621fc154604a7a1";
+          sha256 = "c5eb0cab91f094599f94d55bc63409236a8ec69a21a67814529e8d5f6cc90b3b";
         };
 
         beamDeps = [ decimal ];
@@ -1176,12 +1187,12 @@ let
 
       jose = buildMix rec {
         name = "jose";
-        version = "1.11.6";
+        version = "1.11.12";
 
         src = fetchHex {
           pkg = "jose";
           version = "${version}";
-          sha256 = "6275cb75504f9c1e60eeacb771adfeee4905a9e182103aa59b53fed651ff9738";
+          sha256 = "31e92b653e9210b696765cdd885437457de1add2a9011d92f8cf63e4641bab7b";
         };
 
         beamDeps = [ ];
@@ -1202,12 +1213,12 @@ let
 
       junit_formatter = buildMix rec {
         name = "junit_formatter";
-        version = "3.3.1";
+        version = "3.4.0";
 
         src = fetchHex {
           pkg = "junit_formatter";
           version = "${version}";
-          sha256 = "761fc5be4b4c15d8ba91a6dafde0b2c2ae6db9da7b8832a55b5a1deb524da72b";
+          sha256 = "bb36e2ae83f1ced6ab931c4ce51dd3dbef1ef61bb4932412e173b0cfa259dacd";
         };
 
         beamDeps = [ ];
@@ -1228,12 +1239,12 @@ let
 
       makeup = buildMix rec {
         name = "makeup";
-        version = "1.1.1";
+        version = "1.2.1";
 
         src = fetchHex {
           pkg = "makeup";
           version = "${version}";
-          sha256 = "5dc62fbdd0de44de194898b6710692490be74baa02d9d108bc29f007783b0b48";
+          sha256 = "d36484867b0bae0fea568d10131197a4c2e47056a6fbe84922bf6ba71c8d17ce";
         };
 
         beamDeps = [ nimble_parsec ];
@@ -1241,12 +1252,12 @@ let
 
       makeup_elixir = buildMix rec {
         name = "makeup_elixir";
-        version = "0.16.1";
+        version = "1.0.1";
 
         src = fetchHex {
           pkg = "makeup_elixir";
           version = "${version}";
-          sha256 = "e127a341ad1b209bd80f7bd1620a15693a9908ed780c3b763bccf7d200c767c6";
+          sha256 = "7284900d412a3e5cfd97fdaed4f5ed389b8f2b4cb49efc0eb3bd10e2febf9507";
         };
 
         beamDeps = [
@@ -1257,12 +1268,12 @@ let
 
       makeup_erlang = buildMix rec {
         name = "makeup_erlang";
-        version = "0.1.5";
+        version = "1.0.3";
 
         src = fetchHex {
           pkg = "makeup_erlang";
           version = "${version}";
-          sha256 = "94d2e986428585a21516d7d7149781480013c56e30c6a233534bedf38867a59a";
+          sha256 = "953297c02582a33411ac6208f2c6e55f0e870df7f80da724ed613f10e6706afd";
         };
 
         beamDeps = [ makeup ];
@@ -1296,12 +1307,12 @@ let
 
       mime = buildMix rec {
         name = "mime";
-        version = "2.0.5";
+        version = "2.0.7";
 
         src = fetchHex {
           pkg = "mime";
           version = "${version}";
-          sha256 = "da0d64a365c45bc9935cc5c8a7fc5e49a0e0f9932a761c55d6c52b142780a05c";
+          sha256 = "6171188e399ee16023ffc5b76ce445eb6d9672e2e241d2df6050f3c771e80ccd";
         };
 
         beamDeps = [ ];
@@ -1309,12 +1320,12 @@ let
 
       mimerl = buildRebar3 rec {
         name = "mimerl";
-        version = "1.2.0";
+        version = "1.4.0";
 
         src = fetchHex {
           pkg = "mimerl";
           version = "${version}";
-          sha256 = "f278585650aa581986264638ebf698f8bb19df297f66ad91b18910dfc6e19323";
+          sha256 = "13af15f9f68c65884ecca3a3891d50a7b57d82152792f3e19d88650aa126b144";
         };
 
         beamDeps = [ ];
@@ -1335,12 +1346,12 @@ let
 
       mix_test_watch = buildMix rec {
         name = "mix_test_watch";
-        version = "1.1.2";
+        version = "1.4.0";
 
         src = fetchHex {
           pkg = "mix_test_watch";
           version = "${version}";
-          sha256 = "8ce79fc69a304eec81ab6c1a05de2eb026a8959f65fb47f933ce8eb56018ba35";
+          sha256 = "2b4693e17c8ead2ef56d4f48a0329891e8c2d0d73752c0f09272a2b17dc38d1b";
         };
 
         beamDeps = [ file_system ];
@@ -1361,12 +1372,12 @@ let
 
       mock = buildMix rec {
         name = "mock";
-        version = "0.3.8";
+        version = "0.3.9";
 
         src = fetchHex {
           pkg = "mock";
           version = "${version}";
-          sha256 = "7fa82364c97617d79bb7d15571193fc0c4fe5afd0c932cef09426b3ee6fe2022";
+          sha256 = "9e1b244c4ca2551bb17bb8415eed89e40ee1308e0fbaed0a4fdfe3ec8a4adbd3";
         };
 
         beamDeps = [ meck ];
@@ -1387,25 +1398,51 @@ let
 
       mox = buildMix rec {
         name = "mox";
-        version = "1.1.0";
+        version = "1.2.0";
 
         src = fetchHex {
           pkg = "mox";
           version = "${version}";
-          sha256 = "d44474c50be02d5b72131070281a5d3895c0e7a95c780e90bc0cfe712f633a13";
+          sha256 = "c7b92b3cc69ee24a7eeeaf944cd7be22013c52fcb580c1f33f50845ec821089a";
         };
 
-        beamDeps = [ ];
+        beamDeps = [ nimble_ownership ];
       };
 
       nimble_csv = buildMix rec {
         name = "nimble_csv";
-        version = "1.2.0";
+        version = "1.3.0";
 
         src = fetchHex {
           pkg = "nimble_csv";
           version = "${version}";
-          sha256 = "d0628117fcc2148178b034044c55359b26966c6eaa8e2ce15777be3bbc91b12a";
+          sha256 = "41ccdc18f7c8f8bb06e84164fc51635321e80d5a3b450761c4997d620925d619";
+        };
+
+        beamDeps = [ ];
+      };
+
+      nimble_options = buildMix rec {
+        name = "nimble_options";
+        version = "1.1.1";
+
+        src = fetchHex {
+          pkg = "nimble_options";
+          version = "${version}";
+          sha256 = "821b2470ca9442c4b6984882fe9bb0389371b8ddec4d45a9504f00a66f650b44";
+        };
+
+        beamDeps = [ ];
+      };
+
+      nimble_ownership = buildMix rec {
+        name = "nimble_ownership";
+        version = "1.0.2";
+
+        src = fetchHex {
+          pkg = "nimble_ownership";
+          version = "${version}";
+          sha256 = "098af64e1f6f8609c6672127cfe9e9590a5d3fcdd82bc17a377b8692fd81a879";
         };
 
         beamDeps = [ ];
@@ -1413,12 +1450,12 @@ let
 
       nimble_parsec = buildMix rec {
         name = "nimble_parsec";
-        version = "1.4.0";
+        version = "1.4.2";
 
         src = fetchHex {
           pkg = "nimble_parsec";
           version = "${version}";
-          sha256 = "9c565862810fb383e9838c1dd2d7d2c437b3d13b267414ba6af33e50d2d1cf28";
+          sha256 = "4b21398942dda052b403bbe1da991ccd03a053668d147d53fb8c4e0efe09c973";
         };
 
         beamDeps = [ ];
@@ -1426,12 +1463,12 @@ let
 
       nimble_pool = buildMix rec {
         name = "nimble_pool";
-        version = "0.2.6";
+        version = "1.1.0";
 
         src = fetchHex {
           pkg = "nimble_pool";
           version = "${version}";
-          sha256 = "1c715055095d3f2705c4e236c18b618420a35490da94149ff8b580a2144f653f";
+          sha256 = "af2e4e6b34197db81f7aad230c1118eac993acc0dae6bc83bac0126d4ae0813a";
         };
 
         beamDeps = [ ];
@@ -1465,12 +1502,12 @@ let
 
       oban = buildMix rec {
         name = "oban";
-        version = "2.17.5";
+        version = "2.20.2";
 
         src = fetchHex {
           pkg = "oban";
           version = "${version}";
-          sha256 = "fd3ccbbfdbb2bc77107c8790946f9821a831ed0720688485ee6adcd7863886cf";
+          sha256 = "523365ef0217781c061d15f496e3200a5f1b43e08b1a27c34799ef8bfe95815f";
         };
 
         beamDeps = [
@@ -1483,12 +1520,12 @@ let
 
       paasaa = buildMix rec {
         name = "paasaa";
-        version = "0.6.0";
+        version = "1.0.0";
 
         src = fetchHex {
           pkg = "paasaa";
           version = "${version}";
-          sha256 = "732ddfc21bac0831edb26aec468af3ec2b8997d74f6209810b1cc53199c29f2e";
+          sha256 = "709262e8df8fa3b93e502c04d255a63d8729e609d9eb7fc42b9479f3f98e02b7";
         };
 
         beamDeps = [ ];
@@ -1509,16 +1546,16 @@ let
 
       phoenix = buildMix rec {
         name = "phoenix";
-        version = "1.7.11";
+        version = "1.8.3";
 
         src = fetchHex {
           pkg = "phoenix";
           version = "${version}";
-          sha256 = "b1ec57f2e40316b306708fe59b92a16b9f6f4bf50ccfa41aa8c7feb79e0ec02a";
+          sha256 = "36169f95cc2e155b78be93d9590acc3f462f1e5438db06e6248613f27c80caec";
         };
 
         beamDeps = [
-          castore
+          bandit
           jason
           phoenix_pubsub
           phoenix_template
@@ -1532,42 +1569,59 @@ let
 
       phoenix_ecto = buildMix rec {
         name = "phoenix_ecto";
-        version = "4.4.3";
+        version = "4.7.0";
 
         src = fetchHex {
           pkg = "phoenix_ecto";
           version = "${version}";
-          sha256 = "d36c401206f3011fefd63d04e8ef626ec8791975d9d107f9a0817d426f61ac07";
+          sha256 = "1d75011e4254cb4ddf823e81823a9629559a1be93b4321a6a5f11a5306fbf4cc";
         };
 
         beamDeps = [
           ecto
           phoenix_html
           plug
+          postgrex
         ];
       };
 
       phoenix_html = buildMix rec {
         name = "phoenix_html";
-        version = "3.3.3";
+        version = "4.3.0";
 
         src = fetchHex {
           pkg = "phoenix_html";
           version = "${version}";
-          sha256 = "923ebe6fec6e2e3b3e569dfbdc6560de932cd54b000ada0208b5f45024bdd76c";
+          sha256 = "3eaa290a78bab0f075f791a46a981bbe769d94bc776869f4f3063a14f30497ad";
         };
 
-        beamDeps = [ plug ];
+        beamDeps = [ ];
+      };
+
+      phoenix_html_helpers = buildMix rec {
+        name = "phoenix_html_helpers";
+        version = "1.0.1";
+
+        src = fetchHex {
+          pkg = "phoenix_html_helpers";
+          version = "${version}";
+          sha256 = "cffd2385d1fa4f78b04432df69ab8da63dc5cf63e07b713a4dcf36a3740e3090";
+        };
+
+        beamDeps = [
+          phoenix_html
+          plug
+        ];
       };
 
       phoenix_live_reload = buildMix rec {
         name = "phoenix_live_reload";
-        version = "1.4.1";
+        version = "1.6.2";
 
         src = fetchHex {
           pkg = "phoenix_live_reload";
           version = "${version}";
-          sha256 = "9bffb834e7ddf08467fe54ae58b5785507aaba6255568ae22b4d46e2bb3615ab";
+          sha256 = "d1f89c18114c50d394721365ffb428cce24f1c13de0467ffa773e2ff4a30d5b9";
         };
 
         beamDeps = [
@@ -1578,12 +1632,12 @@ let
 
       phoenix_live_view = buildMix rec {
         name = "phoenix_live_view";
-        version = "0.20.10";
+        version = "1.1.19";
 
         src = fetchHex {
           pkg = "phoenix_live_view";
           version = "${version}";
-          sha256 = "daa17b3fbdfd6347aaade4db01a5dd24d23af0f4344e2e24934e8adfb4a11607";
+          sha256 = "d5ad357d6b21562a5b431f0ad09dfe76db9ce5648c6949f1aac334c8c4455d32";
         };
 
         beamDeps = [
@@ -1599,12 +1653,12 @@ let
 
       phoenix_pubsub = buildMix rec {
         name = "phoenix_pubsub";
-        version = "2.1.3";
+        version = "2.2.0";
 
         src = fetchHex {
           pkg = "phoenix_pubsub";
           version = "${version}";
-          sha256 = "bba06bc1dcfd8cb086759f0edc94a8ba2bc8896d5331a1e2c2902bf8e36ee502";
+          sha256 = "adc313a5bf7136039f63cfd9668fde73bba0765e0614cba80c06ac9460ff3e96";
         };
 
         beamDeps = [ ];
@@ -1644,12 +1698,12 @@ let
 
       phoenix_view = buildMix rec {
         name = "phoenix_view";
-        version = "2.0.3";
+        version = "2.0.4";
 
         src = fetchHex {
           pkg = "phoenix_view";
           version = "${version}";
-          sha256 = "cd34049af41be2c627df99cd4eaa71fc52a328c0c3d8e7d4aa28f880c30e7f64";
+          sha256 = "4e992022ce14f31fe57335db27a28154afcc94e9983266835bb3040243eb620b";
         };
 
         beamDeps = [
@@ -1660,12 +1714,12 @@ let
 
       plug = buildMix rec {
         name = "plug";
-        version = "1.15.3";
+        version = "1.19.1";
 
         src = fetchHex {
           pkg = "plug";
           version = "${version}";
-          sha256 = "cc4365a3c010a56af402e0809208873d113e9c38c401cabd88027ef4f5c01fd2";
+          sha256 = "560a0017a8f6d5d30146916862aaf9300b7280063651dd7e532b8be168511e62";
         };
 
         beamDeps = [
@@ -1677,12 +1731,12 @@ let
 
       plug_crypto = buildMix rec {
         name = "plug_crypto";
-        version = "2.0.0";
+        version = "2.1.1";
 
         src = fetchHex {
           pkg = "plug_crypto";
           version = "${version}";
-          sha256 = "53695bae57cc4e54566d993eb01074e4d894b65a3766f1c43e2c61a1b0f45ea9";
+          sha256 = "6470bce6ffe41c8bd497612ffde1a7e4af67f36a15eea5f921af71cf3e11247c";
         };
 
         beamDeps = [ ];
@@ -1703,12 +1757,12 @@ let
 
       postgrex = buildMix rec {
         name = "postgrex";
-        version = "0.17.4";
+        version = "0.21.1";
 
         src = fetchHex {
           pkg = "postgrex";
           version = "${version}";
-          sha256 = "6458f7d5b70652bc81c3ea759f91736c16a31be000f306d3c64bcdfe9a18b3cc";
+          sha256 = "27d8d21c103c3cc68851b533ff99eef353e6a0ff98dc444ea751de43eb48bdac";
         };
 
         beamDeps = [
@@ -1733,12 +1787,12 @@ let
 
       ranch = buildRebar3 rec {
         name = "ranch";
-        version = "2.1.0";
+        version = "2.2.0";
 
         src = fetchHex {
           pkg = "ranch";
           version = "${version}";
-          sha256 = "244ee3fa2a6175270d8e1fc59024fd9dbc76294a321057de8f803b1479e76916";
+          sha256 = "fa0b99a1780c80218a4197a59ea8d3bdae32fbff7e88527d7d8a4787eff4f8e7";
         };
 
         beamDeps = [ ];
@@ -1746,12 +1800,12 @@ let
 
       remote_ip = buildMix rec {
         name = "remote_ip";
-        version = "1.1.0";
+        version = "1.2.0";
 
         src = fetchHex {
           pkg = "remote_ip";
           version = "${version}";
-          sha256 = "616ffdf66aaad6a72fc546dabf42eed87e2a99e97b09cbd92b10cc180d02ed74";
+          sha256 = "2ff91de19c48149ce19ed230a81d377186e4412552a597d6a5137373e5877cb7";
         };
 
         beamDeps = [
@@ -1775,29 +1829,34 @@ let
 
       sentry = buildMix rec {
         name = "sentry";
-        version = "8.1.0";
+        version = "11.0.4";
 
         src = fetchHex {
           pkg = "sentry";
           version = "${version}";
-          sha256 = "f9fc7641ef61e885510f5e5963c2948b9de1de597c63f781e9d3d6c9c8681ab4";
+          sha256 = "feaafc284dc204c82aadaddc884227aeaa3480decb274d30e184b9d41a700c66";
         };
 
         beamDeps = [
           hackney
           jason
+          nimble_options
+          nimble_ownership
+          phoenix
+          phoenix_live_view
           plug
+          telemetry
         ];
       };
 
       shortuuid = buildMix rec {
         name = "shortuuid";
-        version = "3.0.0";
+        version = "4.1.0";
 
         src = fetchHex {
           pkg = "shortuuid";
           version = "${version}";
-          sha256 = "dfd8f80f514cbb91622cb83f4ac0d6e2f06d98cc6d4aeba94444a212289d0d39";
+          sha256 = "7336719118b3cca1ac73e95810199b0b9b7d00f9d71bd2c2d27fed4c4f74388e";
         };
 
         beamDeps = [ ];
@@ -1805,12 +1864,12 @@ let
 
       sitemapper = buildMix rec {
         name = "sitemapper";
-        version = "0.8.0";
+        version = "0.10.0";
 
         src = fetchHex {
           pkg = "sitemapper";
           version = "${version}";
-          sha256 = "7cd42b454035da457151c9b6a314b688b5bbe5383add95badc65d013c25989c5";
+          sha256 = "89ef80f04e4092cb3a8cbcf37520fa31784cc07104c0b47354539e38d2e62443";
         };
 
         beamDeps = [ xml_builder ];
@@ -1818,12 +1877,12 @@ let
 
       sleeplocks = buildRebar3 rec {
         name = "sleeplocks";
-        version = "1.1.2";
+        version = "1.1.3";
 
         src = fetchHex {
           pkg = "sleeplocks";
           version = "${version}";
-          sha256 = "9fe5d048c5b781d6305c1a3a0f40bb3dfc06f49bf40571f3d2d0c57eaa7f59a5";
+          sha256 = "d3b3958552e6eb16f463921e70ae7c767519ef8f5be46d7696cc1ed649421321";
         };
 
         beamDeps = [ ];
@@ -1857,12 +1916,12 @@ let
 
       sobelow = buildMix rec {
         name = "sobelow";
-        version = "0.13.0";
+        version = "0.14.1";
 
         src = fetchHex {
           pkg = "sobelow";
           version = "${version}";
-          sha256 = "cd6e9026b85fc35d7529da14f95e85a078d9dd1907a9097b3ba6ac7ebbe34a0d";
+          sha256 = "8fac9a2bd90fdc4b15d6fca6e1608efb7f7c600fa75800813b794ee9364c87f2";
         };
 
         beamDeps = [ jason ];
@@ -1896,12 +1955,12 @@ let
 
       sweet_xml = buildMix rec {
         name = "sweet_xml";
-        version = "0.7.4";
+        version = "0.7.5";
 
         src = fetchHex {
           pkg = "sweet_xml";
           version = "${version}";
-          sha256 = "e7c4b0bdbf460c928234951def54fe87edf1a170f6896675443279e2dbeba167";
+          sha256 = "193b28a9b12891cae351d81a0cead165ffe67df1b73fe5866d10629f4faefb12";
         };
 
         beamDeps = [ ];
@@ -1909,18 +1968,19 @@ let
 
       swoosh = buildMix rec {
         name = "swoosh";
-        version = "1.15.3";
+        version = "1.20.0";
 
         src = fetchHex {
           pkg = "swoosh";
           version = "${version}";
-          sha256 = "97a667b96ca8cc48a4679f6cd1f40a36d8701cf052587298473614caa70f164a";
+          sha256 = "13e610f709bae54851d68afb6862882aa646e5c974bf49e3bf5edd84a73cf213";
         };
 
         beamDeps = [
           bandit
           gen_smtp
           hackney
+          idna
           jason
           mime
           plug
@@ -1930,12 +1990,12 @@ let
 
       telemetry = buildRebar3 rec {
         name = "telemetry";
-        version = "1.2.1";
+        version = "1.3.0";
 
         src = fetchHex {
           pkg = "telemetry";
           version = "${version}";
-          sha256 = "dad9ce9d8effc621708f99eac538ef1cbe05d6a874dd741de2e689c47feafed5";
+          sha256 = "7015fc8919dbe63764f4b4b87a95b7c0996bd539e0d499be6ec9d7f3875b79e6";
         };
 
         beamDeps = [ ];
@@ -1943,12 +2003,12 @@ let
 
       tesla = buildMix rec {
         name = "tesla";
-        version = "1.8.0";
+        version = "1.15.3";
 
         src = fetchHex {
           pkg = "tesla";
           version = "${version}";
-          sha256 = "10501f360cd926a309501287470372af1a6e1cbed0f43949203a4c13300bc79f";
+          sha256 = "98bb3d4558abc67b92fb7be4cd31bb57ca8d80792de26870d362974b58caeda7";
         };
 
         beamDeps = [
@@ -1956,18 +2016,19 @@ let
           hackney
           jason
           mime
+          mox
           telemetry
         ];
       };
 
       thousand_island = buildMix rec {
         name = "thousand_island";
-        version = "1.3.5";
+        version = "1.4.3";
 
         src = fetchHex {
           pkg = "thousand_island";
           version = "${version}";
-          sha256 = "2be6954916fdfe4756af3239fb6b6d75d0b8063b5df03ba76fd8a4c87849e180";
+          sha256 = "6e4ce09b0fd761a58594d02814d40f77daff460c48a7354a15ab353bb998ea0b";
         };
 
         beamDeps = [ telemetry ];
@@ -1975,12 +2036,12 @@ let
 
       timex = buildMix rec {
         name = "timex";
-        version = "3.7.11";
+        version = "3.7.13";
 
         src = fetchHex {
           pkg = "timex";
           version = "${version}";
-          sha256 = "8b9024f7efbabaf9bd7aa04f65cf8dcd7c9818ca5737677c7b76acbc6a94d1aa";
+          sha256 = "09588e0522669328e973b8b4fd8741246321b3f0d32735b589f78b136e6d4c54";
         };
 
         beamDeps = [
@@ -1992,12 +2053,12 @@ let
 
       tls_certificate_check = buildRebar3 rec {
         name = "tls_certificate_check";
-        version = "1.21.0";
+        version = "1.31.0";
 
         src = fetchHex {
           pkg = "tls_certificate_check";
           version = "${version}";
-          sha256 = "6cee6cffc35a390840d48d463541d50746a7b0e421acaadb833cfc7961e490e7";
+          sha256 = "9d2b41b128d5507bd8ad93e1a998e06d0ab2f9a772af343f4c00bf76c6be1532";
         };
 
         beamDeps = [ ssl_verify_fun ];
@@ -2005,12 +2066,12 @@ let
 
       tz_world = buildMix rec {
         name = "tz_world";
-        version = "1.3.2";
+        version = "1.4.1";
 
         src = fetchHex {
           pkg = "tz_world";
           version = "${version}";
-          sha256 = "d1a345e07b3378c4c902ad54fbd5d54c8c3dd55dba883b7407fe57bcec45ff2a";
+          sha256 = "9173ba7aa7c5e627e23adfc0c8d001a56a7072d5bdc8d3a94e4cd44e25decba1";
         };
 
         beamDeps = [
@@ -2023,12 +2084,12 @@ let
 
       tzdata = buildMix rec {
         name = "tzdata";
-        version = "1.1.1";
+        version = "1.1.3";
 
         src = fetchHex {
           pkg = "tzdata";
           version = "${version}";
-          sha256 = "a69cec8352eafcd2e198dea28a34113b60fdc6cb57eb5ad65c10292a6ba89787";
+          sha256 = "d4ca85575a064d29d4e94253ee95912edfb165938743dbf002acdf0dcecb0c28";
         };
 
         beamDeps = [ hackney ];
@@ -2179,12 +2240,12 @@ let
 
       unicode_util_compat = buildRebar3 rec {
         name = "unicode_util_compat";
-        version = "0.7.0";
+        version = "0.7.1";
 
         src = fetchHex {
           pkg = "unicode_util_compat";
           version = "${version}";
-          sha256 = "25eee6d67df61960cf6a794239566599b09e17e668d3700247bc498638152521";
+          sha256 = "b3a917854ce3ae233619744ad1e0102e05673136776fb2fa76234f3e03b23642";
         };
 
         beamDeps = [ ];
@@ -2192,12 +2253,12 @@ let
 
       unplug = buildMix rec {
         name = "unplug";
-        version = "1.0.0";
+        version = "1.1.0";
 
         src = fetchHex {
           pkg = "unplug";
           version = "${version}";
-          sha256 = "d171a85758aa412d4e85b809c203e1b1c4c76a4d6ab58e68dc9a8a8acd9b7c3a";
+          sha256 = "a3b302125ed60b658a9a7c0dff6941050bfc56dc77a0bca72facdb743159898f";
         };
 
         beamDeps = [ plug ];
@@ -2218,12 +2279,12 @@ let
 
       vite_phx = buildMix rec {
         name = "vite_phx";
-        version = "0.3.1";
+        version = "0.3.2";
 
         src = fetchHex {
           pkg = "vite_phx";
           version = "${version}";
-          sha256 = "08b1726094a131490ff0a2c7764c4cdd4b5cdf8ba9762638a5dd4bcd9e5fc936";
+          sha256 = "43e95d2d80e0cb62c33fc6db4aa6a6135efe1a70395c85a44bdc855da01587ba";
         };
 
         beamDeps = [
@@ -2247,12 +2308,12 @@ let
 
       websock_adapter = buildMix rec {
         name = "websock_adapter";
-        version = "0.5.5";
+        version = "0.5.9";
 
         src = fetchHex {
           pkg = "websock_adapter";
           version = "${version}";
-          sha256 = "4b977ba4a01918acbf77045ff88de7f6972c2a009213c515a445c48f224ffce9";
+          sha256 = "5534d5c9adad3c18a0f58a9371220d75a803bf0b9a3d87e6fe072faaeed76a08";
         };
 
         beamDeps = [
@@ -2264,12 +2325,12 @@ let
 
       xml_builder = buildMix rec {
         name = "xml_builder";
-        version = "2.2.0";
+        version = "2.4.0";
 
         src = fetchHex {
           pkg = "xml_builder";
           version = "${version}";
-          sha256 = "9d66d52fb917565d358166a4314078d39ef04d552904de96f8e73f68f64a62c9";
+          sha256 = "833e325bb997f032b5a1b740d2fd6feed3c18ca74627f9f5f30513a9ae1a232d";
         };
 
         beamDeps = [ ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cef647a4e02..e66869ceaffd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2146,7 +2146,7 @@ with pkgs;
   mkspiffs-presets = recurseIntoAttrs (callPackages ../tools/filesystems/mkspiffs/presets.nix { });
 
   mobilizon = callPackage ../servers/mobilizon {
-    beamPackages = beam.packages.erlang_26.extend (self: super: { elixir = self.elixir_1_15; });
+    beamPackages = beam.packages.erlang_27.extend (self: super: { elixir = self.elixir_1_18; });
     mobilizon-frontend = callPackage ../servers/mobilizon/frontend.nix { };
   };
 
