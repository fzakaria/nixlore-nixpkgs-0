From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/26] bonfire: bonfire-1.0.7-beta.4 -> bonfire-1.0.8-beta.9
Date: Fri, 07 Aug 2026 02:45:55 +0000
Message-ID: <550073.patch.435a0082eb5d@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/435a0082eb5df3815529a4be6de835a6de5b7c56
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bo/bonfire/extensions/ember/deps.nix      | 447 ++++++--------
 .../missingHashes.json                        |  23 +
 .../yarnBerryOfflineCache.hash                |   2 +-
 .../yarnBerryOfflineCache.hash                |   2 +-
 .../ember/deps/iconify_ex/missingHashes.json  |   1 +
 .../iconify_ex/yarnBerryOfflineCache.hash     |   1 +
 .../extensions/ember/deps/lumis/Cargo.lock    | 119 ++--
 .../ember/deps/mdex_native/Cargo.lock         | 125 ++--
 .../extensions/ember/deps/mjml/Cargo.lock     |  18 +-
 .../extensions/ember/fetchFromGitHub.nix      |   4 +-
 .../bonfire/extensions/open_science/deps.nix  | 575 +++++++++---------
 .../missingHashes.json                        |  23 +
 .../yarnBerryOfflineCache.hash                |   2 +-
 .../yarnBerryOfflineCache.hash                |   2 +-
 .../yarnBerryOfflineCache.hash                |   2 +-
 .../deps/iconify_ex/missingHashes.json        |   1 +
 .../iconify_ex/yarnBerryOfflineCache.hash     |   1 +
 .../open_science/deps/lumis/Cargo.lock        | 119 ++--
 .../open_science/deps/mdex_native/Cargo.lock  | 125 ++--
 .../open_science/deps/mjml/Cargo.lock         |  18 +-
 .../open_science/fetchFromGitHub.nix          |   4 +-
 .../bo/bonfire/extensions/social/deps.nix     | 483 +++++++--------
 .../missingHashes.json                        |  23 +
 .../yarnBerryOfflineCache.hash                |   2 +-
 .../yarnBerryOfflineCache.hash                |   2 +-
 .../yarnBerryOfflineCache.hash                |   2 +-
 .../social/deps/iconify_ex/missingHashes.json |   1 +
 .../iconify_ex/yarnBerryOfflineCache.hash     |   1 +
 .../extensions/social/deps/lumis/Cargo.lock   | 119 ++--
 .../social/deps/mdex_native/Cargo.lock        | 125 ++--
 .../extensions/social/deps/mjml/Cargo.lock    |  18 +-
 .../extensions/social/fetchFromGitHub.nix     |   4 +-
 pkgs/by-name/bo/bonfire/generic.nix           |   4 +-
 33 files changed, 1213 insertions(+), 1185 deletions(-)
 create mode 100644 pkgs/by-name/bo/bonfire/extensions/ember/deps/iconify_ex/missingHashes.json
 create mode 100644 pkgs/by-name/bo/bonfire/extensions/ember/deps/iconify_ex/yarnBerryOfflineCache.hash
 create mode 100644 pkgs/by-name/bo/bonfire/extensions/open_science/deps/iconify_ex/missingHashes.json
 create mode 100644 pkgs/by-name/bo/bonfire/extensions/open_science/deps/iconify_ex/yarnBerryOfflineCache.hash
 create mode 100644 pkgs/by-name/bo/bonfire/extensions/social/deps/iconify_ex/missingHashes.json
 create mode 100644 pkgs/by-name/bo/bonfire/extensions/social/deps/iconify_ex/yarnBerryOfflineCache.hash

diff --git a/pkgs/by-name/bo/bonfire/extensions/ember/deps.nix b/pkgs/by-name/bo/bonfire/extensions/ember/deps.nix
index f03f5b206f4e..3e1d73887298 100644
--- a/pkgs/by-name/bo/bonfire/extensions/ember/deps.nix
+++ b/pkgs/by-name/bo/bonfire/extensions/ember/deps.nix
@@ -11,6 +11,7 @@
   rustlerPrecompiledOverrides ? { },
   stdenv,
   pkg-config,
+  sqlite,
   vips,
   writeText,
 }:
@@ -86,6 +87,7 @@ let
             then
               dest="''${dest%.dylib}.so"
             fi
+            dest="''${dest#lib}"
             ln -s "$lib" "priv/native/$dest"
           done
         '';
@@ -421,8 +423,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "activity_pub";
-              rev = "62cb53d56f60d9e02f6b87db20fdb2ac99fc974d";
-              hash = "sha256-loGRcaE9FwPZVE3duaCHYgbFjRxyHQ5NRFdjQPOgHGE=";
+              rev = "12995d5d7d50fdffa42df37f7e06bcf9c2e348bb";
+              hash = "sha256-Ebf1xbUxPqodSXr4GNxyH8d6EQcZ0/hCzlwOm6JcPLE=";
             };
 
             beamDeps = [
@@ -542,7 +544,7 @@ let
 
       bandit =
         let
-          version = "1.12.4";
+          version = "1.12.5";
           drv = buildMix {
             inherit version;
             name = "bandit";
@@ -551,7 +553,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "bandit";
-              sha256 = "84513318c5752a2a8017664450f889b47fae5d53d64698ddf1e4fb09a7449e8d";
+              sha256 = "c5684ca062fa407cac115aec3256383f3e2ec9fdced7904d59cf5a7bb7ed6181";
             };
 
             beamDeps = [
@@ -659,8 +661,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_api_graphql";
-              rev = "06fc4e9def2771bf76214a2d3682db5997236ca7";
-              hash = "sha256-SwiKl+gnC8FY/OJ5JQJRIOFfKcL/61u5tjNzRuGums0=";
+              rev = "7a99549d0310dd3f1dc8eb82b0e6dfff4b23568f";
+              hash = "sha256-Wm5X1JvXEXhZBaDP7uZCcIBEw+bm6hfcGQpCcEcUEj8=";
             };
 
             beamDeps = [
@@ -694,8 +696,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_articles";
-              rev = "4ef9a9bd3eab6c0b72a9e2225c9aae5554c1fb49";
-              hash = "sha256-An1PouOT5yDtetGWCMZLKqIfHTr7Z0KTZEKZ/tQVpgg=";
+              rev = "16545d89341393bcec1720da49b53a7130094997";
+              hash = "sha256-0zCRSzhJxkzuaua+F9l3MZAC2/7GWpA24gZFZDG8Nd8=";
             };
 
             beamDeps = [
@@ -719,8 +721,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_boundaries";
-              rev = "af1014493a021aaeb079da465d363d0dda3e2492";
-              hash = "sha256-OCnohkCplbM6MGZPGcIlaG+d7HPV/mRyx495Q5978XE=";
+              rev = "458d8df0fea5407112492ac6e5194af2f29391ee";
+              hash = "sha256-GaNvYadGW4Gi395dnbXhExNY3qTRGGA98ZSeaaKsJcE=";
             };
 
             beamDeps = [
@@ -750,8 +752,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_classify";
-              rev = "5e3612b7317a39ab38dbe8a20c21a0c119954aea";
-              hash = "sha256-hbTnYrrujA2mWqf+L80846STk7yYv3YMPBFpyudAGJU=";
+              rev = "d87fc18fea22dde2d25cb37380d369eb31e2958c";
+              hash = "sha256-NeZg+XGgDv8kaRrC35+Mt1eKZRA/XOrh4XuBFZrzf7U=";
             };
 
             beamDeps = [
@@ -780,8 +782,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_common";
-              rev = "784f6408a2e48fe434d7aec475918fef7bb2a914";
-              hash = "sha256-TXjwLFc0XToKZQgseiFIa59LqjNtuY3JFhJURnY4hzI=";
+              rev = "da9ec206f375cd5dcbb3afb46ea419c4f3711481";
+              hash = "sha256-qtW6rXuKvBqcba9aPVzhTLBAnhrurKehXqNvGHf836s=";
             };
 
             beamDeps = [
@@ -944,8 +946,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_data_identity";
-              rev = "5b42fb6528608e5fefa116df26689d04608eec4c";
-              hash = "sha256-KrXuRIWU/XAld3QD0TZ5yofT0/7gW6XA89n6v5DLo3k=";
+              rev = "19f53cc718203fb1ffd6dfd6862844faf7e0f303";
+              hash = "sha256-7LiDdD/J1F6F5+/Rrgi+jAdzDXZD2V2ZWFPCyC21JNQ=";
             };
 
             beamDeps = [
@@ -970,8 +972,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_data_social";
-              rev = "8f7c9312619e0475aa5a9184d31a3709f0003c87";
-              hash = "sha256-FYWv/qroRmB0EqgHkKcgRkv1pIC66ex8hK6MlpY4oCM=";
+              rev = "345091d5606b12158386f79e3f606273142db4eb";
+              hash = "sha256-Pzg2l3Oe0U62nFFn24vZGA4RXekt2BqLBgMPkM0XbB8=";
             };
 
             beamDeps = [
@@ -998,8 +1000,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ecto";
-              rev = "b8e1a5b0cfbed53daa234c06cc2fb7216e789305";
-              hash = "sha256-KFTBH7/ufkCpkS0P61zZKDzWZLy6LUyOSpR0ibGh3CQ=";
+              rev = "0093733aef20560a2651ea0144e869ced08df88f";
+              hash = "sha256-5bJetvGRLw9iU9BfKhmLfsAoEBI+Wedp9sGG3ZvTtLE=";
             };
 
             beamDeps = [
@@ -1021,8 +1023,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_editor_milkdown";
-              rev = "7be2ebec1654f3a3182eb718484845239b7d9abe";
-              hash = "sha256-y+7Mxk081itWg0h9uv4HSStqA6tDErFB6mTDiFauNZk=";
+              rev = "40e40c6bd656867b3d45de969169300694327f3b";
+              hash = "sha256-y5VywMqW4rDWSdxc24zA35aRovzqh2Z84ubM4Pf1iuI=";
             };
 
             beamDeps = [
@@ -1069,8 +1071,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_fail";
-              rev = "7fa5700a7fc8432722fdf680b1780becbc241044";
-              hash = "sha256-BRx0qtoXscgVTWdIkUhYCeNUBGm0arzMwfvYpNZoovU=";
+              rev = "ae3b337ee0deabb77f45ca3e47865673aba581e2";
+              hash = "sha256-iaoKkXqAU9QXC6Pjpc068WIL4ji9TpbaIiYI8s/eXIY=";
             };
 
             beamDeps = [
@@ -1091,8 +1093,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_federate_activitypub";
-              rev = "30ded0da0d885b83a5286e18954f9e4814c6a6a5";
-              hash = "sha256-cZKG3f+no5ytkx5Eb9ey8qpkDq/If/6zRLdLI2sBdnQ=";
+              rev = "74999a462a07f7e4719e77edffa99e363474b207";
+              hash = "sha256-5Y5nomT+42u24sq3BRwbAURzEfdEN+KxSyNs4iNOqtg=";
             };
 
             beamDeps = [
@@ -1124,8 +1126,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_files";
-              rev = "6e9c49f07b42d0a8287d1647512badb300540ddc";
-              hash = "sha256-rFYsq7P/0dkiegyenoN6daYFiodSk9KoNatnaxtJpv0=";
+              rev = "47077869996ed55bc1943e665aa6c10e5927feef";
+              hash = "sha256-mMG1IW3LCs7nQ3Pof1BeU8yWrz0bIN5clJTW7uHrYkY=";
             };
 
             beamDeps = [
@@ -1133,6 +1135,7 @@ let
               bonfire_ui_common
               bonfire_epics
               twinkle_star
+              faviconic
               unfurl
               entrepot
               entrepot_ecto
@@ -1141,7 +1144,6 @@ let
               mogrify
               sweet_xml
               sizeable
-              faviconic
               bonfire_api_graphql
               image
               evision
@@ -1164,8 +1166,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_mailer";
-              rev = "4ee19a4a1acb98f8cb4c8c03d3cc721a4b185e28";
-              hash = "sha256-kCSQ7AZLcXBagbvcETB+RZJn+yvoE/zZ+jKLUfKpmn0=";
+              rev = "8b62a8c92410d4c7cf76f62a37b4ee5b3167521a";
+              hash = "sha256-vNVRe04NU9nzqUvRbglSxz9xGvqVPUTgbfYlyskyGvE=";
             };
 
             beamDeps = [
@@ -1198,8 +1200,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_me";
-              rev = "59211c8985097a950c40e0f5374e0f8ecf83ebed";
-              hash = "sha256-x4WyZKqdMjXst1WEvQWLrKpwU5LdYhCh8+5efGhjsF8=";
+              rev = "24afd5813a81a26d5682893b5d198adbcbae00d1";
+              hash = "sha256-QUPNKfx+6qVI/xHDz+9Ch3aSnzoYPA9knExzX8kxmRw=";
             };
 
             beamDeps = [
@@ -1235,8 +1237,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_notify";
-              rev = "6d0fe439399d8c1b970d8044e503ed980d9bda3b";
-              hash = "sha256-zepRoPOMyxWjD/pzLaa8BhpHJP9pmQbCliYfA5ASeOA=";
+              rev = "82290410f176fe4b9512ac8ed71c1cfaa274c731";
+              hash = "sha256-2tMAkr9yc2KRS0pX+0jAEZSm+WSWquBxm58pTz0eR1c=";
             };
 
             beamDeps = [
@@ -1269,8 +1271,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_posts";
-              rev = "268952434c7acc55b8fabea2d189fdaf8359ef98";
-              hash = "sha256-9ZgPyxTwMaY4vUSbjo4KIZme81vqhQphwfk3hZ/ZN1M=";
+              rev = "2336f1521be66db62bda0c87af5d226b04e40af7";
+              hash = "sha256-N30hXtHOZudpVqmHcwjTh6DWJsrd1a4TCRO+x4pt9WU=";
             };
 
             beamDeps = [
@@ -1301,8 +1303,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_social";
-              rev = "3e69c22fe43e75b32556a9cf33ad7b86a35ca274";
-              hash = "sha256-9mssjVfh7b96SqtEH6Bw22Ok/nkoqeVwl6eEZgYOiK4=";
+              rev = "438dd72cf7dcdfbdee2062763ca7e0d6da5918c3";
+              hash = "sha256-9QAp1l4jE+kejAD0blIwZGMzuy/SbDyZ7UslNYQRog8=";
             };
 
             beamDeps = [
@@ -1340,8 +1342,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_social_graph";
-              rev = "a93432ddb163e0f687a31fc0ea6f7575ff41ef5a";
-              hash = "sha256-f16VCELjF+5cuG7TeGX0Ev+i3FwhpIHJBslzzCDXQTs=";
+              rev = "9fa54e851fdf3d829875360faef0c5d60b9a8b21";
+              hash = "sha256-OP8VqKJtLea/OVwH0NKgENL4KI+ud1Ky8bvvCYa9Hng=";
             };
 
             beamDeps = [
@@ -1374,8 +1376,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_tag";
-              rev = "fbe09ace6cad298e751dbca815648d76dc84771a";
-              hash = "sha256-7rSN0Bwgl1BpEDCXrfhuCOaux22SbX0/UmAYF+0BeHY=";
+              rev = "a0c4eeef60bfbf242a3b3e88dddc5309c4cd2fe9";
+              hash = "sha256-05WgCvKoIZk2ubYfHhuRIrYlRsh0dfHFd/Kmpta4ZHE=";
             };
 
             beamDeps = [
@@ -1406,8 +1408,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_boundaries";
-              rev = "296853fb5ff6df9f7d0c44500a64bb5cb12f5ffd";
-              hash = "sha256-/Axn65EXIVSCAGXRbRIxdhUg3fT+gAjo5IWuekAq/3Y=";
+              rev = "dc271c1d4b5ab9a315d443f1e712105c7a068de4";
+              hash = "sha256-fjIdOr6AvXfokaxxyZxqG+IY08ei6GZdfuqKZT10q28=";
             };
 
             beamDeps = [
@@ -1432,8 +1434,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_common";
-              rev = "bcebf6bcaf7dacc828d5e62f07c29d9006976743";
-              hash = "sha256-+cspzw6kB92xEahchpGiKEECgfuzFCRSBjfquw7qgEU=";
+              rev = "fb37e8245498d37bf95c65318ecb4ddb292a3ee4";
+              hash = "sha256-JxptvnrfFb3SEryFU9FoINfZZ1q+EpTCfhGlk9EDdEI=";
             };
 
             beamDeps = [
@@ -1490,8 +1492,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_me";
-              rev = "49e42ba490e717a4e4d294f08f0a75d6934911df";
-              hash = "sha256-PaKLstjZrgJ2S7AfOv5kn9e7HVMljMG4jOvM8X5Pkvo=";
+              rev = "8e6816dc2e8d9418ec5476ee4d71ad781b4cdcf8";
+              hash = "sha256-ad0wTYiU0GrJeeoDyjU/mhh6HrqQoFz8ssbh2QM6Wus=";
             };
 
             beamDeps = [
@@ -1527,8 +1529,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_moderation";
-              rev = "ec31726a89240ec12c171ef8524e20e58da71679";
-              hash = "sha256-2SjwHJX8BYdgvvH8TV/o+pu1HEqzz3XAv2rB0iEsiHo=";
+              rev = "0907606a0fb37b5daac531bc03a3ec5997af5bfa";
+              hash = "sha256-y/GVGl7hOyWOuaHbdYo1P6Kgy0QD/rfvg9iJOhpCZ7M=";
             };
 
             beamDeps = [
@@ -1558,8 +1560,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_posts";
-              rev = "3f95a0b3c2a45bbf1c886708a401edf88fd3cb07";
-              hash = "sha256-Rnu8SCSRw7MVm/atdgK/9r5jno0AED7lUvl3Z7xsrlY=";
+              rev = "47e90a1ce7a7d502701bfce901e09dc77ef2334e";
+              hash = "sha256-6IzMuK06lC1RLmp9TYXq5nkFrFVmSvqfQaJdPu85QOc=";
             };
 
             beamDeps = [
@@ -1589,8 +1591,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_reactions";
-              rev = "47be6b27ef9411d649bb03a4798a6395d7c93f07";
-              hash = "sha256-zlRSiWLjHIqxiL+35Vd9ny6SMuL7qUTGnAoPXp8F1G8=";
+              rev = "18d5055355e969ac8b847b9ba58c7f53fcff602a";
+              hash = "sha256-6WIPJH33pjQXaNUQMLmWn45kb+jFmif930Sh9TMEQtE=";
             };
 
             beamDeps = [
@@ -1621,8 +1623,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_social";
-              rev = "0f938e8af2da41df2085c0ea36fabb0565dc341c";
-              hash = "sha256-sGtohUye3EI2Qw+EeKZx0CJHc0sUDoW89nlqjXjcS/Y=";
+              rev = "771a25d4cb8045996a8ad706c8980ac2ca67b875";
+              hash = "sha256-JXeny24Tp7Ts6LuGGM9Q5e/64UoJ7RuCpEdUo1P03vE=";
             };
 
             beamDeps = [
@@ -1655,8 +1657,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_social_graph";
-              rev = "52b4478aa6b49c244a7acc1d871ebe6f41e78df4";
-              hash = "sha256-efXGRnqjzu+W19z3rergDYWeGJWc+Zn5B1xJOJd3WQs=";
+              rev = "bd698e6d659dd7aa5cd27064cc66be7f7c46e934";
+              hash = "sha256-LpXVgmmVtxQh3QE71QhLuEiX3DKPE0jh2fdCnGuEL34=";
             };
 
             beamDeps = [
@@ -1747,7 +1749,7 @@ let
 
       castore =
         let
-          version = "1.0.20";
+          version = "1.0.21";
           drv = buildMix {
             inherit version;
             name = "castore";
@@ -1756,7 +1758,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "castore";
-              sha256 = "940eafbfd8b14bee649f083bc11b3b54ec555b54c3e4ea8213351ff6fee39c10";
+              sha256 = "e42e22723e25dbd46876d056a03f685513d6e98f6b5e555dc551321decd76c5c";
             };
           };
         in
@@ -1836,6 +1838,23 @@ let
         in
         drv;
 
+      circular_buffer =
+        let
+          version = "0.4.2";
+          drv = buildMix {
+            inherit version;
+            name = "circular_buffer";
+            appConfigPath = ./config;
+
+            src = fetchHex {
+              inherit version;
+              pkg = "circular_buffer";
+              sha256 = "bc5f4ba112bce88aa4692427a8b23aa5baddf7c810d5dc3e7696f398194f104e";
+            };
+          };
+        in
+        drv;
+
       cldr_utils =
         let
           version = "2.29.7";
@@ -2146,7 +2165,7 @@ let
 
       deps_nix =
         let
-          version = "3.1.0";
+          version = "3.1.1";
           drv = buildMix {
             inherit version;
             name = "deps_nix";
@@ -2155,8 +2174,8 @@ let
             src = fetchFromGitHub {
               owner = "code-supply";
               repo = "deps_nix";
-              rev = "102a5e657cc653fbf5b578555461c2c17e33a1fb";
-              hash = "sha256-cNmn8iKinLjPvetwFEOtSI7ZtNWY7DVRcwvzlBxaWiY=";
+              rev = "8ecd7ff6ab480fb8ee10768d60c7bb8e08978c29";
+              hash = "sha256-i3pMoWrKzBRZo77xFcCmjck4BngChPO8xPNTokuSVIk=";
             };
 
             beamDeps = [
@@ -2225,7 +2244,7 @@ let
 
       ecto =
         let
-          version = "3.14.1";
+          version = "3.14.2";
           drv = buildMix {
             inherit version;
             name = "ecto";
@@ -2234,7 +2253,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "ecto";
-              sha256 = "24b991956796700f467d0a3ef3d303138a3ef9ddddf8b98f43758ee067b20a30";
+              sha256 = "25d60b8c816a07d19d85b80bdf60978bd8b102209dda198d768cd7c6745339a6";
             };
 
             beamDeps = [
@@ -2371,8 +2390,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "ecto_sparkles";
-              rev = "02e90d74978582774d92b32673813d2baa6eb498";
-              hash = "sha256-8bLJI/OsRKGvhzcfaawbE1QH4GTIkq+1dRAqumKv714=";
+              rev = "1586f50a7628369d2dc8367aaa33b853c478d3d9";
+              hash = "sha256-4mnWPM0j0odHv39cETxsijUmwjT7ltjlmTUmmcP8JJ8=";
             };
 
             beamDeps = [
@@ -2472,125 +2491,6 @@ let
         in
         drv;
 
-      ember =
-        let
-          version = "0.0.1";
-          drv = buildMix {
-            inherit version;
-            name = "ember";
-            appConfigPath = ./config;
-
-            src = fetchFromGitHub {
-              owner = "bonfire-networks";
-              repo = "ember";
-              rev = "226288ccb2addde9e1e2753081129043f4c8c57e";
-              hash = "sha256-O9tb/WasaedE6+rz7hvuJ4/i2M5IohIVi8QG8F+obTM=";
-            };
-
-            beamDeps = [
-              bonfire_common
-              bonfire_ui_common
-              activity_pub
-              bonfire_mailer
-              bonfire_epics
-              bonfire_ecto
-              bonfire_data_assort
-              bonfire_boundaries
-              bonfire_ui_boundaries
-              bonfire_federate_activitypub
-              bonfire_data_access_control
-              bonfire_data_activity_pub
-              bonfire_data_identity
-              bonfire_data_social
-              bonfire_data_edges
-              bonfire_editor_milkdown
-              bonfire_articles
-              bonfire_me
-              bonfire_ui_me
-              bonfire_social
-              bonfire_social_graph
-              bonfire_posts
-              bonfire_ui_social
-              bonfire_ui_social_graph
-              bonfire_ui_posts
-              bonfire_ui_moderation
-              bonfire_ui_reactions
-              bonfire_tag
-              bonfire_classify
-              bonfire_notify
-              ecto_sparkles
-              needle
-              needle_uid
-              needle_ulid
-              ex_ulid
-              untangle
-              entrepot
-              entrepot_ecto
-              nodeinfo
-              paginator
-              voodoo
-              paper_trail
-              arrows
-              ex_cldr
-              surface
-              phoenix
-              phoenix_live_view
-              phoenix_view
-              plug_crypto
-              plug_cowboy
-              cowboy
-              gettext
-              bandit
-              orion
-              ecto
-              ecto_sql
-              postgrex
-              ecto_psql_extras
-              db_connection
-              ex_aws_s3
-              ex_marcel
-              req
-              finch
-              httpoison
-              jason
-              poison
-              timex
-              solid
-              mime
-              oban
-              sourceror
-              owl
-              mogrify
-              cachex
-              sizeable
-              geo
-              recase
-              emote
-              uniq
-              rustler_precompiled
-              decimal
-              floki
-              faker_fork
-              text
-              text_corpus_udhr
-              hackney
-              idna
-              opentelemetry_process_propagator
-              opentelemetry_exporter
-              opentelemetry_semantic_conventions
-              telemetry_metrics
-              telemetry
-              telemetry_poller
-              sentry
-              oban_web
-              absinthe
-              bonfire_api_graphql
-              absinthe_client
-            ];
-          };
-        in
-        drv.override (workarounds.rustlerPrecompiled { } drv);
-
       emote =
         let
           version = "0.1.1";
@@ -2599,10 +2499,11 @@ let
             name = "emote";
             appConfigPath = ./config;
 
-            src = fetchHex {
-              inherit version;
-              pkg = "emote";
-              sha256 = "d11219eb76966b0f38adb5ad12eef8dc6c7bb3929cfcdcd4ce9deb2bf784a0ce";
+            src = fetchFromGitHub {
+              owner = "bonfire-networks";
+              repo = "emote";
+              rev = "6b5ed4f25e92538f9b0c3b028019c1ad4587f69d";
+              hash = "sha256-zMkmChLpAGK+nRdbUfpHViEIMhaJH3t6zswQ3HIDwRY=";
             };
 
             beamDeps = [
@@ -2623,8 +2524,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "entrepot";
-              rev = "c75704d8b4b76dbd2277b52822fa77ec8dc207aa";
-              hash = "sha256-sFLvmdAThsdTpVs+ThhwxR7zuZgMbye+pQSE2Y+80do=";
+              rev = "87be606ad3a18ec8556f7a572c65e08cec25a367";
+              hash = "sha256-a+AurYY7RLAhWJDTd4AK+DSPHgQTPCHnQKT40nV3DcE=";
             };
 
             beamDeps = [
@@ -2715,6 +2616,28 @@ let
         in
         drv;
 
+      ex_ast =
+        let
+          version = "0.13.1";
+          drv = buildMix {
+            inherit version;
+            name = "ex_ast";
+            appConfigPath = ./config;
+
+            src = fetchHex {
+              inherit version;
+              pkg = "ex_ast";
+              sha256 = "bd15f68cde5ec945b859bd67416f26cf5499f1aef9b067eb2163ed244c7e703a";
+            };
+
+            beamDeps = [
+              jason
+              sourceror
+            ];
+          };
+        in
+        drv;
+
       ex_aws =
         let
           version = "2.7.0";
@@ -3082,8 +3005,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "ex_confusables";
-              rev = "72826ede5b66ca0a1d1cdeb0c55085061a928ccb";
-              hash = "sha256-K57eAhRSwH/FNWNusikrGwGm3DZpdPoCC2d71xzap8g=";
+              rev = "20aae9dc53d825e75cc1b1e9b0bced0793056846";
+              hash = "sha256-p9rHKj7gXd9Uy5YQR3h831r+Z/Gdi/YkbiCK2X5hpKs=";
             };
           };
         in
@@ -3247,7 +3170,7 @@ let
 
       exla =
         let
-          version = "0.13.0";
+          version = "0.13.1";
           drv = buildMix {
             inherit version;
             name = "exla";
@@ -3256,7 +3179,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "exla";
-              sha256 = "781ec0231c4bbce87c1dc84cab4ae63ad763f03b2115e5d9b5481a97fbbe3ce5";
+              sha256 = "6249be89b4f9c9a544af4ca90353a5d4f1a63c6f1b84ab2e22327c9dc473fbf3";
             };
 
             beamDeps = [
@@ -3335,17 +3258,18 @@ let
             name = "faviconic";
             appConfigPath = ./config;
 
-            src = fetchHex {
-              inherit version;
-              pkg = "faviconic";
-              sha256 = "8ad360f59111744f11572a82c7d12b5c6ecff2a7c0661b75a1d50c2dc8c0269c";
+            src = fetchFromGitHub {
+              owner = "bonfire-networks";
+              repo = "faviconic";
+              rev = "e113ef1b07f5ec1987024a255bb99f01e2d3384b";
+              hash = "sha256-tszmrmFzjHCcEewMvK9RgBMPYFbSG0sNSz9NCOPZ1eU=";
             };
 
             beamDeps = [
-              floki
-              process_tree
               req
+              floki
               untangle
+              process_tree
             ];
           };
         in
@@ -3716,7 +3640,7 @@ let
 
       html_sanitize_ex =
         let
-          version = "1.5.2";
+          version = "1.5.4";
           drv = buildMix {
             inherit version;
             name = "html_sanitize_ex";
@@ -3725,7 +3649,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "html_sanitize_ex";
-              sha256 = "807dc922a7ce3c388dd888e22550e25600e10a4fcb4433c291240ea17b18d1ad";
+              sha256 = "354014f1a0b39bb2e0fd1005a3cab52fd7c4fd4b71a31ba8bef0fe2c55020364";
             };
 
             beamDeps = [
@@ -3808,22 +3732,24 @@ let
             name = "iconify_ex";
             appConfigPath = ./config;
 
-            src = fetchHex {
-              inherit version;
-              pkg = "iconify_ex";
-              sha256 = "5efa322d905d27c988d7d6ba24af63862045e856e09b134c4ba083c5e235e552";
+            src = fetchFromGitHub {
+              owner = "bonfire-networks";
+              repo = "iconify_ex";
+              rev = "9727d0b5e6fb76d345340030710e3fd091d4b169";
+              hash = "sha256-2wo5v5ya1LPBYzq7zWLsZE6VteZvteVMs4irH8Oregk=";
             };
 
             beamDeps = [
-              arrows
               emote
-              floki
               jason
-              phoenix_live_favicon
               phoenix_live_view
-              recase
               surface
+              phoenix_live_favicon
+              recase
+              arrows
               untangle
+              process_tree
+              floki
             ];
           };
         in
@@ -3847,7 +3773,7 @@ let
 
       igniter =
         let
-          version = "0.7.9";
+          version = "0.8.3";
           drv = buildMix {
             inherit version;
             name = "igniter";
@@ -3856,10 +3782,11 @@ let
             src = fetchHex {
               inherit version;
               pkg = "igniter";
-              sha256 = "123513d09f3af149db851aad8492b5b49f861d2c466a72031b2a0cbd9f45526f";
+              sha256 = "afc5e3848d885e680da5c3b65e5e7717555a08cd12305190ff2be76427af39ff";
             };
 
             beamDeps = [
+              ex_ast
               glob_ex
               jason
               owl
@@ -4032,7 +3959,7 @@ let
             name = "lazy_html";
             appConfigPath = ./config;
 
-            nativeBuildInputs = [
+            buildInputs = [
               lexbor
             ];
 
@@ -4100,7 +4027,7 @@ let
 
       lumis =
         let
-          version = "0.6.2";
+          version = "0.6.3";
           drv = buildMix {
             inherit version;
             name = "lumis";
@@ -4109,7 +4036,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "lumis";
-              sha256 = "c58c28580574fb080b1e9f68e889fa4d26df7553b57e171a78e8424fe7f2603b";
+              sha256 = "c0b3dd853f5d44a604202a732fe8c4d0575c4cca263d4e2b4a6f7794d00fab6e";
             };
 
             beamDeps = [
@@ -4377,7 +4304,7 @@ let
 
       mdex =
         let
-          version = "0.13.4";
+          version = "0.13.5";
           drv = buildMix {
             inherit version;
             name = "mdex";
@@ -4386,7 +4313,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "mdex";
-              sha256 = "915e579df919923c0685e6ea9851cf6e4a346d014795f03ce5a1a9c52455192b";
+              sha256 = "c57409fb6b34fbc58fbce0a6da670c9a4b5a2e94f86abdc56e9e213ed74620f2";
             };
 
             beamDeps = [
@@ -4403,7 +4330,7 @@ let
 
       mdex_native =
         let
-          version = "0.2.6";
+          version = "0.2.7";
           drv = buildMix {
             inherit version;
             name = "mdex_native";
@@ -4412,7 +4339,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "mdex_native";
-              sha256 = "eaaf2af27162c9879f5aef66344101dadf1898e71ea6ac9eb811c8d92d8e49ad";
+              sha256 = "05efa68775644ef6be6109f76c1f5f8778ff7e7ed9fe4a03541758158172bc77";
             };
 
             beamDeps = [
@@ -4512,7 +4439,7 @@ let
 
       mjml =
         let
-          version = "5.3.1";
+          version = "6.0.0";
           drv = buildMix {
             inherit version;
             name = "mjml";
@@ -4521,7 +4448,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "mjml";
-              sha256 = "e8878f1aabd162c21fc2ae588f6be015ed14dd98400ba9fc67d1dca1e6a10da5";
+              sha256 = "7bd24ddf52f84b99954cdd91044e183d114fbf4eccda53e97c3e099d5b3ac7ab";
             };
 
             beamDeps = [
@@ -4738,8 +4665,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "needle";
-              rev = "502c72ae628cf1e2458a3cbdb499ec6be048ce33";
-              hash = "sha256-dNOmbwhAUhvpmebgUVhiEYP9xCsLUZabO8mQRjMcckc=";
+              rev = "2aeb6613038a92cb97e139a44fb3937c7c9beace";
+              hash = "sha256-1Mj4s8tBh3q2j0fsZWGE9PtjrkKbGZ7zF6FFWPlgGeQ=";
             };
 
             beamDeps = [
@@ -4764,8 +4691,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "needle_uid";
-              rev = "ca0cd30a880fd5d2ef856763c1b8f1af603a7f06";
-              hash = "sha256-dn9XnodcI3BJAv46nUV1As/AKCAxXQ25DBRpHS8eXBk=";
+              rev = "12325d004950144cb910d3eb3a79152474f4abf0";
+              hash = "sha256-9iDUHcH5LUDACZHYnkDEbiPx8+VeY10iYw11jGgZKfI=";
             };
 
             beamDeps = [
@@ -4979,7 +4906,7 @@ let
 
       oban =
         let
-          version = "2.23.0";
+          version = "2.23.1";
           drv = buildMix {
             inherit version;
             name = "oban";
@@ -4988,7 +4915,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "oban";
-              sha256 = "8e5f0cec5abecce78dd08cb14dc5438db90ec3884987b44773ce76fe60dd3f81";
+              sha256 = "a9855b9f5d87e31de3e2f46731b163f372e329613892a56c5b2aacceb50ed508";
             };
 
             beamDeps = [
@@ -5004,7 +4931,7 @@ let
 
       oban_met =
         let
-          version = "1.2.0";
+          version = "1.3.0";
           drv = buildMix {
             inherit version;
             name = "oban_met";
@@ -5013,7 +4940,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "oban_met";
-              sha256 = "5c81fd33beeb172603cf83bea760298eeb8709d584fbe79ae2d07b09917d6110";
+              sha256 = "f5d29605a61f2fb57c3804bdd734e64a2a3a703fb0f9edf5a3af8485f618c6b1";
             };
 
             beamDeps = [
@@ -5353,7 +5280,7 @@ let
 
       phoenix =
         let
-          version = "1.8.9";
+          version = "1.8.13";
           drv = buildMix {
             inherit version;
             name = "phoenix";
@@ -5362,7 +5289,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "phoenix";
-              sha256 = "3477e2dd5a4f61820341169031bdfe21275f659923bea9c5c0ea2aa1c3fcc046";
+              sha256 = "ad14e24d10e5a52d5f80429053bbe3a5d124311a2868fceb0a01a2e859c44539";
             };
 
             beamDeps = [
@@ -5543,7 +5470,7 @@ let
 
       phoenix_live_view =
         let
-          version = "1.2.8";
+          version = "1.2.11";
           drv = buildMix {
             inherit version;
             name = "phoenix_live_view";
@@ -5552,7 +5479,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "phoenix_live_view";
-              sha256 = "b05ffe21f43c0ff219da62948b482c324aa5b8873e17b0c0cac58289a178af38";
+              sha256 = "c4087267cbd4dc4ed7ac36512a97830af8e9c857ca7cb22557f8640fc5f9d306";
             };
 
             beamDeps = [
@@ -5572,7 +5499,7 @@ let
 
       phoenix_pubsub =
         let
-          version = "2.2.0";
+          version = "2.3.0";
           drv = buildMix {
             inherit version;
             name = "phoenix_pubsub";
@@ -5581,7 +5508,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "phoenix_pubsub";
-              sha256 = "adc313a5bf7136039f63cfd9668fde73bba0765e0614cba80c06ac9460ff3e96";
+              sha256 = "eec7be6e9cf02e2551d389b558402d6c637cd3973796326e7ba4bb03c6b2e91d";
             };
           };
         in
@@ -5589,7 +5516,7 @@ let
 
       phoenix_seo =
         let
-          version = "0.2.1";
+          version = "0.3.1";
           drv = buildMix {
             inherit version;
             name = "phoenix_seo";
@@ -5598,7 +5525,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "phoenix_seo";
-              sha256 = "78fa241ed6f7a099ec015c77e18f314c7931ac73a95ccdca63ff9879738dc56e";
+              sha256 = "42dcd13b572951b1ece077f06ed73056bb45be06b1ee49ea9dc6042ba00d0759";
             };
 
             beamDeps = [
@@ -5850,7 +5777,7 @@ let
 
       postgrex =
         let
-          version = "0.22.3";
+          version = "0.22.4";
           drv = buildMix {
             inherit version;
             name = "postgrex";
@@ -5859,7 +5786,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "postgrex";
-              sha256 = "f018c13752b2b46e8d35d7e2d84c3276557cbfd880769109021a1d0ee36c1cfe";
+              sha256 = "4aae45a2d60e35b04eea2602440be152fae332901f1fc7a60fc7cb7f0f9a9c5a";
             };
 
             beamDeps = [
@@ -6009,7 +5936,7 @@ let
 
       req =
         let
-          version = "0.6.3";
+          version = "0.7.4";
           drv = buildMix {
             inherit version;
             name = "req";
@@ -6018,7 +5945,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "req";
-              sha256 = "e85b5c6c990e6c3f52bbba68e6f099118f2b8252825f96c7c3636b97a3de307d";
+              sha256 = "4b192d63253e8dcc6221ef992ea9ebef7d3555166e8423aa5b553e86bc3c69a2";
             };
 
             beamDeps = [
@@ -6117,7 +6044,7 @@ let
 
       sentry =
         let
-          version = "13.2.0";
+          version = "13.4.2";
           drv = buildMix {
             inherit version;
             name = "sentry";
@@ -6126,13 +6053,12 @@ let
             src = fetchHex {
               inherit version;
               pkg = "sentry";
-              sha256 = "f3397760ba0f0a2d8abb969c3e9f95e909839f7c45957249ee229c0e9738a3b4";
+              sha256 = "a465024da0f7c3e3277aba2ee260b4d77a6093fde44649ea32a3c61a8c53cdb9";
             };
 
             beamDeps = [
               finch
               hackney
-              igniter
               jason
               nimble_options
               nimble_ownership
@@ -6397,7 +6323,7 @@ let
 
       swoosh =
         let
-          version = "1.26.3";
+          version = "1.27.0";
           drv = buildMix {
             inherit version;
             name = "swoosh";
@@ -6406,7 +6332,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "swoosh";
-              sha256 = "c7683d070fe8f8aa9d174e61b01f2d527be73cd8ac40037b7109184941eb569f";
+              sha256 = "5da7d3b11de5d61327275ed599cb311942ea6e23cdbb411981f46ee150cddf76";
             };
 
             beamDeps = [
@@ -6507,7 +6433,7 @@ let
 
       tesla =
         let
-          version = "1.20.0";
+          version = "1.21.0";
           drv = buildMix {
             inherit version;
             name = "tesla";
@@ -6516,7 +6442,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "tesla";
-              sha256 = "3ecb41cb458772332752c3acdfe983e23abb991f5a43cfd69a64e9ea3f4b0061";
+              sha256 = "1a0b8c9a7c3676beafd33db5e13f5e486af936c1a9a9f56b037e7861d916d333";
             };
 
             beamDeps = [
@@ -6649,7 +6575,7 @@ let
 
       tls_certificate_check =
         let
-          version = "1.33.0";
+          version = "1.34.0";
           drv = buildRebar3 {
             inherit version;
             name = "tls_certificate_check";
@@ -6657,7 +6583,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "tls_certificate_check";
-              sha256 = "cab9a7439e2dbfe91b38104f2d8a4b6d61dbc4d3a5ad59ac364713a88c6cfd9b";
+              sha256 = "c064f98d89d8019d9498227aa74b3e4115d30ffff5c288cdc3d11b6eabe44f80";
             };
 
             beamDeps = [
@@ -6788,8 +6714,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "unfurl";
-              rev = "eb6991fbcd262b286aa73394cc1fbd008721d096";
-              hash = "sha256-mRDhKdI5yaz1E2apJhqOCe5DVI/Y+yUcZ10e5cQ7rWE=";
+              rev = "a074662f61e00168de652563eaa82aaebbb30807";
+              hash = "sha256-qNGiS+1WdI52WKsyoEWuxEXmTGkiB1F7glSJSXbgrQE=";
             };
 
             beamDeps = [
@@ -7023,8 +6949,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "untangle";
-              rev = "8a292f67995b4080e29fdfe56e131bf2ef970b9a";
-              hash = "sha256-1CQMgnLxvPEVMdfyQSkzg+pTUYvQ1aiCycjSQLnqT2E=";
+              rev = "82243cb5d7c46bfc14790b3eeda94fbcf3cfad70";
+              hash = "sha256-Dcogmx8oq/3caVmtBIdQsvjXlV2F7qNYPjT4ryOfSNM=";
             };
 
             beamDeps = [
@@ -7037,7 +6963,7 @@ let
 
       unzip =
         let
-          version = "0.13.0";
+          version = "0.12.0";
           drv = buildMix {
             inherit version;
             name = "unzip";
@@ -7046,7 +6972,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "unzip";
-              sha256 = "4bcb9892ecbf2042606b43ab685a1bffe03c14003e6246f5453db2c829237fd9";
+              sha256 = "95655b72db368e5a84951f0bed586ac053b55ee3815fd96062fce10ce4fc998d";
             };
           };
         in
@@ -7082,6 +7008,9 @@ let
 
             nativeBuildInputs = [
               pkg-config
+            ];
+
+            buildInputs = [
               vips
             ];
 
diff --git a/pkgs/by-name/bo/bonfire/extensions/ember/deps/bonfire_editor_milkdown/missingHashes.json b/pkgs/by-name/bo/bonfire/extensions/ember/deps/bonfire_editor_milkdown/missingHashes.json
index 99beb3c501ba..bae73ca2b04d 100644
--- a/pkgs/by-name/bo/bonfire/extensions/ember/deps/bonfire_editor_milkdown/missingHashes.json
+++ b/pkgs/by-name/bo/bonfire/extensions/ember/deps/bonfire_editor_milkdown/missingHashes.json
@@ -1,6 +1,29 @@
 {
+  "@esbuild/aix-ppc64@npm:0.19.12": "0740fd9160dffa94e55cd58d2f9faf4624a2be68d2696376d5c60cfced508809275eac76315796a1aef8daf3b0975b0df0f2d94de10c14c3f40087b7c6eeb047",
+  "@esbuild/android-arm64@npm:0.19.12": "29d94e32a47af3ae1cc7c0364b00b3145db0b16539bd8d30356bb3a8769499867a7a3f1bc070f10a63cdb33c29752a43f3e4d4594a316e7d179e82bf12edf47c",
   "@esbuild/android-arm@npm:0.15.18": "5547a5477fc9e2239fff37e7d41eec59473fb912a9d01a2ebfebec18ec820c9ce1a0445866fda06d7f285e8d0bcdde974ffb1affbca8cb2b5a2d8b952a424a4c",
+  "@esbuild/android-arm@npm:0.19.12": "f6784506ff94332d1332536cfcabe54dacb6ddc0ce285cdc3d00bb30a71c5dc57b81e3552354c59fe992d6dbc0f66eb8040d18cba76d44ee9cd7b7ed2a3feece",
+  "@esbuild/android-x64@npm:0.19.12": "6253d60665402e38a080c101651c6e1617002b7aa53ed7a81f33d89fd5f99f37f11757bdd534faa3bf115dacf4723412a7cda532abdf0458bb478340772ba8d1",
+  "@esbuild/darwin-arm64@npm:0.19.12": "d934b758e8d6f7c69660f699a627963742a79dd5a917855c878700cc70eda3e629461e1fc69f8bb7242c15ec84f015e40f6877acd599604b784190514de4717f",
+  "@esbuild/darwin-x64@npm:0.19.12": "a436c4b3037a6a68c2b11fe487057c2cd4579363d94562d026a6d1a58eaf019c6ea94ba109e0b0a0597526fb6d2244d261fb7e6a18648f375ec90898b8bc14d6",
+  "@esbuild/freebsd-arm64@npm:0.19.12": "527060fd8bc2c9771d861a9a62935605e190dc17f454408fd87afc7d2fafe2a35cbca5cb171aaeab28cce187a21e5e2bfd607014e229360a8b4fa32438393203",
+  "@esbuild/freebsd-x64@npm:0.19.12": "b4d54892b0eec50f259fa6ab5527a5b4e48e1c68351d2c8febf60835bb5ac957564d2ab2ddf16ee66335b58a69ec367f48b125fb9646f8a39a11e1248c579501",
+  "@esbuild/linux-arm64@npm:0.19.12": "23dd17cd5b3f3d64726baa5632bd8079059ebf8419e3f9e82d900f8c781a7788980f6e6d1a604c1d84bd539f555227559f4916d52e2447a30f5886bbf1ed486c",
+  "@esbuild/linux-arm@npm:0.19.12": "76b9b411ba41320d57632347d1a09db7e745aec425db2cffe1c6467928c8d67bc122b544aa7fcbdca74a32262bfe0d48aa479931f6943bd84434389fada189a0",
+  "@esbuild/linux-ia32@npm:0.19.12": "be7a5294d9387fe09e154c5c771761291ce2278c2e04d36396f737736d185ab4a23d97830afaec67bb593549745ba9e240ac86b0ad4c0e0044e553c408105aed",
   "@esbuild/linux-loong64@npm:0.15.18": "e35a9691366a29973d32207ddb1835ff9559404fa77d8fda95bf1d8c685ce45197af2273c0632d12e1139ab54fb4bc77d1d61c030efd95b4ff06334ef7219de0",
+  "@esbuild/linux-loong64@npm:0.19.12": "964386dd94bdd05383e6a8223a6af222a113bef78e4c8f7a77684c9c2e56c30d876c502ce4d28b4d91d21c402cdd491eb1e62bb72448c7077276c4714b299263",
+  "@esbuild/linux-mips64el@npm:0.19.12": "5608d554f1db3311315eb29780e312e66d106d41ad53fb3458e201fbbddda198836fc4ca04314f7ae4e61462214c92494928804abab0759a384adff773da40d0",
+  "@esbuild/linux-ppc64@npm:0.19.12": "7523a8c6b4b46324698b6aecfc661b369326099ebf72a36562ce69d8a6e2158cbe1d9af6d2588f130000c49875b719910df4b426885fcbac1065af590c1cd985",
+  "@esbuild/linux-riscv64@npm:0.19.12": "da7aedccce7377c1991a3bfce3767a41c2bd688a361ff5df9a16b56874d1bd198c4fa70ca15bd7234497ea5ff9a44ddbbece95733a1dbd9f43918b4bf27fb76c",
+  "@esbuild/linux-s390x@npm:0.19.12": "5f55ca2284c1cd1034a0bdf1ded7d38f43539f028fd58ec157f36fd89701f5fd0d0d45514b82c4199e3bd16049635a3a16c96a694f5a8d9c8a40429ad3e2172e",
+  "@esbuild/linux-x64@npm:0.19.12": "401ff8f1d6d5ae6ebdd0d8e24cef86ba1c3adc4fac2014033c8e690331495cb57922e31cdaa96619e2b190a5bfc88ae8b90b1cd3a59952969a29da418bda58b1",
+  "@esbuild/netbsd-x64@npm:0.19.12": "0e4b3ae706cb82356e20862ec0066e9eb61bc7f7bf3cc09da27a72fa5790a59f5256f4e2cd255aac6023a37036c8ad805d51498dbd56fe7d913711858d3c8ebc",
+  "@esbuild/openbsd-x64@npm:0.19.12": "f55049053a978c178bf1d7f4857af395afa9b7708410707eef8149f42adc3ed6d72088419cc17f75f1b7be4991ad28007fe298be84f95ca4e02d28bac1b518c7",
+  "@esbuild/sunos-x64@npm:0.19.12": "da944741c1d6c8d814633445f068b27cdff337f309513982125f633d7365154ba6073719ba4389e471479886841d0152f37426f5bd890b7a8c33b89b7f775c82",
+  "@esbuild/win32-arm64@npm:0.19.12": "c9e6922908588569a8cf396ab0c5230cd1634db77039cb635d83eb825eba64a4ac3e19f28917185495d9d7b043161bfbd4cd49eb7d3592b88cf4594d9d628d08",
+  "@esbuild/win32-ia32@npm:0.19.12": "71487cca9ac6cce6bf214be36e5c6aa1eaac49a2bcd538fafb6168fecbbe2624edf2a057be531b5393c4e2672b24bd316a872cc081df1d9c06e3a12704662675",
+  "@esbuild/win32-x64@npm:0.19.12": "33341d6ae7d0682fb679170c91efa3933fc58dfe3d2f95c19b9856db55af6c8af4785f3669f3de34907ab222b2a6a201a8557213bd37dcc8406593e9eddbaa3c",
   "esbuild-android-64@npm:0.15.18": "f5fc62d6a7181542425ec792f68ae4f456e7a4addae1f10cdd84b370b8636f0af126edda898b0b491135f4363bdabc08fbfa3444082a0c15fbcebccc7b8f8c5c",
   "esbuild-android-arm64@npm:0.15.18": "a7f8c9e0547ea4aa046f14e102373a6e595ff99fd76113012504fcf218cbcf23ed36c8b64cdf59db68028107090b02873acdf77ec1bbe15749124fa2c8a5fed8",
   "esbuild-darwin-64@npm:0.15.18": "517259f5a498085b42f8d3e59fd3b6bf4802b947f771bb353b26e5170a2133cd2d0aa803ea1db1a31552fb83cf6740fd30ccc8e2409a8fb067f2d3fe7191c796",
diff --git a/pkgs/by-name/bo/bonfire/extensions/ember/deps/bonfire_editor_milkdown/yarnBerryOfflineCache.hash b/pkgs/by-name/bo/bonfire/extensions/ember/deps/bonfire_editor_milkdown/yarnBerryOfflineCache.hash
index e3b57a327f9a..fa9b5555fc55 100644
--- a/pkgs/by-name/bo/bonfire/extensions/ember/deps/bonfire_editor_milkdown/yarnBerryOfflineCache.hash
+++ b/pkgs/by-name/bo/bonfire/extensions/ember/deps/bonfire_editor_milkdown/yarnBerryOfflineCache.hash
@@ -1 +1 @@
-sha256-F+wiTeoWo5KoLXAV7Mk7VId/hT6HJwXayij4Nx3yNW4=
\ No newline at end of file
+sha256-uDyIwuE9H4SiON2XXTsyH2P3HFpizgtDrACeJhIpzuo=
\ No newline at end of file
diff --git a/pkgs/by-name/bo/bonfire/extensions/ember/deps/bonfire_ui_common/yarnBerryOfflineCache.hash b/pkgs/by-name/bo/bonfire/extensions/ember/deps/bonfire_ui_common/yarnBerryOfflineCache.hash
index 6e68b131b33b..fe9532bba5c7 100644
--- a/pkgs/by-name/bo/bonfire/extensions/ember/deps/bonfire_ui_common/yarnBerryOfflineCache.hash
+++ b/pkgs/by-name/bo/bonfire/extensions/ember/deps/bonfire_ui_common/yarnBerryOfflineCache.hash
@@ -1 +1 @@
-sha256-2hkAw8cl93uo2qmPIV6RbGNsMm05lkO39mivfaHvBLo=
\ No newline at end of file
+sha256-gwveWVdsdv7FErVMxz7vRbsYHGU3aFMY7bfXuYVpMy8=
\ No newline at end of file
diff --git a/pkgs/by-name/bo/bonfire/extensions/ember/deps/iconify_ex/missingHashes.json b/pkgs/by-name/bo/bonfire/extensions/ember/deps/iconify_ex/missingHashes.json
new file mode 100644
index 000000000000..0967ef424bce
--- /dev/null
+++ b/pkgs/by-name/bo/bonfire/extensions/ember/deps/iconify_ex/missingHashes.json
@@ -0,0 +1 @@
+{}
diff --git a/pkgs/by-name/bo/bonfire/extensions/ember/deps/iconify_ex/yarnBerryOfflineCache.hash b/pkgs/by-name/bo/bonfire/extensions/ember/deps/iconify_ex/yarnBerryOfflineCache.hash
new file mode 100644
index 000000000000..94d273341420
--- /dev/null
+++ b/pkgs/by-name/bo/bonfire/extensions/ember/deps/iconify_ex/yarnBerryOfflineCache.hash
@@ -0,0 +1 @@
+sha256-AbDAbsRA6xgZf9Q/mVLKdwpJGhHefeNuoQ45bmL/K7M=
\ No newline at end of file
diff --git a/pkgs/by-name/bo/bonfire/extensions/ember/deps/lumis/Cargo.lock b/pkgs/by-name/bo/bonfire/extensions/ember/deps/lumis/Cargo.lock
index 107d10592698..775054ecd720 100644
--- a/pkgs/by-name/bo/bonfire/extensions/ember/deps/lumis/Cargo.lock
+++ b/pkgs/by-name/bo/bonfire/extensions/ember/deps/lumis/Cargo.lock
@@ -19,15 +19,15 @@ checksum = "330a5ed07fa54e4702c9d6c4174f74427fc0ef6e214bbd677ae50a5099946470"
 
 [[package]]
 name = "bitflags"
-version = "2.13.1"
+version = "2.13.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b588b76d00fde79687d7646a9b5bdf3cc0f655e0bbd080335a95d7e96f3587da"
+checksum = "3ded4057c258ba199e2d26386d3af3780957ecaee6c4ef4041c6b4b8b97c0b06"
 
 [[package]]
 name = "borsh"
-version = "1.8.0"
+version = "1.8.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a88b7ea17d208c4193f2c1e6de3c35fe71f98c96982d5ced308bdcc749ff6e1f"
+checksum = "553c5d846a6ba5150c65e3b1b8ec073bcf1abc20f9b7220de384a4443ea4e20a"
 dependencies = [
  "bytes",
  "cfg_aliases",
@@ -73,9 +73,9 @@ dependencies = [
 
 [[package]]
 name = "crossbeam-deque"
-version = "0.8.7"
+version = "0.8.8"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "5181e0de7b61eb03a81e347d6dd8797bae9da5146707b51077e2d71a54ec0ceb"
+checksum = "622f3fc73690be383c7214310406f28a90e6edeadc3cea882f9d71e495b9711a"
 dependencies = [
  "crossbeam-epoch",
  "crossbeam-utils",
@@ -83,18 +83,18 @@ dependencies = [
 
 [[package]]
 name = "crossbeam-epoch"
-version = "0.9.20"
+version = "0.9.21"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "2d6914041f254d6e9176c01941b21115dcfb7089e55135a35411081bd106ef3f"
+checksum = "dc74980687109a3b14c72fd458107bf0baa1da1a1a805e178d15501ba9b86d9d"
 dependencies = [
  "crossbeam-utils",
 ]
 
 [[package]]
 name = "crossbeam-utils"
-version = "0.8.22"
+version = "0.8.23"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "61803da095bee82a81bb1a452ecc25d3b2f1416d1897eb86430c6159ef717c17"
+checksum = "a31eee39dddec8330830986fcd7625edb5a24ec90ea038215273bbc3adb08ac6"
 
 [[package]]
 name = "darling"
@@ -164,9 +164,9 @@ dependencies = [
 
 [[package]]
 name = "either"
-version = "1.17.0"
+version = "1.18.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9e5e8f6c15a24b9a3ee5efec809ccd006d3b30e8b3bb63c39af737c7f87daa1d"
+checksum = "252afb9ae5eaa683babdc6a068b3f5726eb19e05070c731f9b2a23a7c3e8ed34"
 
 [[package]]
 name = "equivalent"
@@ -176,9 +176,9 @@ checksum = "877a4ace8713b0bcf2a4e7eec82529c029f1d0619886d18145fea96c3ffe5c0f"
 
 [[package]]
 name = "find-msvc-tools"
-version = "0.1.9"
+version = "0.1.12"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "5baebc0774151f905a1a2cc41989300b1e6fbb29aff0ceffa1064fdd3088d582"
+checksum = "3e0f1c7c3a72c66fd80abe965175f7523475c0489a87d3ff9d6e8c87d87a9d2d"
 
 [[package]]
 name = "fnv"
@@ -212,9 +212,9 @@ checksum = "b9e0384b61958566e926dc50660321d12159025e767c18e043daf26b70104c39"
 
 [[package]]
 name = "indexmap"
-version = "2.14.0"
+version = "2.14.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d466e9454f08e4a911e14806c24e16fba1b4c121d1ea474396f396069cf949d9"
+checksum = "cc4e190f5d26ca7051642629da2c52fc03bde85a03197c99408dcd291734c855"
 dependencies = [
  "equivalent",
  "hashbrown",
@@ -274,7 +274,7 @@ dependencies = [
  "lumis-build",
  "lumis-core",
  "lumis-wasm-runtime",
- "prettyplease",
+ "prettyplease 0.2.37",
  "proc-macro2",
  "quote",
  "rayon",
@@ -367,26 +367,27 @@ dependencies = [
 
 [[package]]
 name = "lumis-build"
-version = "1.0.0"
+version = "1.1.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b53f577698ec4ecb8d23b052ce0a6701ae4fc8cd315417bb77ec045c01f00caa"
+checksum = "c2d43a6d891318b3540680d68c91635b8064c6b3879200ef40a8e8adb099ff0c"
 
 [[package]]
 name = "lumis-core"
-version = "2.3.0"
+version = "2.5.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "3ee88e1d6f9d2c10259903639c783045ad4c69e0e581171b5ce7771832366f8a"
+checksum = "b86aa67672256aa5dc91681d78f98b52dd3af7daae28c631673e98db8440596d"
 dependencies = [
  "derive_builder",
  "glob",
- "prettyplease",
+ "prettyplease 0.3.0",
  "proc-macro2",
  "quote",
  "regex",
  "serde",
  "serde_json",
- "syn 2.0.119",
+ "syn 3.0.5",
  "toml",
+ "typed-path",
  "v_htmlescape",
 ]
 
@@ -459,9 +460,9 @@ dependencies = [
 
 [[package]]
 name = "pkg-config"
-version = "0.3.33"
+version = "0.3.34"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "19f132c84eca552bf34cab8ec81f1c1dcc229b811638f9d283dceabe58c5569e"
+checksum = "f6b464fbc74e149a392436b17d523f769e057cb6877f6a5c4618bc6f11800548"
 
 [[package]]
 name = "prettyplease"
@@ -473,6 +474,16 @@ dependencies = [
  "syn 2.0.119",
 ]
 
+[[package]]
+name = "prettyplease"
+version = "0.3.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "2bfe0f4c752e450fc2faf62654f1c134747922825d5b04ca717b8874f41a40c0"
+dependencies = [
+ "proc-macro2",
+ "syn 3.0.5",
+]
+
 [[package]]
 name = "proc-macro2"
 version = "1.0.107"
@@ -620,7 +631,7 @@ checksum = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn 3.0.3",
+ "syn 3.0.5",
 ]
 
 [[package]]
@@ -654,9 +665,9 @@ checksum = "f8fadd59c855ef2080decdef8ff161eb6661b86933c9d82e5ba29dc602a55aba"
 
 [[package]]
 name = "smallvec"
-version = "1.15.2"
+version = "1.16.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "8ed6a63f02c8539c91a8685a86f4099661ba3da017932f6ebbea6de3f0fa7c90"
+checksum = "ba467056f1b547ed52077911161fc86985becbc60e8e1857c8a144dab0def891"
 
 [[package]]
 name = "smol_str"
@@ -693,9 +704,9 @@ dependencies = [
 
 [[package]]
 name = "syn"
-version = "3.0.3"
+version = "3.0.5"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "53e9bae58849f64dfa4f5d5ae372c8341f7305f82a3868709269343628b659a3"
+checksum = "12df2e0110f65b775f769bb17ef989067a1d931b2eb822bd4346631eeada89f9"
 dependencies = [
  "proc-macro2",
  "quote",
@@ -713,29 +724,29 @@ dependencies = [
 
 [[package]]
 name = "thiserror"
-version = "2.0.19"
+version = "2.0.20"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "09a43598840e33d5b0331f38c5e30d13bb11c11210a4b58f0d9b18a5a5eefcd9"
+checksum = "ec86235f5fcc2a73650310756d2ac5b138a5780bbbdfae3eeccec992c435ba4f"
 dependencies = [
  "thiserror-impl",
 ]
 
 [[package]]
 name = "thiserror-impl"
-version = "2.0.19"
+version = "2.0.20"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "43cbfe0cf76104d42a574802844187e84a305e531ed54455f11fbde0f10541cd"
+checksum = "bc04cd3e1236dd4a98afca4569f2deb3f120e5422a4023be2cb683f8486292af"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn 3.0.3",
+ "syn 3.0.5",
 ]
 
 [[package]]
 name = "toml"
-version = "1.1.4+spec-1.1.0"
+version = "1.1.6+spec-1.1.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "3aace63f4bbcdfc2c965b059de67119c89c4017a70d633be6c104910f67056f5"
+checksum = "920602543f0911ab71da12c50d59701da54c196d1a2bf5cb4b75667f137a406a"
 dependencies = [
  "indexmap",
  "serde_core",
@@ -772,9 +783,9 @@ checksum = "7d56353a2a665ad0f41a421187180aab746c8c325620617ad883a99a1cbe66d2"
 
 [[package]]
 name = "tree-sitter"
-version = "0.26.11"
+version = "0.26.13"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "af1c71c1c4cc0920b20d6b0f6572e7682cd07a6a2faec71067a31fa394c586df"
+checksum = "17ebdd3a5a7e28a1890b876fdbd0c3c0fe0a6336cffaa104f11b9f720c9daa29"
 dependencies = [
  "cc",
  "regex",
@@ -866,9 +877,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-cmake"
-version = "0.7.4"
+version = "0.7.5"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "164e0c4f4236ec5ceff14824a5528615cf462e100467e49826442ff57d327061"
+checksum = "d22893fac54133fdb93497efc45713d53a96d93b035288c7a8ab0c2af77c0ddd"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -996,9 +1007,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-fsharp"
-version = "0.3.11"
+version = "0.3.12"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b069005841682d258b95e9ee8cb0c0a0f16b77318ff56000504169c80690c67b"
+checksum = "87affbae0d85926cebaa1abb18660904540708ab2c9ed7547f4809e6188125db"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -1146,9 +1157,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-language"
-version = "0.1.7"
+version = "0.1.8"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "009994f150cc0cd50ff54917d5bc8bffe8cad10ca10d81c34da2ec421ae61782"
+checksum = "ca0d1bf6fdd806e43ae5198f82f527056d359def39e54e67a0f478ac09dac081"
 
 [[package]]
 name = "tree-sitter-llvm"
@@ -1182,9 +1193,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-matlab"
-version = "1.3.0"
+version = "1.3.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "8e8d8831a78547f54860dd8467166b1ab0c466d03d43c4bb447af55c024281f7"
+checksum = "97962a0daf32492453fbea1984d34c4d8460b66b95c6c04feecc4cbf1b00a984"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -1362,9 +1373,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-scala"
-version = "0.26.0"
+version = "0.26.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "de5a4a7ff23a55474ce6a741d52aaeca7a82fe9421bb982b86e98c6ac8629397"
+checksum = "24e0ab4505990bfe30051761d40a7bf4033ce5a81c9eda9e20e987a5cdc84826"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -1422,9 +1433,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-systemverilog"
-version = "0.4.0"
+version = "0.4.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "cc40d99fa6fb0a24b9eb62082b5667d40359b5da175d17d44052b3b1bf9dcca9"
+checksum = "7d9f02d7fd20691acb5edf44a782f0b9fa278d9987befb1ae597c768707b95e6"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -1510,6 +1521,12 @@ dependencies = [
  "tree-sitter-language",
 ]
 
+[[package]]
+name = "typed-path"
+version = "0.12.3"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "8e28f89b80c87b8fb0cf04ab448d5dd0dd0ade2f8891bae878de66a75a28600e"
+
 [[package]]
 name = "unicode-ident"
 version = "1.0.24"
diff --git a/pkgs/by-name/bo/bonfire/extensions/ember/deps/mdex_native/Cargo.lock b/pkgs/by-name/bo/bonfire/extensions/ember/deps/mdex_native/Cargo.lock
index 25eb529e386d..decf7e3c7a7d 100644
--- a/pkgs/by-name/bo/bonfire/extensions/ember/deps/mdex_native/Cargo.lock
+++ b/pkgs/by-name/bo/bonfire/extensions/ember/deps/mdex_native/Cargo.lock
@@ -25,9 +25,9 @@ checksum = "683d7910e743518b0e34f1186f92494becacb047c7b6bf616c96772180fef923"
 
 [[package]]
 name = "ammonia"
-version = "4.1.3"
+version = "4.1.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "68b9d3370580a12f4b7a10fdcc18b28942c083ba570e3d954fe59d10951b85a2"
+checksum = "dc6d763210e2eb7670d1a5183a08bebefa3f97db2a738a684f2ce00bd49f681d"
 dependencies = [
  "cssparser 0.37.0",
  "html5ever",
@@ -218,7 +218,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "13b588ba4ac1a99f7f2964d24b3d896ddc6bf847ee3855dbd4366f058cfcd331"
 dependencies = [
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -242,7 +242,7 @@ dependencies = [
  "proc-macro2",
  "quote",
  "strsim",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -253,7 +253,7 @@ checksum = "fc34b93ccb385b40dc71c6fceac4b2ad23662c7eeb248cf10d529b7e055b6ead"
 dependencies = [
  "darling_core",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -280,7 +280,7 @@ dependencies = [
  "darling",
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -290,7 +290,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "ab63b0e2bf4d5928aff72e83a7dace85d7bba5fe12dcc3c5a572d78caffd3f3c"
 dependencies = [
  "derive_builder_core",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -311,7 +311,7 @@ dependencies = [
  "proc-macro2",
  "quote",
  "rustc_version",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -328,7 +328,7 @@ checksum = "1ac70aa55017e108007fbaf5aa0f54b021c98f92ff8af59d42eda9da96e3dd4f"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -660,9 +660,9 @@ checksum = "0ceec5bc11778974d1bcb055b18002eba7f4b3518b6a0081b3af5f21666da9ad"
 
 [[package]]
 name = "lol_html"
-version = "3.0.0"
+version = "3.0.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "2ae574a677ef0443a0bd3c291f0cab9d1e61a3ad85a1515e3cfc0bc720d5a48e"
+checksum = "5adbb62638edf7e6bc88835cd3ea388bdd53382af42045da0e414ea78aa0c91a"
 dependencies = [
  "bitflags",
  "cfg-if",
@@ -679,9 +679,9 @@ dependencies = [
 
 [[package]]
 name = "lumis"
-version = "0.12.0"
+version = "0.12.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "dc523e370941fcff714f21a5fc629dc464b3a38c37b2568d7d4e61f1debcf44f"
+checksum = "fa35aa3a0ebd0186f7cfb30e6b83b2756cef4641ab92ea9d3ba48fd9598b3870"
 dependencies = [
  "anyhow",
  "cc",
@@ -690,6 +690,7 @@ dependencies = [
  "glob",
  "lumis-build",
  "lumis-core",
+ "lumis-wasm-runtime",
  "prettyplease",
  "proc-macro2",
  "quote",
@@ -699,7 +700,7 @@ dependencies = [
  "serde_json",
  "smol_str",
  "streaming-iterator",
- "syn",
+ "syn 2.0.118",
  "termcolor",
  "thiserror",
  "toml",
@@ -730,10 +731,8 @@ dependencies = [
  "tree-sitter-glsl",
  "tree-sitter-go",
  "tree-sitter-graphql",
- "tree-sitter-haskell",
  "tree-sitter-hcl",
  "tree-sitter-heex",
- "tree-sitter-highlight",
  "tree-sitter-html",
  "tree-sitter-ini",
  "tree-sitter-java",
@@ -791,9 +790,9 @@ checksum = "b53f577698ec4ecb8d23b052ce0a6701ae4fc8cd315417bb77ec045c01f00caa"
 
 [[package]]
 name = "lumis-core"
-version = "2.2.0"
+version = "2.3.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "524e8a66d6c1bbfb30b28d8c39c13883c91b1376b3c751fc2330f5da37646df2"
+checksum = "3ee88e1d6f9d2c10259903639c783045ad4c69e0e581171b5ce7771832366f8a"
 dependencies = [
  "derive_builder",
  "glob",
@@ -803,11 +802,22 @@ dependencies = [
  "regex",
  "serde",
  "serde_json",
- "syn",
+ "syn 2.0.118",
  "toml",
  "v_htmlescape",
 ]
 
+[[package]]
+name = "lumis-wasm-runtime"
+version = "0.1.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "dd8985a86bf502f1828df2da60eac7d3887ce7129b0d5fd33ff4ab4d3a28be9d"
+dependencies = [
+ "streaming-iterator",
+ "thiserror",
+ "tree-sitter",
+]
+
 [[package]]
 name = "lzma-sys"
 version = "0.1.20"
@@ -1008,7 +1018,7 @@ dependencies = [
  "phf_shared 0.13.1",
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1021,7 +1031,7 @@ dependencies = [
  "phf_shared 0.14.0",
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1099,7 +1109,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "479ca8adacdd7ce8f1fb39ce9ecccbfe93a3f1344b3d0d97f20bc0196208f62b"
 dependencies = [
  "proc-macro2",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1231,7 +1241,7 @@ dependencies = [
  "inventory",
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1282,9 +1292,9 @@ checksum = "8a7852d02fc848982e0c167ef163aaff9cd91dc640ba85e263cb1ce46fae51cd"
 
 [[package]]
 name = "serde"
-version = "1.0.228"
+version = "1.0.229"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9a8e94ea7f378bd32cbbd37198a4a91436180c5bb472411e48b5ec2e2124ae9e"
+checksum = "4148590afebada386688f18773da617792bf2ef03ffc1e4cbd2b1d45b023e0ba"
 dependencies = [
  "serde_core",
  "serde_derive",
@@ -1292,22 +1302,22 @@ dependencies = [
 
 [[package]]
 name = "serde_core"
-version = "1.0.228"
+version = "1.0.229"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "41d385c7d4ca58e59fc732af25c3983b67ac852c1a25000afe1175de458b67ad"
+checksum = "67dca2c9c51e58a4791a4b1ed58308b39c64224d349a935ab5039aa360942a48"
 dependencies = [
  "serde_derive",
 ]
 
 [[package]]
 name = "serde_derive"
-version = "1.0.228"
+version = "1.0.229"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d540f220d3187173da220f885ab66608367b6574e925011a9353e4badda91d79"
+checksum = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 3.0.3",
 ]
 
 [[package]]
@@ -1429,6 +1439,17 @@ dependencies = [
  "unicode-ident",
 ]
 
+[[package]]
+name = "syn"
+version = "3.0.3"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "53e9bae58849f64dfa4f5d5ae372c8341f7305f82a3868709269343628b659a3"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "unicode-ident",
+]
+
 [[package]]
 name = "synstructure"
 version = "0.13.2"
@@ -1437,7 +1458,7 @@ checksum = "728a70f3dbaf5bab7f0c4b1ac8d7ae5ea60a4b5549c8a5914361c99147a709d2"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1497,7 +1518,7 @@ checksum = "ebc4ee7f67670e9b64d05fa4253e753e016c6c95ff35b89b7941d6b856dec1d5"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1680,9 +1701,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-clojure-orchard"
-version = "0.2.5"
+version = "0.2.8"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "c3e2db28a1ab22649790656936325bdc69e992c38006258694ea39a7620e784d"
+checksum = "67b854ba5935d62a713280b867c09cae08c6ad2286895734b5550ed02122d8fd"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -1868,16 +1889,6 @@ dependencies = [
  "tree-sitter-language",
 ]
 
-[[package]]
-name = "tree-sitter-haskell"
-version = "0.23.1"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "977c51e504548cba13fc27cb5a2edab2124cf6716a1934915d07ab99523b05a4"
-dependencies = [
- "cc",
- "tree-sitter-language",
-]
-
 [[package]]
 name = "tree-sitter-hcl"
 version = "1.1.0"
@@ -1898,18 +1909,6 @@ dependencies = [
  "tree-sitter-language",
 ]
 
-[[package]]
-name = "tree-sitter-highlight"
-version = "0.26.10"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "51d5c68e5dba9c2818166330961143812b22a286e51a107a0733766b50dfc87d"
-dependencies = [
- "regex",
- "streaming-iterator",
- "thiserror",
- "tree-sitter",
-]
-
 [[package]]
 name = "tree-sitter-html"
 version = "0.23.2"
@@ -2138,9 +2137,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-qmljs"
-version = "0.3.0"
+version = "0.3.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "67445ea937cd7eadaf2f628e2e7dd234374586cc31b4d1d63dbb5f5e7f9d9b62"
+checksum = "e6ed3a7040df54fed1183801ad482139622bf9b9ec1c5f7ee36c5ece25806c58"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -2268,9 +2267,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-systemverilog"
-version = "0.3.1"
+version = "0.4.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "48b2c568cff66b5c773aa1b5b1ce1a71cb763c2a79bbd94bb2cac9db57f39741"
+checksum = "cc40d99fa6fb0a24b9eb62082b5667d40359b5da175d17d44052b3b1bf9dcca9"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -2522,7 +2521,7 @@ checksum = "de844c262c8848816172cef550288e7dc6c7b7814b4ee56b3e1553f275f1858e"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
  "synstructure",
 ]
 
@@ -2543,7 +2542,7 @@ checksum = "11532158c46691caf0f2593ea8358fed6bbf68a0315e80aae9bd41fbade684a1"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
  "synstructure",
 ]
 
@@ -2577,7 +2576,7 @@ checksum = "625dc425cab0dca6dc3c3319506e6593dcb08a9f387ea3b284dbd52a92c40555"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
diff --git a/pkgs/by-name/bo/bonfire/extensions/ember/deps/mjml/Cargo.lock b/pkgs/by-name/bo/bonfire/extensions/ember/deps/mjml/Cargo.lock
index 37bd01beb63b..4058a5033b3a 100644
--- a/pkgs/by-name/bo/bonfire/extensions/ember/deps/mjml/Cargo.lock
+++ b/pkgs/by-name/bo/bonfire/extensions/ember/deps/mjml/Cargo.lock
@@ -16,9 +16,9 @@ checksum = "48c757948c5ede0e46177b7add2e67155f70e33c07fea8284df6576da70b3719"
 
 [[package]]
 name = "enum-as-inner"
-version = "0.6.1"
+version = "0.7.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a1e6a265c649f3f5979b601d26f1d05ada116434c87741c9493cb56218f76cbc"
+checksum = "0359ee92f81184d7985519e474bda2a5738476334edd3746c9b1265c067afe70"
 dependencies = [
  "heck",
  "proc-macro2",
@@ -90,7 +90,7 @@ dependencies = [
 
 [[package]]
 name = "mjml_nif"
-version = "5.3.1"
+version = "6.0.0"
 dependencies = [
  "mrml",
  "rustler",
@@ -98,9 +98,9 @@ dependencies = [
 
 [[package]]
 name = "mrml"
-version = "5.1.0"
+version = "6.0.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "8f2d4de127b05e0abf5bfe406ca8c766bb16e9150b040ff1525bccc20ee7c132"
+checksum = "3a92ff9ad398a7d556481a607b912370999bc6441537c90a979c16d73c91a832"
 dependencies = [
  "enum-as-inner",
  "htmlparser",
@@ -142,9 +142,9 @@ checksum = "357703d41365b4b27c590e3ed91eabb1b663f07c4c084095e60cbed4362dff0d"
 
 [[package]]
 name = "rustler"
-version = "0.37.2"
+version = "0.37.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a5c708d8b686a8d426681908369f835af90349f7ebb92ab87ddf14a851efd556"
+checksum = "875c8fe88089b9bbc0977385e107d35bfae740c6b0734e60a1e9cc82d0017f49"
 dependencies = [
  "inventory",
  "libloading",
@@ -154,9 +154,9 @@ dependencies = [
 
 [[package]]
 name = "rustler_codegen"
-version = "0.37.2"
+version = "0.37.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "da3f478ec72581782a7dd62a5adb406aa076af7cedd7de63fa3676c927eb216a"
+checksum = "afb5848e9c4cf3796f190d9b4516523af27f3444a3af1771f20465f6586d40b2"
 dependencies = [
  "heck",
  "inventory",
diff --git a/pkgs/by-name/bo/bonfire/extensions/ember/fetchFromGitHub.nix b/pkgs/by-name/bo/bonfire/extensions/ember/fetchFromGitHub.nix
index d921f1e6b8f2..4061969c79de 100644
--- a/pkgs/by-name/bo/bonfire/extensions/ember/fetchFromGitHub.nix
+++ b/pkgs/by-name/bo/bonfire/extensions/ember/fetchFromGitHub.nix
@@ -2,6 +2,6 @@
 fetchFromGitHub {
   owner = "bonfire-networks";
   repo = "ember";
-  rev = "bc33058b720966ce208e6b83bafc4d40239bcf91";
-  hash = "sha256-kKMPgjW2geLXCqiVBA3SK4ZR55xLtpDiA8HhKBXAXr0=";
+  rev = "151925c7d9525588e58c3f61f8b0f8c2c9e9106c";
+  hash = "sha256-ssUM9tBs1sJfiCcswfaLtEClYEKLKPTZ05SYOWwDWTQ=";
 }
diff --git a/pkgs/by-name/bo/bonfire/extensions/open_science/deps.nix b/pkgs/by-name/bo/bonfire/extensions/open_science/deps.nix
index 7cd0a75b2047..d9c639438181 100644
--- a/pkgs/by-name/bo/bonfire/extensions/open_science/deps.nix
+++ b/pkgs/by-name/bo/bonfire/extensions/open_science/deps.nix
@@ -11,6 +11,7 @@
   rustlerPrecompiledOverrides ? { },
   stdenv,
   pkg-config,
+  sqlite,
   vips,
   writeText,
 }:
@@ -86,6 +87,7 @@ let
             then
               dest="''${dest%.dylib}.so"
             fi
+            dest="''${dest#lib}"
             ln -s "$lib" "priv/native/$dest"
           done
         '';
@@ -421,8 +423,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "activity_pub";
-              rev = "62cb53d56f60d9e02f6b87db20fdb2ac99fc974d";
-              hash = "sha256-loGRcaE9FwPZVE3duaCHYgbFjRxyHQ5NRFdjQPOgHGE=";
+              rev = "12995d5d7d50fdffa42df37f7e06bcf9c2e348bb";
+              hash = "sha256-Ebf1xbUxPqodSXr4GNxyH8d6EQcZ0/hCzlwOm6JcPLE=";
             };
 
             beamDeps = [
@@ -543,7 +545,7 @@ let
 
       bandit =
         let
-          version = "1.12.4";
+          version = "1.12.5";
           drv = buildMix {
             inherit version;
             name = "bandit";
@@ -552,7 +554,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "bandit";
-              sha256 = "84513318c5752a2a8017664450f889b47fae5d53d64698ddf1e4fb09a7449e8d";
+              sha256 = "c5684ca062fa407cac115aec3256383f3e2ec9fdced7904d59cf5a7bb7ed6181";
             };
 
             beamDeps = [
@@ -660,8 +662,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_api_graphql";
-              rev = "06fc4e9def2771bf76214a2d3682db5997236ca7";
-              hash = "sha256-SwiKl+gnC8FY/OJ5JQJRIOFfKcL/61u5tjNzRuGums0=";
+              rev = "7a99549d0310dd3f1dc8eb82b0e6dfff4b23568f";
+              hash = "sha256-Wm5X1JvXEXhZBaDP7uZCcIBEw+bm6hfcGQpCcEcUEj8=";
             };
 
             beamDeps = [
@@ -695,8 +697,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_articles";
-              rev = "4ef9a9bd3eab6c0b72a9e2225c9aae5554c1fb49";
-              hash = "sha256-An1PouOT5yDtetGWCMZLKqIfHTr7Z0KTZEKZ/tQVpgg=";
+              rev = "16545d89341393bcec1720da49b53a7130094997";
+              hash = "sha256-0zCRSzhJxkzuaua+F9l3MZAC2/7GWpA24gZFZDG8Nd8=";
             };
 
             beamDeps = [
@@ -720,8 +722,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_boundaries";
-              rev = "af1014493a021aaeb079da465d363d0dda3e2492";
-              hash = "sha256-OCnohkCplbM6MGZPGcIlaG+d7HPV/mRyx495Q5978XE=";
+              rev = "458d8df0fea5407112492ac6e5194af2f29391ee";
+              hash = "sha256-GaNvYadGW4Gi395dnbXhExNY3qTRGGA98ZSeaaKsJcE=";
             };
 
             beamDeps = [
@@ -751,8 +753,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_classify";
-              rev = "5e3612b7317a39ab38dbe8a20c21a0c119954aea";
-              hash = "sha256-hbTnYrrujA2mWqf+L80846STk7yYv3YMPBFpyudAGJU=";
+              rev = "d87fc18fea22dde2d25cb37380d369eb31e2958c";
+              hash = "sha256-NeZg+XGgDv8kaRrC35+Mt1eKZRA/XOrh4XuBFZrzf7U=";
             };
 
             beamDeps = [
@@ -782,8 +784,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_common";
-              rev = "784f6408a2e48fe434d7aec475918fef7bb2a914";
-              hash = "sha256-TXjwLFc0XToKZQgseiFIa59LqjNtuY3JFhJURnY4hzI=";
+              rev = "da9ec206f375cd5dcbb3afb46ea419c4f3711481";
+              hash = "sha256-qtW6rXuKvBqcba9aPVzhTLBAnhrurKehXqNvGHf836s=";
             };
 
             beamDeps = [
@@ -856,8 +858,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_community_rules";
-              rev = "1c92b7e4588667a12c66360f78495f2443779231";
-              hash = "sha256-YwJbsTT+kaRpxadl29sWsN2briOjaF1r9kPaPCBXMHM=";
+              rev = "0cf91b5cf7c481b481023cbaf652bb86c825c720";
+              hash = "sha256-WOqIj+KFWmm4OJwwimoOVhFujwm1XZp97bjy7TvayN0=";
             };
 
             beamDeps = [
@@ -969,8 +971,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_data_identity";
-              rev = "5b42fb6528608e5fefa116df26689d04608eec4c";
-              hash = "sha256-KrXuRIWU/XAld3QD0TZ5yofT0/7gW6XA89n6v5DLo3k=";
+              rev = "19f53cc718203fb1ffd6dfd6862844faf7e0f303";
+              hash = "sha256-7LiDdD/J1F6F5+/Rrgi+jAdzDXZD2V2ZWFPCyC21JNQ=";
             };
 
             beamDeps = [
@@ -995,8 +997,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_data_shared_user";
-              rev = "5692cb1e9dc4be23a86f75e3412fe3e3227c7bb5";
-              hash = "sha256-06HE0IYCHQWy/PoirKuPSQvIsc9PXbI9UWtEO0tYDfk=";
+              rev = "3964e377ca53fc1dec8e08e73688b21dfc1ef3f5";
+              hash = "sha256-6N83ryUkyzhkozQYvmO3555l7KerYIDNo62YLpCZ24c=";
             };
 
             beamDeps = [
@@ -1018,8 +1020,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_data_social";
-              rev = "8f7c9312619e0475aa5a9184d31a3709f0003c87";
-              hash = "sha256-FYWv/qroRmB0EqgHkKcgRkv1pIC66ex8hK6MlpY4oCM=";
+              rev = "345091d5606b12158386f79e3f606273142db4eb";
+              hash = "sha256-Pzg2l3Oe0U62nFFn24vZGA4RXekt2BqLBgMPkM0XbB8=";
             };
 
             beamDeps = [
@@ -1046,8 +1048,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ecto";
-              rev = "b8e1a5b0cfbed53daa234c06cc2fb7216e789305";
-              hash = "sha256-KFTBH7/ufkCpkS0P61zZKDzWZLy6LUyOSpR0ibGh3CQ=";
+              rev = "0093733aef20560a2651ea0144e869ced08df88f";
+              hash = "sha256-5bJetvGRLw9iU9BfKhmLfsAoEBI+Wedp9sGG3ZvTtLE=";
             };
 
             beamDeps = [
@@ -1069,8 +1071,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_editor_milkdown";
-              rev = "7be2ebec1654f3a3182eb718484845239b7d9abe";
-              hash = "sha256-y+7Mxk081itWg0h9uv4HSStqA6tDErFB6mTDiFauNZk=";
+              rev = "40e40c6bd656867b3d45de969169300694327f3b";
+              hash = "sha256-y5VywMqW4rDWSdxc24zA35aRovzqh2Z84ubM4Pf1iuI=";
             };
 
             beamDeps = [
@@ -1117,8 +1119,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_fail";
-              rev = "7fa5700a7fc8432722fdf680b1780becbc241044";
-              hash = "sha256-BRx0qtoXscgVTWdIkUhYCeNUBGm0arzMwfvYpNZoovU=";
+              rev = "ae3b337ee0deabb77f45ca3e47865673aba581e2";
+              hash = "sha256-iaoKkXqAU9QXC6Pjpc068WIL4ji9TpbaIiYI8s/eXIY=";
             };
 
             beamDeps = [
@@ -1139,8 +1141,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_federate_activitypub";
-              rev = "30ded0da0d885b83a5286e18954f9e4814c6a6a5";
-              hash = "sha256-cZKG3f+no5ytkx5Eb9ey8qpkDq/If/6zRLdLI2sBdnQ=";
+              rev = "74999a462a07f7e4719e77edffa99e363474b207";
+              hash = "sha256-5Y5nomT+42u24sq3BRwbAURzEfdEN+KxSyNs4iNOqtg=";
             };
 
             beamDeps = [
@@ -1172,8 +1174,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_files";
-              rev = "6e9c49f07b42d0a8287d1647512badb300540ddc";
-              hash = "sha256-rFYsq7P/0dkiegyenoN6daYFiodSk9KoNatnaxtJpv0=";
+              rev = "47077869996ed55bc1943e665aa6c10e5927feef";
+              hash = "sha256-mMG1IW3LCs7nQ3Pof1BeU8yWrz0bIN5clJTW7uHrYkY=";
             };
 
             beamDeps = [
@@ -1181,6 +1183,7 @@ let
               bonfire_ui_common
               bonfire_epics
               twinkle_star
+              faviconic
               unfurl
               entrepot
               entrepot_ecto
@@ -1189,7 +1192,6 @@ let
               mogrify
               sweet_xml
               sizeable
-              faviconic
               bonfire_api_graphql
               image
               evision
@@ -1212,8 +1214,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_geolocate";
-              rev = "2db7748f6811c460f00656563d2cea34b30f8200";
-              hash = "sha256-bTxG4i1GtC1gQ6y6lG7PnLqFo+lKUAp4KkpyOGpa04k=";
+              rev = "8d1b555490308f77b9713c32795a5d8160a8eece";
+              hash = "sha256-gozxMYDOZlGVXAtgJdeCunXb4fqt7LcGxO0NVGpcJk8=";
             };
 
             beamDeps = [
@@ -1245,8 +1247,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ghost";
-              rev = "edcee2b87a6591d08c3120c1f414e73b6a05df3c";
-              hash = "sha256-YtTu2nL6Q8hdbk+KzKSCaxISmjTnohkitOSx7R46Av4=";
+              rev = "809ff44850819e403f05b5c2518242854070bdd9";
+              hash = "sha256-aEX1n3vQanRh/AdNiO1jUknJPj0tsof4/vv+vUtPvhk=";
             };
 
             beamDeps = [
@@ -1269,8 +1271,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_invite_links";
-              rev = "e301eb16017ea8f5086d307a38160daafe19918f";
-              hash = "sha256-tRdmtT3a2zzE1OrHl9jq2GV8yT2ceRBdNfntHP/oMWk=";
+              rev = "02f775a79b39ae36fb514bfda4b43560b82f7993";
+              hash = "sha256-JZJvTHVMHwRHT3fh3zdpKYMMEiXI8KktTgw0i67hnbM=";
             };
 
             beamDeps = [
@@ -1294,8 +1296,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_mailer";
-              rev = "4ee19a4a1acb98f8cb4c8c03d3cc721a4b185e28";
-              hash = "sha256-kCSQ7AZLcXBagbvcETB+RZJn+yvoE/zZ+jKLUfKpmn0=";
+              rev = "8b62a8c92410d4c7cf76f62a37b4ee5b3167521a";
+              hash = "sha256-vNVRe04NU9nzqUvRbglSxz9xGvqVPUTgbfYlyskyGvE=";
             };
 
             beamDeps = [
@@ -1328,8 +1330,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_me";
-              rev = "59211c8985097a950c40e0f5374e0f8ecf83ebed";
-              hash = "sha256-x4WyZKqdMjXst1WEvQWLrKpwU5LdYhCh8+5efGhjsF8=";
+              rev = "24afd5813a81a26d5682893b5d198adbcbae00d1";
+              hash = "sha256-QUPNKfx+6qVI/xHDz+9Ch3aSnzoYPA9knExzX8kxmRw=";
             };
 
             beamDeps = [
@@ -1367,8 +1369,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_messages";
-              rev = "d0ee236cdec7cf0931acc16605da2a18037710ad";
-              hash = "sha256-l3ltAxvqENoPp2FmMq9P9WbL7g5XsvIsNXwj7UI3p/s=";
+              rev = "c0487b305fc06b21a8fb0baad6056713ed24ff37";
+              hash = "sha256-jo/2LoqauIQyF9XbqtkIQ+mau3BFdu8d48BXM2Vu+/8=";
             };
 
             beamDeps = [
@@ -1399,8 +1401,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_notify";
-              rev = "6d0fe439399d8c1b970d8044e503ed980d9bda3b";
-              hash = "sha256-zepRoPOMyxWjD/pzLaa8BhpHJP9pmQbCliYfA5ASeOA=";
+              rev = "82290410f176fe4b9512ac8ed71c1cfaa274c731";
+              hash = "sha256-2tMAkr9yc2KRS0pX+0jAEZSm+WSWquBxm58pTz0eR1c=";
             };
 
             beamDeps = [
@@ -1433,21 +1435,21 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_open_id";
-              rev = "e6beb086ebb8e8b37be8b526c4a9abb50a3c4536";
-              hash = "sha256-5w9tdI7SHWoE1Om09n4CuVBDtIUEjj7svAFh+ptSvAU=";
+              rev = "8a108f671d658d93bab8c527205ef8153c5ea045";
+              hash = "sha256-x0EK3G0wq7F/d14SWt5uMEoJBXnMfvnil4aln+8k/8Q=";
             };
 
             beamDeps = [
               bonfire_common
               bonfire_ui_common
               bonfire_me
-              boruta
               faker_fork
               jason
               nebulex_distributed
               nebulex
               openid_connect
               plug_crypto
+              boruta
             ];
           };
         in
@@ -1464,8 +1466,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_open_science";
-              rev = "e5c9ff7bc11c48908075f73e29c54869c2ea4a72";
-              hash = "sha256-BIWuXhMvaW6b8cf3MaKUL3T6XwJIfpUNzeU+SXq4cZU=";
+              rev = "64b333b7ff32ef1d0c954f3e7cf0829ba3403eac";
+              hash = "sha256-F6TQkOXxqklFg9CM/M5Z2jURVNZL2quGS3W8dVeIL6g=";
             };
 
             beamDeps = [
@@ -1490,8 +1492,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_poll";
-              rev = "854da79f806f4ab544792082326efc3851409ce7";
-              hash = "sha256-cZa/GbZLzF/vntjC9MfCr3+CydkoLsFZ18GUWsXWUwg=";
+              rev = "26f0669c84de80c46227176305a34ab89bd7ecee";
+              hash = "sha256-WtoRANHcs44furjok3R9uZUnPKWY/XD1tgT4TW9+ggk=";
             };
 
             beamDeps = [
@@ -1520,8 +1522,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_posts";
-              rev = "268952434c7acc55b8fabea2d189fdaf8359ef98";
-              hash = "sha256-9ZgPyxTwMaY4vUSbjo4KIZme81vqhQphwfk3hZ/ZN1M=";
+              rev = "2336f1521be66db62bda0c87af5d226b04e40af7";
+              hash = "sha256-N30hXtHOZudpVqmHcwjTh6DWJsrd1a4TCRO+x4pt9WU=";
             };
 
             beamDeps = [
@@ -1552,8 +1554,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_search";
-              rev = "96959704db1986d8a8a1c864d5395f3456bc1fdf";
-              hash = "sha256-dXBHzRE5avWQtIdu7jnYbN49XNpizrOkmu3fgjeNx8o=";
+              rev = "41f329869dd8f4288d415baf6d1b6c371e3ca167";
+              hash = "sha256-z576hy7GKKa2O8UZYPL6GuCSVpazEMUYnSPNPvEJH9M=";
             };
 
             beamDeps = [
@@ -1588,8 +1590,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_social";
-              rev = "3e69c22fe43e75b32556a9cf33ad7b86a35ca274";
-              hash = "sha256-9mssjVfh7b96SqtEH6Bw22Ok/nkoqeVwl6eEZgYOiK4=";
+              rev = "438dd72cf7dcdfbdee2062763ca7e0d6da5918c3";
+              hash = "sha256-9QAp1l4jE+kejAD0blIwZGMzuy/SbDyZ7UslNYQRog8=";
             };
 
             beamDeps = [
@@ -1627,8 +1629,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_social_graph";
-              rev = "a93432ddb163e0f687a31fc0ea6f7575ff41ef5a";
-              hash = "sha256-f16VCELjF+5cuG7TeGX0Ev+i3FwhpIHJBslzzCDXQTs=";
+              rev = "9fa54e851fdf3d829875360faef0c5d60b9a8b21";
+              hash = "sha256-OP8VqKJtLea/OVwH0NKgENL4KI+ud1Ky8bvvCYa9Hng=";
             };
 
             beamDeps = [
@@ -1661,8 +1663,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_tag";
-              rev = "fbe09ace6cad298e751dbca815648d76dc84771a";
-              hash = "sha256-7rSN0Bwgl1BpEDCXrfhuCOaux22SbX0/UmAYF+0BeHY=";
+              rev = "a0c4eeef60bfbf242a3b3e88dddc5309c4cd2fe9";
+              hash = "sha256-05WgCvKoIZk2ubYfHhuRIrYlRsh0dfHFd/Kmpta4ZHE=";
             };
 
             beamDeps = [
@@ -1693,8 +1695,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_translation";
-              rev = "afcda6c26533d8ea99079cc2c370bbc240e92077";
-              hash = "sha256-iJtiGrdd5WxiVR3UrPYfk97tOWClyVgwr2tK32Oa+3k=";
+              rev = "28bf2e195d20db659744904883fc15a08312e1c3";
+              hash = "sha256-9cZ5GToZ7PIl1XqlsTzx/cqnqXhNshoBgwxUT0YfjRk=";
             };
 
             beamDeps = [
@@ -1718,8 +1720,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_boundaries";
-              rev = "296853fb5ff6df9f7d0c44500a64bb5cb12f5ffd";
-              hash = "sha256-/Axn65EXIVSCAGXRbRIxdhUg3fT+gAjo5IWuekAq/3Y=";
+              rev = "dc271c1d4b5ab9a315d443f1e712105c7a068de4";
+              hash = "sha256-fjIdOr6AvXfokaxxyZxqG+IY08ei6GZdfuqKZT10q28=";
             };
 
             beamDeps = [
@@ -1744,8 +1746,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_common";
-              rev = "bcebf6bcaf7dacc828d5e62f07c29d9006976743";
-              hash = "sha256-+cspzw6kB92xEahchpGiKEECgfuzFCRSBjfquw7qgEU=";
+              rev = "fb37e8245498d37bf95c65318ecb4ddb292a3ee4";
+              hash = "sha256-JxptvnrfFb3SEryFU9FoINfZZ1q+EpTCfhGlk9EDdEI=";
             };
 
             beamDeps = [
@@ -1791,6 +1793,30 @@ let
         in
         drv;
 
+      bonfire_ui_console =
+        let
+          version = "0.0.1";
+          drv = buildMix {
+            inherit version;
+            name = "bonfire_ui_console";
+            appConfigPath = ./config;
+
+            src = fetchFromGitHub {
+              owner = "bonfire-networks";
+              repo = "bonfire_ui_console";
+              rev = "9531687b13c26f1533685970dd73d69d676986c0";
+              hash = "sha256-lMQ4RL+chx0ZGDXC8LLbjiP8p1IPkZ4JHJ2ewuGpUD8=";
+            };
+
+            beamDeps = [
+              bonfire_common
+              bonfire_ui_common
+              underthehood
+            ];
+          };
+        in
+        drv;
+
       bonfire_ui_groups =
         let
           version = "0.0.1";
@@ -1802,8 +1828,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_groups";
-              rev = "6e86cfe20ddd5f197a74793f8ed5e6df5cc179fd";
-              hash = "sha256-8J87f2XrlhmY7Ptv0G2OENF0cF02lteHTTbxihdRQpg=";
+              rev = "4b26d4e851515414aa58efd2ab0df2c7ca142d75";
+              hash = "sha256-BXgoLCSwYdFpWxmUdQlKusbRbXD/jBWzYVRYujVLqt0=";
             };
 
             beamDeps = [
@@ -1828,8 +1854,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_me";
-              rev = "49e42ba490e717a4e4d294f08f0a75d6934911df";
-              hash = "sha256-PaKLstjZrgJ2S7AfOv5kn9e7HVMljMG4jOvM8X5Pkvo=";
+              rev = "8e6816dc2e8d9418ec5476ee4d71ad781b4cdcf8";
+              hash = "sha256-ad0wTYiU0GrJeeoDyjU/mhh6HrqQoFz8ssbh2QM6Wus=";
             };
 
             beamDeps = [
@@ -1865,8 +1891,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_messages";
-              rev = "1e586d8e7686f380d8094efb69890ff4ccd7a24c";
-              hash = "sha256-NGcYJWF1IhwXCRkcr8Ov0KA7yqxepO5/HX9m2FrNYMY=";
+              rev = "f1c9200d2ebfb8eb17af14fd63a5e37692be240f";
+              hash = "sha256-Na8WqIQRWoYa3ifAWxbyjgxPqk5wuZJwYriWTF96vjQ=";
             };
 
             beamDeps = [
@@ -1897,8 +1923,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_moderation";
-              rev = "ec31726a89240ec12c171ef8524e20e58da71679";
-              hash = "sha256-2SjwHJX8BYdgvvH8TV/o+pu1HEqzz3XAv2rB0iEsiHo=";
+              rev = "0907606a0fb37b5daac531bc03a3ec5997af5bfa";
+              hash = "sha256-y/GVGl7hOyWOuaHbdYo1P6Kgy0QD/rfvg9iJOhpCZ7M=";
             };
 
             beamDeps = [
@@ -1928,8 +1954,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_posts";
-              rev = "3f95a0b3c2a45bbf1c886708a401edf88fd3cb07";
-              hash = "sha256-Rnu8SCSRw7MVm/atdgK/9r5jno0AED7lUvl3Z7xsrlY=";
+              rev = "47e90a1ce7a7d502701bfce901e09dc77ef2334e";
+              hash = "sha256-6IzMuK06lC1RLmp9TYXq5nkFrFVmSvqfQaJdPu85QOc=";
             };
 
             beamDeps = [
@@ -1959,8 +1985,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_reactions";
-              rev = "47be6b27ef9411d649bb03a4798a6395d7c93f07";
-              hash = "sha256-zlRSiWLjHIqxiL+35Vd9ny6SMuL7qUTGnAoPXp8F1G8=";
+              rev = "18d5055355e969ac8b847b9ba58c7f53fcff602a";
+              hash = "sha256-6WIPJH33pjQXaNUQMLmWn45kb+jFmif930Sh9TMEQtE=";
             };
 
             beamDeps = [
@@ -1991,8 +2017,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_social";
-              rev = "0f938e8af2da41df2085c0ea36fabb0565dc341c";
-              hash = "sha256-sGtohUye3EI2Qw+EeKZx0CJHc0sUDoW89nlqjXjcS/Y=";
+              rev = "771a25d4cb8045996a8ad706c8980ac2ca67b875";
+              hash = "sha256-JXeny24Tp7Ts6LuGGM9Q5e/64UoJ7RuCpEdUo1P03vE=";
             };
 
             beamDeps = [
@@ -2025,8 +2051,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_social_graph";
-              rev = "52b4478aa6b49c244a7acc1d871ebe6f41e78df4";
-              hash = "sha256-efXGRnqjzu+W19z3rergDYWeGJWc+Zn5B1xJOJd3WQs=";
+              rev = "bd698e6d659dd7aa5cd27064cc66be7f7c46e934";
+              hash = "sha256-LpXVgmmVtxQh3QE71QhLuEiX3DKPE0jh2fdCnGuEL34=";
             };
 
             beamDeps = [
@@ -2055,8 +2081,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_topics";
-              rev = "243c645e51a7853bcb4f459ec622bfebebcd8ed3";
-              hash = "sha256-VkVNV4XicDzv99EC9WLXl8TSTxqQ2QU4/97cevfBlNE=";
+              rev = "fa89c4bc51685ea989fc09e88d6d68da4388a42c";
+              hash = "sha256-Uqs9/bQlFR3JwDlr9aImpJTfYaVj5B4xqKrI3TxzVo4=";
             };
 
             beamDeps = [
@@ -2077,7 +2103,7 @@ let
 
       boruta =
         let
-          version = "3.0.0-beta.4";
+          version = "3.0.0-master";
           drv = buildMix {
             inherit version;
             name = "boruta";
@@ -2086,8 +2112,8 @@ let
             src = fetchFromGitHub {
               owner = "malach-it";
               repo = "boruta_auth";
-              rev = "8fad18ab45b2f2022c4441910d5a146b79879acf";
-              hash = "sha256-ogC8qKiUN/+hit7Rr98XHODB9PvBKueVlojyFzYkGYc=";
+              rev = "cfdb52d742f37bfc146df659bb9f651018197ad0";
+              hash = "sha256-iQG1/leec3xJySUMaJ14A/s1M+CE76JzeCwl+m/vifw=";
             };
 
             beamDeps = [
@@ -2103,7 +2129,6 @@ let
               phoenix
               plug
               postgrex
-              puid
               secure_random
               shards
             ];
@@ -2184,7 +2209,7 @@ let
 
       castore =
         let
-          version = "1.0.20";
+          version = "1.0.21";
           drv = buildMix {
             inherit version;
             name = "castore";
@@ -2193,7 +2218,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "castore";
-              sha256 = "940eafbfd8b14bee649f083bc11b3b54ec555b54c3e4ea8213351ff6fee39c10";
+              sha256 = "e42e22723e25dbd46876d056a03f685513d6e98f6b5e555dc551321decd76c5c";
             };
           };
         in
@@ -2273,6 +2298,23 @@ let
         in
         drv;
 
+      circular_buffer =
+        let
+          version = "0.4.2";
+          drv = buildMix {
+            inherit version;
+            name = "circular_buffer";
+            appConfigPath = ./config;
+
+            src = fetchHex {
+              inherit version;
+              pkg = "circular_buffer";
+              sha256 = "bc5f4ba112bce88aa4692427a8b23aa5baddf7c810d5dc3e7696f398194f104e";
+            };
+          };
+        in
+        drv;
+
       cldr_utils =
         let
           version = "2.29.7";
@@ -2363,8 +2405,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "community";
-              rev = "66658d3e7b502ada02591cf156ca03bf7974bf3c";
-              hash = "sha256-cqr7vzpyty7ZrHflNpsQFsm23ozTHlKvz8LQrmkN928=";
+              rev = "fe9bd4d27473e4645f15f7eca215d3bff333dad3";
+              hash = "sha256-9ABhMdcItf6u6c3LkTD096M9fp/KD6txyhPClL2VYJg=";
             };
 
             beamDeps = [
@@ -2395,6 +2437,7 @@ let
               needle_ulid
               ex_ulid
               bonfire_community_rules
+              bonfire_ui_console
               absinthe
               eqrcode
               geo_postgis
@@ -2523,23 +2566,6 @@ let
         in
         drv;
 
-      crypto_rand =
-        let
-          version = "1.0.4";
-          drv = buildMix {
-            inherit version;
-            name = "crypto_rand";
-            appConfigPath = ./config;
-
-            src = fetchHex {
-              inherit version;
-              pkg = "crypto_rand";
-              sha256 = "ad1862fd3e1c938f60982902632474868ea96901d75dd53f0ec32dd55e123549";
-            };
-          };
-        in
-        drv;
-
       ctx =
         let
           version = "0.6.0";
@@ -2696,7 +2722,7 @@ let
 
       deps_nix =
         let
-          version = "3.1.0";
+          version = "3.1.1";
           drv = buildMix {
             inherit version;
             name = "deps_nix";
@@ -2705,8 +2731,8 @@ let
             src = fetchFromGitHub {
               owner = "code-supply";
               repo = "deps_nix";
-              rev = "102a5e657cc653fbf5b578555461c2c17e33a1fb";
-              hash = "sha256-cNmn8iKinLjPvetwFEOtSI7ZtNWY7DVRcwvzlBxaWiY=";
+              rev = "8ecd7ff6ab480fb8ee10768d60c7bb8e08978c29";
+              hash = "sha256-i3pMoWrKzBRZo77xFcCmjck4BngChPO8xPNTokuSVIk=";
             };
 
             beamDeps = [
@@ -2775,7 +2801,7 @@ let
 
       ecto =
         let
-          version = "3.14.1";
+          version = "3.14.2";
           drv = buildMix {
             inherit version;
             name = "ecto";
@@ -2784,7 +2810,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "ecto";
-              sha256 = "24b991956796700f467d0a3ef3d303138a3ef9ddddf8b98f43758ee067b20a30";
+              sha256 = "25d60b8c816a07d19d85b80bdf60978bd8b102209dda198d768cd7c6745339a6";
             };
 
             beamDeps = [
@@ -2921,8 +2947,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "ecto_sparkles";
-              rev = "02e90d74978582774d92b32673813d2baa6eb498";
-              hash = "sha256-8bLJI/OsRKGvhzcfaawbE1QH4GTIkq+1dRAqumKv714=";
+              rev = "1586f50a7628369d2dc8367aaa33b853c478d3d9";
+              hash = "sha256-4mnWPM0j0odHv39cETxsijUmwjT7ltjlmTUmmcP8JJ8=";
             };
 
             beamDeps = [
@@ -3050,8 +3076,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "ember";
-              rev = "226288ccb2addde9e1e2753081129043f4c8c57e";
-              hash = "sha256-O9tb/WasaedE6+rz7hvuJ4/i2M5IohIVi8QG8F+obTM=";
+              rev = "151925c7d9525588e58c3f61f8b0f8c2c9e9106c";
+              hash = "sha256-ssUM9tBs1sJfiCcswfaLtEClYEKLKPTZ05SYOWwDWTQ=";
             };
 
             beamDeps = [
@@ -3061,6 +3087,7 @@ let
               bonfire_mailer
               bonfire_epics
               bonfire_ecto
+              bonfire_fail
               bonfire_data_assort
               bonfire_boundaries
               bonfire_ui_boundaries
@@ -3085,15 +3112,18 @@ let
               bonfire_tag
               bonfire_classify
               bonfire_notify
+              bonfire_files
               ecto_sparkles
               needle
               needle_uid
               needle_ulid
               ex_ulid
               untangle
+              iconify_ex
               entrepot
               entrepot_ecto
               nodeinfo
+              emote
               paginator
               voodoo
               paper_trail
@@ -3132,7 +3162,6 @@ let
               sizeable
               geo
               recase
-              emote
               uniq
               rustler_precompiled
               decimal
@@ -3166,10 +3195,11 @@ let
             name = "emote";
             appConfigPath = ./config;
 
-            src = fetchHex {
-              inherit version;
-              pkg = "emote";
-              sha256 = "d11219eb76966b0f38adb5ad12eef8dc6c7bb3929cfcdcd4ce9deb2bf784a0ce";
+            src = fetchFromGitHub {
+              owner = "bonfire-networks";
+              repo = "emote";
+              rev = "6b5ed4f25e92538f9b0c3b028019c1ad4587f69d";
+              hash = "sha256-zMkmChLpAGK+nRdbUfpHViEIMhaJH3t6zswQ3HIDwRY=";
             };
 
             beamDeps = [
@@ -3190,8 +3220,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "entrepot";
-              rev = "c75704d8b4b76dbd2277b52822fa77ec8dc207aa";
-              hash = "sha256-sFLvmdAThsdTpVs+ThhwxR7zuZgMbye+pQSE2Y+80do=";
+              rev = "87be606ad3a18ec8556f7a572c65e08cec25a367";
+              hash = "sha256-a+AurYY7RLAhWJDTd4AK+DSPHgQTPCHnQKT40nV3DcE=";
             };
 
             beamDeps = [
@@ -3299,6 +3329,28 @@ let
         in
         drv;
 
+      ex_ast =
+        let
+          version = "0.13.1";
+          drv = buildMix {
+            inherit version;
+            name = "ex_ast";
+            appConfigPath = ./config;
+
+            src = fetchHex {
+              inherit version;
+              pkg = "ex_ast";
+              sha256 = "bd15f68cde5ec945b859bd67416f26cf5499f1aef9b067eb2163ed244c7e703a";
+            };
+
+            beamDeps = [
+              jason
+              sourceror
+            ];
+          };
+        in
+        drv;
+
       ex_aws =
         let
           version = "2.7.0";
@@ -3666,8 +3718,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "ex_confusables";
-              rev = "72826ede5b66ca0a1d1cdeb0c55085061a928ccb";
-              hash = "sha256-K57eAhRSwH/FNWNusikrGwGm3DZpdPoCC2d71xzap8g=";
+              rev = "20aae9dc53d825e75cc1b1e9b0bced0793056846";
+              hash = "sha256-p9rHKj7gXd9Uy5YQR3h831r+Z/Gdi/YkbiCK2X5hpKs=";
             };
           };
         in
@@ -3852,7 +3904,7 @@ let
 
       exla =
         let
-          version = "0.13.0";
+          version = "0.13.1";
           drv = buildMix {
             inherit version;
             name = "exla";
@@ -3861,7 +3913,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "exla";
-              sha256 = "781ec0231c4bbce87c1dc84cab4ae63ad763f03b2115e5d9b5481a97fbbe3ce5";
+              sha256 = "6249be89b4f9c9a544af4ca90353a5d4f1a63c6f1b84ab2e22327c9dc473fbf3";
             };
 
             beamDeps = [
@@ -3915,6 +3967,23 @@ let
         in
         drv;
 
+      extty =
+        let
+          version = "0.4.2";
+          drv = buildMix {
+            inherit version;
+            name = "extty";
+            appConfigPath = ./config;
+
+            src = fetchHex {
+              inherit version;
+              pkg = "extty";
+              sha256 = "6d220e5655f293d8e7acb023b3d7ffffb3f294cc2762c3357036ac9459bb6d69";
+            };
+          };
+        in
+        drv;
+
       faker_fork =
         let
           version = "0.19.1";
@@ -3957,17 +4026,18 @@ let
             name = "faviconic";
             appConfigPath = ./config;
 
-            src = fetchHex {
-              inherit version;
-              pkg = "faviconic";
-              sha256 = "8ad360f59111744f11572a82c7d12b5c6ecff2a7c0661b75a1d50c2dc8c0269c";
+            src = fetchFromGitHub {
+              owner = "bonfire-networks";
+              repo = "faviconic";
+              rev = "e113ef1b07f5ec1987024a255bb99f01e2d3384b";
+              hash = "sha256-tszmrmFzjHCcEewMvK9RgBMPYFbSG0sNSz9NCOPZ1eU=";
             };
 
             beamDeps = [
-              floki
-              process_tree
               req
+              floki
               untangle
+              process_tree
             ];
           };
         in
@@ -4430,7 +4500,7 @@ let
 
       html_sanitize_ex =
         let
-          version = "1.5.2";
+          version = "1.5.4";
           drv = buildMix {
             inherit version;
             name = "html_sanitize_ex";
@@ -4439,7 +4509,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "html_sanitize_ex";
-              sha256 = "807dc922a7ce3c388dd888e22550e25600e10a4fcb4433c291240ea17b18d1ad";
+              sha256 = "354014f1a0b39bb2e0fd1005a3cab52fd7c4fd4b71a31ba8bef0fe2c55020364";
             };
 
             beamDeps = [
@@ -4522,22 +4592,24 @@ let
             name = "iconify_ex";
             appConfigPath = ./config;
 
-            src = fetchHex {
-              inherit version;
-              pkg = "iconify_ex";
-              sha256 = "5efa322d905d27c988d7d6ba24af63862045e856e09b134c4ba083c5e235e552";
+            src = fetchFromGitHub {
+              owner = "bonfire-networks";
+              repo = "iconify_ex";
+              rev = "9727d0b5e6fb76d345340030710e3fd091d4b169";
+              hash = "sha256-2wo5v5ya1LPBYzq7zWLsZE6VteZvteVMs4irH8Oregk=";
             };
 
             beamDeps = [
-              arrows
               emote
-              floki
               jason
-              phoenix_live_favicon
               phoenix_live_view
-              recase
               surface
+              phoenix_live_favicon
+              recase
+              arrows
               untangle
+              process_tree
+              floki
             ];
           };
         in
@@ -4561,7 +4633,7 @@ let
 
       igniter =
         let
-          version = "0.7.9";
+          version = "0.8.3";
           drv = buildMix {
             inherit version;
             name = "igniter";
@@ -4570,10 +4642,11 @@ let
             src = fetchHex {
               inherit version;
               pkg = "igniter";
-              sha256 = "123513d09f3af149db851aad8492b5b49f861d2c466a72031b2a0cbd9f45526f";
+              sha256 = "afc5e3848d885e680da5c3b65e5e7717555a08cd12305190ff2be76427af39ff";
             };
 
             beamDeps = [
+              ex_ast
               glob_ex
               jason
               owl
@@ -4767,7 +4840,7 @@ let
             name = "lazy_html";
             appConfigPath = ./config;
 
-            nativeBuildInputs = [
+            buildInputs = [
               lexbor
             ];
 
@@ -4857,7 +4930,7 @@ let
 
       lumis =
         let
-          version = "0.6.2";
+          version = "0.6.3";
           drv = buildMix {
             inherit version;
             name = "lumis";
@@ -4866,7 +4939,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "lumis";
-              sha256 = "c58c28580574fb080b1e9f68e889fa4d26df7553b57e171a78e8424fe7f2603b";
+              sha256 = "c0b3dd853f5d44a604202a732fe8c4d0575c4cca263d4e2b4a6f7794d00fab6e";
             };
 
             beamDeps = [
@@ -5134,7 +5207,7 @@ let
 
       mdex =
         let
-          version = "0.13.4";
+          version = "0.13.5";
           drv = buildMix {
             inherit version;
             name = "mdex";
@@ -5143,7 +5216,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "mdex";
-              sha256 = "915e579df919923c0685e6ea9851cf6e4a346d014795f03ce5a1a9c52455192b";
+              sha256 = "c57409fb6b34fbc58fbce0a6da670c9a4b5a2e94f86abdc56e9e213ed74620f2";
             };
 
             beamDeps = [
@@ -5160,7 +5233,7 @@ let
 
       mdex_native =
         let
-          version = "0.2.6";
+          version = "0.2.7";
           drv = buildMix {
             inherit version;
             name = "mdex_native";
@@ -5169,7 +5242,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "mdex_native";
-              sha256 = "eaaf2af27162c9879f5aef66344101dadf1898e71ea6ac9eb811c8d92d8e49ad";
+              sha256 = "05efa68775644ef6be6109f76c1f5f8778ff7e7ed9fe4a03541758158172bc77";
             };
 
             beamDeps = [
@@ -5310,7 +5383,7 @@ let
 
       mjml =
         let
-          version = "5.3.1";
+          version = "6.0.0";
           drv = buildMix {
             inherit version;
             name = "mjml";
@@ -5319,7 +5392,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "mjml";
-              sha256 = "e8878f1aabd162c21fc2ae588f6be015ed14dd98400ba9fc67d1dca1e6a10da5";
+              sha256 = "7bd24ddf52f84b99954cdd91044e183d114fbf4eccda53e97c3e099d5b3ac7ab";
             };
 
             beamDeps = [
@@ -5537,8 +5610,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "needle";
-              rev = "502c72ae628cf1e2458a3cbdb499ec6be048ce33";
-              hash = "sha256-dNOmbwhAUhvpmebgUVhiEYP9xCsLUZabO8mQRjMcckc=";
+              rev = "2aeb6613038a92cb97e139a44fb3937c7c9beace";
+              hash = "sha256-1Mj4s8tBh3q2j0fsZWGE9PtjrkKbGZ7zF6FFWPlgGeQ=";
             };
 
             beamDeps = [
@@ -5563,8 +5636,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "needle_uid";
-              rev = "ca0cd30a880fd5d2ef856763c1b8f1af603a7f06";
-              hash = "sha256-dn9XnodcI3BJAv46nUV1As/AKCAxXQ25DBRpHS8eXBk=";
+              rev = "12325d004950144cb910d3eb3a79152474f4abf0";
+              hash = "sha256-9iDUHcH5LUDACZHYnkDEbiPx8+VeY10iYw11jGgZKfI=";
             };
 
             beamDeps = [
@@ -5778,7 +5851,7 @@ let
 
       oban =
         let
-          version = "2.23.0";
+          version = "2.23.1";
           drv = buildMix {
             inherit version;
             name = "oban";
@@ -5787,7 +5860,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "oban";
-              sha256 = "8e5f0cec5abecce78dd08cb14dc5438db90ec3884987b44773ce76fe60dd3f81";
+              sha256 = "a9855b9f5d87e31de3e2f46731b163f372e329613892a56c5b2aacceb50ed508";
             };
 
             beamDeps = [
@@ -5803,7 +5876,7 @@ let
 
       oban_met =
         let
-          version = "1.2.0";
+          version = "1.3.0";
           drv = buildMix {
             inherit version;
             name = "oban_met";
@@ -5812,7 +5885,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "oban_met";
-              sha256 = "5c81fd33beeb172603cf83bea760298eeb8709d584fbe79ae2d07b09917d6110";
+              sha256 = "f5d29605a61f2fb57c3804bdd734e64a2a3a703fb0f9edf5a3af8485f618c6b1";
             };
 
             beamDeps = [
@@ -5849,64 +5922,6 @@ let
         in
         drv;
 
-      open_science =
-        let
-          version = "0.0.1";
-          drv = buildMix {
-            inherit version;
-            name = "open_science";
-            appConfigPath = ./config;
-
-            src = fetchFromGitHub {
-              owner = "bonfire-networks";
-              repo = "open_science";
-              rev = "39c15d0efae5150a31ebe735fa30111e560ad703";
-              hash = "sha256-5sMq114uQIDg5+8YembvbsoJshP83MMyuJapwJ4aA94=";
-            };
-
-            beamDeps = [
-              ember
-              community
-              bonfire_open_science
-              bonfire_messages
-              bonfire_ui_messages
-              bonfire_ui_reactions
-              bonfire_classify
-              bonfire_search
-              bonfire_invite_links
-              bonfire_data_shared_user
-              bonfire_api_graphql
-              bonfire_open_id
-              bonfire_articles
-              bonfire_poll
-              bonfire_ui_groups
-              bonfire_ui_topics
-              bonfire_geolocate
-              bonfire_translation
-              mfm_parser
-              forecastr
-              activity_pub
-              ecto_sparkles
-              needle
-              needle_uid
-              needle_ulid
-              ex_ulid
-              bonfire_community_rules
-              absinthe
-              eqrcode
-              geo_postgis
-              geo
-              phoenix
-              phoenix_live_view
-              owl
-              httpoison
-              poison
-              rustler_precompiled
-            ];
-          };
-        in
-        drv.override (workarounds.rustlerPrecompiled { } drv);
-
       openid_connect =
         let
           version = "1.0.1";
@@ -6233,7 +6248,7 @@ let
 
       phoenix =
         let
-          version = "1.8.9";
+          version = "1.8.13";
           drv = buildMix {
             inherit version;
             name = "phoenix";
@@ -6242,7 +6257,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "phoenix";
-              sha256 = "3477e2dd5a4f61820341169031bdfe21275f659923bea9c5c0ea2aa1c3fcc046";
+              sha256 = "ad14e24d10e5a52d5f80429053bbe3a5d124311a2868fceb0a01a2e859c44539";
             };
 
             beamDeps = [
@@ -6423,7 +6438,7 @@ let
 
       phoenix_live_view =
         let
-          version = "1.2.8";
+          version = "1.2.11";
           drv = buildMix {
             inherit version;
             name = "phoenix_live_view";
@@ -6432,7 +6447,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "phoenix_live_view";
-              sha256 = "b05ffe21f43c0ff219da62948b482c324aa5b8873e17b0c0cac58289a178af38";
+              sha256 = "c4087267cbd4dc4ed7ac36512a97830af8e9c857ca7cb22557f8640fc5f9d306";
             };
 
             beamDeps = [
@@ -6452,7 +6467,7 @@ let
 
       phoenix_pubsub =
         let
-          version = "2.2.0";
+          version = "2.3.0";
           drv = buildMix {
             inherit version;
             name = "phoenix_pubsub";
@@ -6461,7 +6476,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "phoenix_pubsub";
-              sha256 = "adc313a5bf7136039f63cfd9668fde73bba0765e0614cba80c06ac9460ff3e96";
+              sha256 = "eec7be6e9cf02e2551d389b558402d6c637cd3973796326e7ba4bb03c6b2e91d";
             };
           };
         in
@@ -6469,7 +6484,7 @@ let
 
       phoenix_seo =
         let
-          version = "0.2.1";
+          version = "0.3.1";
           drv = buildMix {
             inherit version;
             name = "phoenix_seo";
@@ -6478,7 +6493,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "phoenix_seo";
-              sha256 = "78fa241ed6f7a099ec015c77e18f314c7931ac73a95ccdca63ff9879738dc56e";
+              sha256 = "42dcd13b572951b1ece077f06ed73056bb45be06b1ee49ea9dc6042ba00d0759";
             };
 
             beamDeps = [
@@ -6746,7 +6761,7 @@ let
 
       postgrex =
         let
-          version = "0.22.3";
+          version = "0.22.4";
           drv = buildMix {
             inherit version;
             name = "postgrex";
@@ -6755,7 +6770,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "postgrex";
-              sha256 = "f018c13752b2b46e8d35d7e2d84c3276557cbfd880769109021a1d0ee36c1cfe";
+              sha256 = "4aae45a2d60e35b04eea2602440be152fae332901f1fc7a60fc7cb7f0f9a9c5a";
             };
 
             beamDeps = [
@@ -6801,27 +6816,6 @@ let
         in
         drv;
 
-      puid =
-        let
-          version = "1.1.2";
-          drv = buildMix {
-            inherit version;
-            name = "puid";
-            appConfigPath = ./config;
-
-            src = fetchHex {
-              inherit version;
-              pkg = "puid";
-              sha256 = "fbd1691e29e576c4fbf23852f4d256774702ad1f2a91b37e4344f7c278f1ffaa";
-            };
-
-            beamDeps = [
-              crypto_rand
-            ];
-          };
-        in
-        drv;
-
       ranch =
         let
           version = "2.2.1";
@@ -6926,7 +6920,7 @@ let
 
       req =
         let
-          version = "0.6.3";
+          version = "0.7.4";
           drv = buildMix {
             inherit version;
             name = "req";
@@ -6935,7 +6929,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "req";
-              sha256 = "e85b5c6c990e6c3f52bbba68e6f099118f2b8252825f96c7c3636b97a3de307d";
+              sha256 = "4b192d63253e8dcc6221ef992ea9ebef7d3555166e8423aa5b553e86bc3c69a2";
             };
 
             beamDeps = [
@@ -7051,7 +7045,7 @@ let
 
       sentry =
         let
-          version = "13.2.0";
+          version = "13.4.2";
           drv = buildMix {
             inherit version;
             name = "sentry";
@@ -7060,13 +7054,12 @@ let
             src = fetchHex {
               inherit version;
               pkg = "sentry";
-              sha256 = "f3397760ba0f0a2d8abb969c3e9f95e909839f7c45957249ee229c0e9738a3b4";
+              sha256 = "a465024da0f7c3e3277aba2ee260b4d77a6093fde44649ea32a3c61a8c53cdb9";
             };
 
             beamDeps = [
               finch
               hackney
-              igniter
               jason
               nimble_options
               nimble_ownership
@@ -7160,8 +7153,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "social";
-              rev = "9d99d0f199660316e1aead23aba60f58c3119c5e";
-              hash = "sha256-OwymOQOZnh+mH4iUALBAMZoA9UGyy1JfzNgyvt66Olw=";
+              rev = "1f41e113bf75c6418f82e4daf4dc0f277d13711a";
+              hash = "sha256-1eD5AlxDVIawxbcw51pUvpjP9tKuTsZf7aJxibQhzXM=";
             };
 
             beamDeps = [
@@ -7236,8 +7229,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "sonix";
-              rev = "86395822b29bf99c8d0635127d846e1469971480";
-              hash = "sha256-4/pljd7nYzrKR445kI1AMVb5ibL/zuqwh1LR0WKKzFI=";
+              rev = "6a4637cc675644c7666e8cf8a607fb5197338065";
+              hash = "sha256-XwUtemGms/OJpCVfNE8UebbNp0T3xZiKsIqutcSVgFM=";
             };
 
             beamDeps = [
@@ -7424,7 +7417,7 @@ let
 
       swoosh =
         let
-          version = "1.26.3";
+          version = "1.27.0";
           drv = buildMix {
             inherit version;
             name = "swoosh";
@@ -7433,7 +7426,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "swoosh";
-              sha256 = "c7683d070fe8f8aa9d174e61b01f2d527be73cd8ac40037b7109184941eb569f";
+              sha256 = "5da7d3b11de5d61327275ed599cb311942ea6e23cdbb411981f46ee150cddf76";
             };
 
             beamDeps = [
@@ -7534,7 +7527,7 @@ let
 
       tesla =
         let
-          version = "1.20.0";
+          version = "1.21.0";
           drv = buildMix {
             inherit version;
             name = "tesla";
@@ -7543,7 +7536,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "tesla";
-              sha256 = "3ecb41cb458772332752c3acdfe983e23abb991f5a43cfd69a64e9ea3f4b0061";
+              sha256 = "1a0b8c9a7c3676beafd33db5e13f5e486af936c1a9a9f56b037e7861d916d333";
             };
 
             beamDeps = [
@@ -7676,7 +7669,7 @@ let
 
       tls_certificate_check =
         let
-          version = "1.33.0";
+          version = "1.34.0";
           drv = buildRebar3 {
             inherit version;
             name = "tls_certificate_check";
@@ -7684,7 +7677,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "tls_certificate_check";
-              sha256 = "cab9a7439e2dbfe91b38104f2d8a4b6d61dbc4d3a5ad59ac364713a88c6cfd9b";
+              sha256 = "c064f98d89d8019d9498227aa74b3e4115d30ffff5c288cdc3d11b6eabe44f80";
             };
 
             beamDeps = [
@@ -7845,6 +7838,29 @@ let
         in
         drv;
 
+      underthehood =
+        let
+          version = "0.2.0";
+          drv = buildMix {
+            inherit version;
+            name = "underthehood";
+            appConfigPath = ./config;
+
+            src = fetchFromGitHub {
+              owner = "bonfire-networks";
+              repo = "underthehood";
+              rev = "729f909fed505ecde02a4a59149fc941033128e0";
+              hash = "sha256-CyAfpTnnzpDZbqXbD6LdBkzwn0wi6ge0hQ4V/VszbKA=";
+            };
+
+            beamDeps = [
+              phoenix_live_view
+              extty
+            ];
+          };
+        in
+        drv;
+
       unfurl =
         let
           version = "0.6.2";
@@ -7856,8 +7872,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "unfurl";
-              rev = "eb6991fbcd262b286aa73394cc1fbd008721d096";
-              hash = "sha256-mRDhKdI5yaz1E2apJhqOCe5DVI/Y+yUcZ10e5cQ7rWE=";
+              rev = "a074662f61e00168de652563eaa82aaebbb30807";
+              hash = "sha256-qNGiS+1WdI52WKsyoEWuxEXmTGkiB1F7glSJSXbgrQE=";
             };
 
             beamDeps = [
@@ -8091,8 +8107,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "untangle";
-              rev = "8a292f67995b4080e29fdfe56e131bf2ef970b9a";
-              hash = "sha256-1CQMgnLxvPEVMdfyQSkzg+pTUYvQ1aiCycjSQLnqT2E=";
+              rev = "82243cb5d7c46bfc14790b3eeda94fbcf3cfad70";
+              hash = "sha256-Dcogmx8oq/3caVmtBIdQsvjXlV2F7qNYPjT4ryOfSNM=";
             };
 
             beamDeps = [
@@ -8105,7 +8121,7 @@ let
 
       unzip =
         let
-          version = "0.13.0";
+          version = "0.12.0";
           drv = buildMix {
             inherit version;
             name = "unzip";
@@ -8114,7 +8130,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "unzip";
-              sha256 = "4bcb9892ecbf2042606b43ab685a1bffe03c14003e6246f5453db2c829237fd9";
+              sha256 = "95655b72db368e5a84951f0bed586ac053b55ee3815fd96062fce10ce4fc998d";
             };
           };
         in
@@ -8150,6 +8166,9 @@ let
 
             nativeBuildInputs = [
               pkg-config
+            ];
+
+            buildInputs = [
               vips
             ];
 
diff --git a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_editor_milkdown/missingHashes.json b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_editor_milkdown/missingHashes.json
index 99beb3c501ba..bae73ca2b04d 100644
--- a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_editor_milkdown/missingHashes.json
+++ b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_editor_milkdown/missingHashes.json
@@ -1,6 +1,29 @@
 {
+  "@esbuild/aix-ppc64@npm:0.19.12": "0740fd9160dffa94e55cd58d2f9faf4624a2be68d2696376d5c60cfced508809275eac76315796a1aef8daf3b0975b0df0f2d94de10c14c3f40087b7c6eeb047",
+  "@esbuild/android-arm64@npm:0.19.12": "29d94e32a47af3ae1cc7c0364b00b3145db0b16539bd8d30356bb3a8769499867a7a3f1bc070f10a63cdb33c29752a43f3e4d4594a316e7d179e82bf12edf47c",
   "@esbuild/android-arm@npm:0.15.18": "5547a5477fc9e2239fff37e7d41eec59473fb912a9d01a2ebfebec18ec820c9ce1a0445866fda06d7f285e8d0bcdde974ffb1affbca8cb2b5a2d8b952a424a4c",
+  "@esbuild/android-arm@npm:0.19.12": "f6784506ff94332d1332536cfcabe54dacb6ddc0ce285cdc3d00bb30a71c5dc57b81e3552354c59fe992d6dbc0f66eb8040d18cba76d44ee9cd7b7ed2a3feece",
+  "@esbuild/android-x64@npm:0.19.12": "6253d60665402e38a080c101651c6e1617002b7aa53ed7a81f33d89fd5f99f37f11757bdd534faa3bf115dacf4723412a7cda532abdf0458bb478340772ba8d1",
+  "@esbuild/darwin-arm64@npm:0.19.12": "d934b758e8d6f7c69660f699a627963742a79dd5a917855c878700cc70eda3e629461e1fc69f8bb7242c15ec84f015e40f6877acd599604b784190514de4717f",
+  "@esbuild/darwin-x64@npm:0.19.12": "a436c4b3037a6a68c2b11fe487057c2cd4579363d94562d026a6d1a58eaf019c6ea94ba109e0b0a0597526fb6d2244d261fb7e6a18648f375ec90898b8bc14d6",
+  "@esbuild/freebsd-arm64@npm:0.19.12": "527060fd8bc2c9771d861a9a62935605e190dc17f454408fd87afc7d2fafe2a35cbca5cb171aaeab28cce187a21e5e2bfd607014e229360a8b4fa32438393203",
+  "@esbuild/freebsd-x64@npm:0.19.12": "b4d54892b0eec50f259fa6ab5527a5b4e48e1c68351d2c8febf60835bb5ac957564d2ab2ddf16ee66335b58a69ec367f48b125fb9646f8a39a11e1248c579501",
+  "@esbuild/linux-arm64@npm:0.19.12": "23dd17cd5b3f3d64726baa5632bd8079059ebf8419e3f9e82d900f8c781a7788980f6e6d1a604c1d84bd539f555227559f4916d52e2447a30f5886bbf1ed486c",
+  "@esbuild/linux-arm@npm:0.19.12": "76b9b411ba41320d57632347d1a09db7e745aec425db2cffe1c6467928c8d67bc122b544aa7fcbdca74a32262bfe0d48aa479931f6943bd84434389fada189a0",
+  "@esbuild/linux-ia32@npm:0.19.12": "be7a5294d9387fe09e154c5c771761291ce2278c2e04d36396f737736d185ab4a23d97830afaec67bb593549745ba9e240ac86b0ad4c0e0044e553c408105aed",
   "@esbuild/linux-loong64@npm:0.15.18": "e35a9691366a29973d32207ddb1835ff9559404fa77d8fda95bf1d8c685ce45197af2273c0632d12e1139ab54fb4bc77d1d61c030efd95b4ff06334ef7219de0",
+  "@esbuild/linux-loong64@npm:0.19.12": "964386dd94bdd05383e6a8223a6af222a113bef78e4c8f7a77684c9c2e56c30d876c502ce4d28b4d91d21c402cdd491eb1e62bb72448c7077276c4714b299263",
+  "@esbuild/linux-mips64el@npm:0.19.12": "5608d554f1db3311315eb29780e312e66d106d41ad53fb3458e201fbbddda198836fc4ca04314f7ae4e61462214c92494928804abab0759a384adff773da40d0",
+  "@esbuild/linux-ppc64@npm:0.19.12": "7523a8c6b4b46324698b6aecfc661b369326099ebf72a36562ce69d8a6e2158cbe1d9af6d2588f130000c49875b719910df4b426885fcbac1065af590c1cd985",
+  "@esbuild/linux-riscv64@npm:0.19.12": "da7aedccce7377c1991a3bfce3767a41c2bd688a361ff5df9a16b56874d1bd198c4fa70ca15bd7234497ea5ff9a44ddbbece95733a1dbd9f43918b4bf27fb76c",
+  "@esbuild/linux-s390x@npm:0.19.12": "5f55ca2284c1cd1034a0bdf1ded7d38f43539f028fd58ec157f36fd89701f5fd0d0d45514b82c4199e3bd16049635a3a16c96a694f5a8d9c8a40429ad3e2172e",
+  "@esbuild/linux-x64@npm:0.19.12": "401ff8f1d6d5ae6ebdd0d8e24cef86ba1c3adc4fac2014033c8e690331495cb57922e31cdaa96619e2b190a5bfc88ae8b90b1cd3a59952969a29da418bda58b1",
+  "@esbuild/netbsd-x64@npm:0.19.12": "0e4b3ae706cb82356e20862ec0066e9eb61bc7f7bf3cc09da27a72fa5790a59f5256f4e2cd255aac6023a37036c8ad805d51498dbd56fe7d913711858d3c8ebc",
+  "@esbuild/openbsd-x64@npm:0.19.12": "f55049053a978c178bf1d7f4857af395afa9b7708410707eef8149f42adc3ed6d72088419cc17f75f1b7be4991ad28007fe298be84f95ca4e02d28bac1b518c7",
+  "@esbuild/sunos-x64@npm:0.19.12": "da944741c1d6c8d814633445f068b27cdff337f309513982125f633d7365154ba6073719ba4389e471479886841d0152f37426f5bd890b7a8c33b89b7f775c82",
+  "@esbuild/win32-arm64@npm:0.19.12": "c9e6922908588569a8cf396ab0c5230cd1634db77039cb635d83eb825eba64a4ac3e19f28917185495d9d7b043161bfbd4cd49eb7d3592b88cf4594d9d628d08",
+  "@esbuild/win32-ia32@npm:0.19.12": "71487cca9ac6cce6bf214be36e5c6aa1eaac49a2bcd538fafb6168fecbbe2624edf2a057be531b5393c4e2672b24bd316a872cc081df1d9c06e3a12704662675",
+  "@esbuild/win32-x64@npm:0.19.12": "33341d6ae7d0682fb679170c91efa3933fc58dfe3d2f95c19b9856db55af6c8af4785f3669f3de34907ab222b2a6a201a8557213bd37dcc8406593e9eddbaa3c",
   "esbuild-android-64@npm:0.15.18": "f5fc62d6a7181542425ec792f68ae4f456e7a4addae1f10cdd84b370b8636f0af126edda898b0b491135f4363bdabc08fbfa3444082a0c15fbcebccc7b8f8c5c",
   "esbuild-android-arm64@npm:0.15.18": "a7f8c9e0547ea4aa046f14e102373a6e595ff99fd76113012504fcf218cbcf23ed36c8b64cdf59db68028107090b02873acdf77ec1bbe15749124fa2c8a5fed8",
   "esbuild-darwin-64@npm:0.15.18": "517259f5a498085b42f8d3e59fd3b6bf4802b947f771bb353b26e5170a2133cd2d0aa803ea1db1a31552fb83cf6740fd30ccc8e2409a8fb067f2d3fe7191c796",
diff --git a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_editor_milkdown/yarnBerryOfflineCache.hash b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_editor_milkdown/yarnBerryOfflineCache.hash
index e3b57a327f9a..fa9b5555fc55 100644
--- a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_editor_milkdown/yarnBerryOfflineCache.hash
+++ b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_editor_milkdown/yarnBerryOfflineCache.hash
@@ -1 +1 @@
-sha256-F+wiTeoWo5KoLXAV7Mk7VId/hT6HJwXayij4Nx3yNW4=
\ No newline at end of file
+sha256-uDyIwuE9H4SiON2XXTsyH2P3HFpizgtDrACeJhIpzuo=
\ No newline at end of file
diff --git a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_geolocate/yarnBerryOfflineCache.hash b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_geolocate/yarnBerryOfflineCache.hash
index 15bf78b74892..864adc60554c 100644
--- a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_geolocate/yarnBerryOfflineCache.hash
+++ b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_geolocate/yarnBerryOfflineCache.hash
@@ -1 +1 @@
-sha256-fbnpZ15WNue1uLqkbq84URpX7qnNw6C9sIYzDf8IJKo=
\ No newline at end of file
+sha256-D9mZFWxUZFtivxS8pBkvrbw5lfpjOwuyGLjleykglrY=
\ No newline at end of file
diff --git a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_ui_common/yarnBerryOfflineCache.hash b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_ui_common/yarnBerryOfflineCache.hash
index 6e68b131b33b..fe9532bba5c7 100644
--- a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_ui_common/yarnBerryOfflineCache.hash
+++ b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/bonfire_ui_common/yarnBerryOfflineCache.hash
@@ -1 +1 @@
-sha256-2hkAw8cl93uo2qmPIV6RbGNsMm05lkO39mivfaHvBLo=
\ No newline at end of file
+sha256-gwveWVdsdv7FErVMxz7vRbsYHGU3aFMY7bfXuYVpMy8=
\ No newline at end of file
diff --git a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/iconify_ex/missingHashes.json b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/iconify_ex/missingHashes.json
new file mode 100644
index 000000000000..0967ef424bce
--- /dev/null
+++ b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/iconify_ex/missingHashes.json
@@ -0,0 +1 @@
+{}
diff --git a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/iconify_ex/yarnBerryOfflineCache.hash b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/iconify_ex/yarnBerryOfflineCache.hash
new file mode 100644
index 000000000000..94d273341420
--- /dev/null
+++ b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/iconify_ex/yarnBerryOfflineCache.hash
@@ -0,0 +1 @@
+sha256-AbDAbsRA6xgZf9Q/mVLKdwpJGhHefeNuoQ45bmL/K7M=
\ No newline at end of file
diff --git a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/lumis/Cargo.lock b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/lumis/Cargo.lock
index 107d10592698..775054ecd720 100644
--- a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/lumis/Cargo.lock
+++ b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/lumis/Cargo.lock
@@ -19,15 +19,15 @@ checksum = "330a5ed07fa54e4702c9d6c4174f74427fc0ef6e214bbd677ae50a5099946470"
 
 [[package]]
 name = "bitflags"
-version = "2.13.1"
+version = "2.13.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b588b76d00fde79687d7646a9b5bdf3cc0f655e0bbd080335a95d7e96f3587da"
+checksum = "3ded4057c258ba199e2d26386d3af3780957ecaee6c4ef4041c6b4b8b97c0b06"
 
 [[package]]
 name = "borsh"
-version = "1.8.0"
+version = "1.8.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a88b7ea17d208c4193f2c1e6de3c35fe71f98c96982d5ced308bdcc749ff6e1f"
+checksum = "553c5d846a6ba5150c65e3b1b8ec073bcf1abc20f9b7220de384a4443ea4e20a"
 dependencies = [
  "bytes",
  "cfg_aliases",
@@ -73,9 +73,9 @@ dependencies = [
 
 [[package]]
 name = "crossbeam-deque"
-version = "0.8.7"
+version = "0.8.8"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "5181e0de7b61eb03a81e347d6dd8797bae9da5146707b51077e2d71a54ec0ceb"
+checksum = "622f3fc73690be383c7214310406f28a90e6edeadc3cea882f9d71e495b9711a"
 dependencies = [
  "crossbeam-epoch",
  "crossbeam-utils",
@@ -83,18 +83,18 @@ dependencies = [
 
 [[package]]
 name = "crossbeam-epoch"
-version = "0.9.20"
+version = "0.9.21"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "2d6914041f254d6e9176c01941b21115dcfb7089e55135a35411081bd106ef3f"
+checksum = "dc74980687109a3b14c72fd458107bf0baa1da1a1a805e178d15501ba9b86d9d"
 dependencies = [
  "crossbeam-utils",
 ]
 
 [[package]]
 name = "crossbeam-utils"
-version = "0.8.22"
+version = "0.8.23"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "61803da095bee82a81bb1a452ecc25d3b2f1416d1897eb86430c6159ef717c17"
+checksum = "a31eee39dddec8330830986fcd7625edb5a24ec90ea038215273bbc3adb08ac6"
 
 [[package]]
 name = "darling"
@@ -164,9 +164,9 @@ dependencies = [
 
 [[package]]
 name = "either"
-version = "1.17.0"
+version = "1.18.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9e5e8f6c15a24b9a3ee5efec809ccd006d3b30e8b3bb63c39af737c7f87daa1d"
+checksum = "252afb9ae5eaa683babdc6a068b3f5726eb19e05070c731f9b2a23a7c3e8ed34"
 
 [[package]]
 name = "equivalent"
@@ -176,9 +176,9 @@ checksum = "877a4ace8713b0bcf2a4e7eec82529c029f1d0619886d18145fea96c3ffe5c0f"
 
 [[package]]
 name = "find-msvc-tools"
-version = "0.1.9"
+version = "0.1.12"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "5baebc0774151f905a1a2cc41989300b1e6fbb29aff0ceffa1064fdd3088d582"
+checksum = "3e0f1c7c3a72c66fd80abe965175f7523475c0489a87d3ff9d6e8c87d87a9d2d"
 
 [[package]]
 name = "fnv"
@@ -212,9 +212,9 @@ checksum = "b9e0384b61958566e926dc50660321d12159025e767c18e043daf26b70104c39"
 
 [[package]]
 name = "indexmap"
-version = "2.14.0"
+version = "2.14.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d466e9454f08e4a911e14806c24e16fba1b4c121d1ea474396f396069cf949d9"
+checksum = "cc4e190f5d26ca7051642629da2c52fc03bde85a03197c99408dcd291734c855"
 dependencies = [
  "equivalent",
  "hashbrown",
@@ -274,7 +274,7 @@ dependencies = [
  "lumis-build",
  "lumis-core",
  "lumis-wasm-runtime",
- "prettyplease",
+ "prettyplease 0.2.37",
  "proc-macro2",
  "quote",
  "rayon",
@@ -367,26 +367,27 @@ dependencies = [
 
 [[package]]
 name = "lumis-build"
-version = "1.0.0"
+version = "1.1.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b53f577698ec4ecb8d23b052ce0a6701ae4fc8cd315417bb77ec045c01f00caa"
+checksum = "c2d43a6d891318b3540680d68c91635b8064c6b3879200ef40a8e8adb099ff0c"
 
 [[package]]
 name = "lumis-core"
-version = "2.3.0"
+version = "2.5.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "3ee88e1d6f9d2c10259903639c783045ad4c69e0e581171b5ce7771832366f8a"
+checksum = "b86aa67672256aa5dc91681d78f98b52dd3af7daae28c631673e98db8440596d"
 dependencies = [
  "derive_builder",
  "glob",
- "prettyplease",
+ "prettyplease 0.3.0",
  "proc-macro2",
  "quote",
  "regex",
  "serde",
  "serde_json",
- "syn 2.0.119",
+ "syn 3.0.5",
  "toml",
+ "typed-path",
  "v_htmlescape",
 ]
 
@@ -459,9 +460,9 @@ dependencies = [
 
 [[package]]
 name = "pkg-config"
-version = "0.3.33"
+version = "0.3.34"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "19f132c84eca552bf34cab8ec81f1c1dcc229b811638f9d283dceabe58c5569e"
+checksum = "f6b464fbc74e149a392436b17d523f769e057cb6877f6a5c4618bc6f11800548"
 
 [[package]]
 name = "prettyplease"
@@ -473,6 +474,16 @@ dependencies = [
  "syn 2.0.119",
 ]
 
+[[package]]
+name = "prettyplease"
+version = "0.3.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "2bfe0f4c752e450fc2faf62654f1c134747922825d5b04ca717b8874f41a40c0"
+dependencies = [
+ "proc-macro2",
+ "syn 3.0.5",
+]
+
 [[package]]
 name = "proc-macro2"
 version = "1.0.107"
@@ -620,7 +631,7 @@ checksum = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn 3.0.3",
+ "syn 3.0.5",
 ]
 
 [[package]]
@@ -654,9 +665,9 @@ checksum = "f8fadd59c855ef2080decdef8ff161eb6661b86933c9d82e5ba29dc602a55aba"
 
 [[package]]
 name = "smallvec"
-version = "1.15.2"
+version = "1.16.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "8ed6a63f02c8539c91a8685a86f4099661ba3da017932f6ebbea6de3f0fa7c90"
+checksum = "ba467056f1b547ed52077911161fc86985becbc60e8e1857c8a144dab0def891"
 
 [[package]]
 name = "smol_str"
@@ -693,9 +704,9 @@ dependencies = [
 
 [[package]]
 name = "syn"
-version = "3.0.3"
+version = "3.0.5"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "53e9bae58849f64dfa4f5d5ae372c8341f7305f82a3868709269343628b659a3"
+checksum = "12df2e0110f65b775f769bb17ef989067a1d931b2eb822bd4346631eeada89f9"
 dependencies = [
  "proc-macro2",
  "quote",
@@ -713,29 +724,29 @@ dependencies = [
 
 [[package]]
 name = "thiserror"
-version = "2.0.19"
+version = "2.0.20"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "09a43598840e33d5b0331f38c5e30d13bb11c11210a4b58f0d9b18a5a5eefcd9"
+checksum = "ec86235f5fcc2a73650310756d2ac5b138a5780bbbdfae3eeccec992c435ba4f"
 dependencies = [
  "thiserror-impl",
 ]
 
 [[package]]
 name = "thiserror-impl"
-version = "2.0.19"
+version = "2.0.20"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "43cbfe0cf76104d42a574802844187e84a305e531ed54455f11fbde0f10541cd"
+checksum = "bc04cd3e1236dd4a98afca4569f2deb3f120e5422a4023be2cb683f8486292af"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn 3.0.3",
+ "syn 3.0.5",
 ]
 
 [[package]]
 name = "toml"
-version = "1.1.4+spec-1.1.0"
+version = "1.1.6+spec-1.1.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "3aace63f4bbcdfc2c965b059de67119c89c4017a70d633be6c104910f67056f5"
+checksum = "920602543f0911ab71da12c50d59701da54c196d1a2bf5cb4b75667f137a406a"
 dependencies = [
  "indexmap",
  "serde_core",
@@ -772,9 +783,9 @@ checksum = "7d56353a2a665ad0f41a421187180aab746c8c325620617ad883a99a1cbe66d2"
 
 [[package]]
 name = "tree-sitter"
-version = "0.26.11"
+version = "0.26.13"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "af1c71c1c4cc0920b20d6b0f6572e7682cd07a6a2faec71067a31fa394c586df"
+checksum = "17ebdd3a5a7e28a1890b876fdbd0c3c0fe0a6336cffaa104f11b9f720c9daa29"
 dependencies = [
  "cc",
  "regex",
@@ -866,9 +877,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-cmake"
-version = "0.7.4"
+version = "0.7.5"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "164e0c4f4236ec5ceff14824a5528615cf462e100467e49826442ff57d327061"
+checksum = "d22893fac54133fdb93497efc45713d53a96d93b035288c7a8ab0c2af77c0ddd"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -996,9 +1007,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-fsharp"
-version = "0.3.11"
+version = "0.3.12"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b069005841682d258b95e9ee8cb0c0a0f16b77318ff56000504169c80690c67b"
+checksum = "87affbae0d85926cebaa1abb18660904540708ab2c9ed7547f4809e6188125db"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -1146,9 +1157,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-language"
-version = "0.1.7"
+version = "0.1.8"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "009994f150cc0cd50ff54917d5bc8bffe8cad10ca10d81c34da2ec421ae61782"
+checksum = "ca0d1bf6fdd806e43ae5198f82f527056d359def39e54e67a0f478ac09dac081"
 
 [[package]]
 name = "tree-sitter-llvm"
@@ -1182,9 +1193,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-matlab"
-version = "1.3.0"
+version = "1.3.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "8e8d8831a78547f54860dd8467166b1ab0c466d03d43c4bb447af55c024281f7"
+checksum = "97962a0daf32492453fbea1984d34c4d8460b66b95c6c04feecc4cbf1b00a984"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -1362,9 +1373,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-scala"
-version = "0.26.0"
+version = "0.26.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "de5a4a7ff23a55474ce6a741d52aaeca7a82fe9421bb982b86e98c6ac8629397"
+checksum = "24e0ab4505990bfe30051761d40a7bf4033ce5a81c9eda9e20e987a5cdc84826"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -1422,9 +1433,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-systemverilog"
-version = "0.4.0"
+version = "0.4.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "cc40d99fa6fb0a24b9eb62082b5667d40359b5da175d17d44052b3b1bf9dcca9"
+checksum = "7d9f02d7fd20691acb5edf44a782f0b9fa278d9987befb1ae597c768707b95e6"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -1510,6 +1521,12 @@ dependencies = [
  "tree-sitter-language",
 ]
 
+[[package]]
+name = "typed-path"
+version = "0.12.3"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "8e28f89b80c87b8fb0cf04ab448d5dd0dd0ade2f8891bae878de66a75a28600e"
+
 [[package]]
 name = "unicode-ident"
 version = "1.0.24"
diff --git a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/mdex_native/Cargo.lock b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/mdex_native/Cargo.lock
index 25eb529e386d..decf7e3c7a7d 100644
--- a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/mdex_native/Cargo.lock
+++ b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/mdex_native/Cargo.lock
@@ -25,9 +25,9 @@ checksum = "683d7910e743518b0e34f1186f92494becacb047c7b6bf616c96772180fef923"
 
 [[package]]
 name = "ammonia"
-version = "4.1.3"
+version = "4.1.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "68b9d3370580a12f4b7a10fdcc18b28942c083ba570e3d954fe59d10951b85a2"
+checksum = "dc6d763210e2eb7670d1a5183a08bebefa3f97db2a738a684f2ce00bd49f681d"
 dependencies = [
  "cssparser 0.37.0",
  "html5ever",
@@ -218,7 +218,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "13b588ba4ac1a99f7f2964d24b3d896ddc6bf847ee3855dbd4366f058cfcd331"
 dependencies = [
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -242,7 +242,7 @@ dependencies = [
  "proc-macro2",
  "quote",
  "strsim",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -253,7 +253,7 @@ checksum = "fc34b93ccb385b40dc71c6fceac4b2ad23662c7eeb248cf10d529b7e055b6ead"
 dependencies = [
  "darling_core",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -280,7 +280,7 @@ dependencies = [
  "darling",
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -290,7 +290,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "ab63b0e2bf4d5928aff72e83a7dace85d7bba5fe12dcc3c5a572d78caffd3f3c"
 dependencies = [
  "derive_builder_core",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -311,7 +311,7 @@ dependencies = [
  "proc-macro2",
  "quote",
  "rustc_version",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -328,7 +328,7 @@ checksum = "1ac70aa55017e108007fbaf5aa0f54b021c98f92ff8af59d42eda9da96e3dd4f"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -660,9 +660,9 @@ checksum = "0ceec5bc11778974d1bcb055b18002eba7f4b3518b6a0081b3af5f21666da9ad"
 
 [[package]]
 name = "lol_html"
-version = "3.0.0"
+version = "3.0.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "2ae574a677ef0443a0bd3c291f0cab9d1e61a3ad85a1515e3cfc0bc720d5a48e"
+checksum = "5adbb62638edf7e6bc88835cd3ea388bdd53382af42045da0e414ea78aa0c91a"
 dependencies = [
  "bitflags",
  "cfg-if",
@@ -679,9 +679,9 @@ dependencies = [
 
 [[package]]
 name = "lumis"
-version = "0.12.0"
+version = "0.12.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "dc523e370941fcff714f21a5fc629dc464b3a38c37b2568d7d4e61f1debcf44f"
+checksum = "fa35aa3a0ebd0186f7cfb30e6b83b2756cef4641ab92ea9d3ba48fd9598b3870"
 dependencies = [
  "anyhow",
  "cc",
@@ -690,6 +690,7 @@ dependencies = [
  "glob",
  "lumis-build",
  "lumis-core",
+ "lumis-wasm-runtime",
  "prettyplease",
  "proc-macro2",
  "quote",
@@ -699,7 +700,7 @@ dependencies = [
  "serde_json",
  "smol_str",
  "streaming-iterator",
- "syn",
+ "syn 2.0.118",
  "termcolor",
  "thiserror",
  "toml",
@@ -730,10 +731,8 @@ dependencies = [
  "tree-sitter-glsl",
  "tree-sitter-go",
  "tree-sitter-graphql",
- "tree-sitter-haskell",
  "tree-sitter-hcl",
  "tree-sitter-heex",
- "tree-sitter-highlight",
  "tree-sitter-html",
  "tree-sitter-ini",
  "tree-sitter-java",
@@ -791,9 +790,9 @@ checksum = "b53f577698ec4ecb8d23b052ce0a6701ae4fc8cd315417bb77ec045c01f00caa"
 
 [[package]]
 name = "lumis-core"
-version = "2.2.0"
+version = "2.3.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "524e8a66d6c1bbfb30b28d8c39c13883c91b1376b3c751fc2330f5da37646df2"
+checksum = "3ee88e1d6f9d2c10259903639c783045ad4c69e0e581171b5ce7771832366f8a"
 dependencies = [
  "derive_builder",
  "glob",
@@ -803,11 +802,22 @@ dependencies = [
  "regex",
  "serde",
  "serde_json",
- "syn",
+ "syn 2.0.118",
  "toml",
  "v_htmlescape",
 ]
 
+[[package]]
+name = "lumis-wasm-runtime"
+version = "0.1.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "dd8985a86bf502f1828df2da60eac7d3887ce7129b0d5fd33ff4ab4d3a28be9d"
+dependencies = [
+ "streaming-iterator",
+ "thiserror",
+ "tree-sitter",
+]
+
 [[package]]
 name = "lzma-sys"
 version = "0.1.20"
@@ -1008,7 +1018,7 @@ dependencies = [
  "phf_shared 0.13.1",
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1021,7 +1031,7 @@ dependencies = [
  "phf_shared 0.14.0",
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1099,7 +1109,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "479ca8adacdd7ce8f1fb39ce9ecccbfe93a3f1344b3d0d97f20bc0196208f62b"
 dependencies = [
  "proc-macro2",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1231,7 +1241,7 @@ dependencies = [
  "inventory",
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1282,9 +1292,9 @@ checksum = "8a7852d02fc848982e0c167ef163aaff9cd91dc640ba85e263cb1ce46fae51cd"
 
 [[package]]
 name = "serde"
-version = "1.0.228"
+version = "1.0.229"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9a8e94ea7f378bd32cbbd37198a4a91436180c5bb472411e48b5ec2e2124ae9e"
+checksum = "4148590afebada386688f18773da617792bf2ef03ffc1e4cbd2b1d45b023e0ba"
 dependencies = [
  "serde_core",
  "serde_derive",
@@ -1292,22 +1302,22 @@ dependencies = [
 
 [[package]]
 name = "serde_core"
-version = "1.0.228"
+version = "1.0.229"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "41d385c7d4ca58e59fc732af25c3983b67ac852c1a25000afe1175de458b67ad"
+checksum = "67dca2c9c51e58a4791a4b1ed58308b39c64224d349a935ab5039aa360942a48"
 dependencies = [
  "serde_derive",
 ]
 
 [[package]]
 name = "serde_derive"
-version = "1.0.228"
+version = "1.0.229"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d540f220d3187173da220f885ab66608367b6574e925011a9353e4badda91d79"
+checksum = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 3.0.3",
 ]
 
 [[package]]
@@ -1429,6 +1439,17 @@ dependencies = [
  "unicode-ident",
 ]
 
+[[package]]
+name = "syn"
+version = "3.0.3"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "53e9bae58849f64dfa4f5d5ae372c8341f7305f82a3868709269343628b659a3"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "unicode-ident",
+]
+
 [[package]]
 name = "synstructure"
 version = "0.13.2"
@@ -1437,7 +1458,7 @@ checksum = "728a70f3dbaf5bab7f0c4b1ac8d7ae5ea60a4b5549c8a5914361c99147a709d2"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1497,7 +1518,7 @@ checksum = "ebc4ee7f67670e9b64d05fa4253e753e016c6c95ff35b89b7941d6b856dec1d5"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1680,9 +1701,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-clojure-orchard"
-version = "0.2.5"
+version = "0.2.8"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "c3e2db28a1ab22649790656936325bdc69e992c38006258694ea39a7620e784d"
+checksum = "67b854ba5935d62a713280b867c09cae08c6ad2286895734b5550ed02122d8fd"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -1868,16 +1889,6 @@ dependencies = [
  "tree-sitter-language",
 ]
 
-[[package]]
-name = "tree-sitter-haskell"
-version = "0.23.1"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "977c51e504548cba13fc27cb5a2edab2124cf6716a1934915d07ab99523b05a4"
-dependencies = [
- "cc",
- "tree-sitter-language",
-]
-
 [[package]]
 name = "tree-sitter-hcl"
 version = "1.1.0"
@@ -1898,18 +1909,6 @@ dependencies = [
  "tree-sitter-language",
 ]
 
-[[package]]
-name = "tree-sitter-highlight"
-version = "0.26.10"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "51d5c68e5dba9c2818166330961143812b22a286e51a107a0733766b50dfc87d"
-dependencies = [
- "regex",
- "streaming-iterator",
- "thiserror",
- "tree-sitter",
-]
-
 [[package]]
 name = "tree-sitter-html"
 version = "0.23.2"
@@ -2138,9 +2137,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-qmljs"
-version = "0.3.0"
+version = "0.3.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "67445ea937cd7eadaf2f628e2e7dd234374586cc31b4d1d63dbb5f5e7f9d9b62"
+checksum = "e6ed3a7040df54fed1183801ad482139622bf9b9ec1c5f7ee36c5ece25806c58"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -2268,9 +2267,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-systemverilog"
-version = "0.3.1"
+version = "0.4.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "48b2c568cff66b5c773aa1b5b1ce1a71cb763c2a79bbd94bb2cac9db57f39741"
+checksum = "cc40d99fa6fb0a24b9eb62082b5667d40359b5da175d17d44052b3b1bf9dcca9"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -2522,7 +2521,7 @@ checksum = "de844c262c8848816172cef550288e7dc6c7b7814b4ee56b3e1553f275f1858e"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
  "synstructure",
 ]
 
@@ -2543,7 +2542,7 @@ checksum = "11532158c46691caf0f2593ea8358fed6bbf68a0315e80aae9bd41fbade684a1"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
  "synstructure",
 ]
 
@@ -2577,7 +2576,7 @@ checksum = "625dc425cab0dca6dc3c3319506e6593dcb08a9f387ea3b284dbd52a92c40555"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
diff --git a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/mjml/Cargo.lock b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/mjml/Cargo.lock
index 37bd01beb63b..4058a5033b3a 100644
--- a/pkgs/by-name/bo/bonfire/extensions/open_science/deps/mjml/Cargo.lock
+++ b/pkgs/by-name/bo/bonfire/extensions/open_science/deps/mjml/Cargo.lock
@@ -16,9 +16,9 @@ checksum = "48c757948c5ede0e46177b7add2e67155f70e33c07fea8284df6576da70b3719"
 
 [[package]]
 name = "enum-as-inner"
-version = "0.6.1"
+version = "0.7.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a1e6a265c649f3f5979b601d26f1d05ada116434c87741c9493cb56218f76cbc"
+checksum = "0359ee92f81184d7985519e474bda2a5738476334edd3746c9b1265c067afe70"
 dependencies = [
  "heck",
  "proc-macro2",
@@ -90,7 +90,7 @@ dependencies = [
 
 [[package]]
 name = "mjml_nif"
-version = "5.3.1"
+version = "6.0.0"
 dependencies = [
  "mrml",
  "rustler",
@@ -98,9 +98,9 @@ dependencies = [
 
 [[package]]
 name = "mrml"
-version = "5.1.0"
+version = "6.0.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "8f2d4de127b05e0abf5bfe406ca8c766bb16e9150b040ff1525bccc20ee7c132"
+checksum = "3a92ff9ad398a7d556481a607b912370999bc6441537c90a979c16d73c91a832"
 dependencies = [
  "enum-as-inner",
  "htmlparser",
@@ -142,9 +142,9 @@ checksum = "357703d41365b4b27c590e3ed91eabb1b663f07c4c084095e60cbed4362dff0d"
 
 [[package]]
 name = "rustler"
-version = "0.37.2"
+version = "0.37.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a5c708d8b686a8d426681908369f835af90349f7ebb92ab87ddf14a851efd556"
+checksum = "875c8fe88089b9bbc0977385e107d35bfae740c6b0734e60a1e9cc82d0017f49"
 dependencies = [
  "inventory",
  "libloading",
@@ -154,9 +154,9 @@ dependencies = [
 
 [[package]]
 name = "rustler_codegen"
-version = "0.37.2"
+version = "0.37.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "da3f478ec72581782a7dd62a5adb406aa076af7cedd7de63fa3676c927eb216a"
+checksum = "afb5848e9c4cf3796f190d9b4516523af27f3444a3af1771f20465f6586d40b2"
 dependencies = [
  "heck",
  "inventory",
diff --git a/pkgs/by-name/bo/bonfire/extensions/open_science/fetchFromGitHub.nix b/pkgs/by-name/bo/bonfire/extensions/open_science/fetchFromGitHub.nix
index f4fd2cc56aaf..f3cdffabf763 100644
--- a/pkgs/by-name/bo/bonfire/extensions/open_science/fetchFromGitHub.nix
+++ b/pkgs/by-name/bo/bonfire/extensions/open_science/fetchFromGitHub.nix
@@ -2,6 +2,6 @@
 fetchFromGitHub {
   owner = "bonfire-networks";
   repo = "open_science";
-  rev = "39c15d0efae5150a31ebe735fa30111e560ad703";
-  hash = "sha256-5sMq114uQIDg5+8YembvbsoJshP83MMyuJapwJ4aA94=";
+  rev = "9d2d651076960afa4ae2611d81300432f157cb9f";
+  hash = "sha256-FDLSvvU76yF1KNfNMqd5e+1VJY+taNkEkQppy9hva0s=";
 }
diff --git a/pkgs/by-name/bo/bonfire/extensions/social/deps.nix b/pkgs/by-name/bo/bonfire/extensions/social/deps.nix
index 9396ffd5c461..23f07a869aa6 100644
--- a/pkgs/by-name/bo/bonfire/extensions/social/deps.nix
+++ b/pkgs/by-name/bo/bonfire/extensions/social/deps.nix
@@ -11,6 +11,7 @@
   rustlerPrecompiledOverrides ? { },
   stdenv,
   pkg-config,
+  sqlite,
   vips,
   writeText,
 }:
@@ -86,6 +87,7 @@ let
             then
               dest="''${dest%.dylib}.so"
             fi
+            dest="''${dest#lib}"
             ln -s "$lib" "priv/native/$dest"
           done
         '';
@@ -421,8 +423,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "activity_pub";
-              rev = "62cb53d56f60d9e02f6b87db20fdb2ac99fc974d";
-              hash = "sha256-loGRcaE9FwPZVE3duaCHYgbFjRxyHQ5NRFdjQPOgHGE=";
+              rev = "12995d5d7d50fdffa42df37f7e06bcf9c2e348bb";
+              hash = "sha256-Ebf1xbUxPqodSXr4GNxyH8d6EQcZ0/hCzlwOm6JcPLE=";
             };
 
             beamDeps = [
@@ -543,7 +545,7 @@ let
 
       bandit =
         let
-          version = "1.12.4";
+          version = "1.12.5";
           drv = buildMix {
             inherit version;
             name = "bandit";
@@ -552,7 +554,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "bandit";
-              sha256 = "84513318c5752a2a8017664450f889b47fae5d53d64698ddf1e4fb09a7449e8d";
+              sha256 = "c5684ca062fa407cac115aec3256383f3e2ec9fdced7904d59cf5a7bb7ed6181";
             };
 
             beamDeps = [
@@ -660,8 +662,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_api_graphql";
-              rev = "06fc4e9def2771bf76214a2d3682db5997236ca7";
-              hash = "sha256-SwiKl+gnC8FY/OJ5JQJRIOFfKcL/61u5tjNzRuGums0=";
+              rev = "7a99549d0310dd3f1dc8eb82b0e6dfff4b23568f";
+              hash = "sha256-Wm5X1JvXEXhZBaDP7uZCcIBEw+bm6hfcGQpCcEcUEj8=";
             };
 
             beamDeps = [
@@ -695,8 +697,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_articles";
-              rev = "4ef9a9bd3eab6c0b72a9e2225c9aae5554c1fb49";
-              hash = "sha256-An1PouOT5yDtetGWCMZLKqIfHTr7Z0KTZEKZ/tQVpgg=";
+              rev = "16545d89341393bcec1720da49b53a7130094997";
+              hash = "sha256-0zCRSzhJxkzuaua+F9l3MZAC2/7GWpA24gZFZDG8Nd8=";
             };
 
             beamDeps = [
@@ -720,8 +722,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_boundaries";
-              rev = "af1014493a021aaeb079da465d363d0dda3e2492";
-              hash = "sha256-OCnohkCplbM6MGZPGcIlaG+d7HPV/mRyx495Q5978XE=";
+              rev = "458d8df0fea5407112492ac6e5194af2f29391ee";
+              hash = "sha256-GaNvYadGW4Gi395dnbXhExNY3qTRGGA98ZSeaaKsJcE=";
             };
 
             beamDeps = [
@@ -751,8 +753,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_classify";
-              rev = "5e3612b7317a39ab38dbe8a20c21a0c119954aea";
-              hash = "sha256-hbTnYrrujA2mWqf+L80846STk7yYv3YMPBFpyudAGJU=";
+              rev = "d87fc18fea22dde2d25cb37380d369eb31e2958c";
+              hash = "sha256-NeZg+XGgDv8kaRrC35+Mt1eKZRA/XOrh4XuBFZrzf7U=";
             };
 
             beamDeps = [
@@ -782,8 +784,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_common";
-              rev = "784f6408a2e48fe434d7aec475918fef7bb2a914";
-              hash = "sha256-TXjwLFc0XToKZQgseiFIa59LqjNtuY3JFhJURnY4hzI=";
+              rev = "da9ec206f375cd5dcbb3afb46ea419c4f3711481";
+              hash = "sha256-qtW6rXuKvBqcba9aPVzhTLBAnhrurKehXqNvGHf836s=";
             };
 
             beamDeps = [
@@ -856,8 +858,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_community_rules";
-              rev = "1c92b7e4588667a12c66360f78495f2443779231";
-              hash = "sha256-YwJbsTT+kaRpxadl29sWsN2briOjaF1r9kPaPCBXMHM=";
+              rev = "0cf91b5cf7c481b481023cbaf652bb86c825c720";
+              hash = "sha256-WOqIj+KFWmm4OJwwimoOVhFujwm1XZp97bjy7TvayN0=";
             };
 
             beamDeps = [
@@ -969,8 +971,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_data_identity";
-              rev = "5b42fb6528608e5fefa116df26689d04608eec4c";
-              hash = "sha256-KrXuRIWU/XAld3QD0TZ5yofT0/7gW6XA89n6v5DLo3k=";
+              rev = "19f53cc718203fb1ffd6dfd6862844faf7e0f303";
+              hash = "sha256-7LiDdD/J1F6F5+/Rrgi+jAdzDXZD2V2ZWFPCyC21JNQ=";
             };
 
             beamDeps = [
@@ -995,8 +997,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_data_shared_user";
-              rev = "5692cb1e9dc4be23a86f75e3412fe3e3227c7bb5";
-              hash = "sha256-06HE0IYCHQWy/PoirKuPSQvIsc9PXbI9UWtEO0tYDfk=";
+              rev = "3964e377ca53fc1dec8e08e73688b21dfc1ef3f5";
+              hash = "sha256-6N83ryUkyzhkozQYvmO3555l7KerYIDNo62YLpCZ24c=";
             };
 
             beamDeps = [
@@ -1018,8 +1020,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_data_social";
-              rev = "8f7c9312619e0475aa5a9184d31a3709f0003c87";
-              hash = "sha256-FYWv/qroRmB0EqgHkKcgRkv1pIC66ex8hK6MlpY4oCM=";
+              rev = "345091d5606b12158386f79e3f606273142db4eb";
+              hash = "sha256-Pzg2l3Oe0U62nFFn24vZGA4RXekt2BqLBgMPkM0XbB8=";
             };
 
             beamDeps = [
@@ -1046,8 +1048,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ecto";
-              rev = "b8e1a5b0cfbed53daa234c06cc2fb7216e789305";
-              hash = "sha256-KFTBH7/ufkCpkS0P61zZKDzWZLy6LUyOSpR0ibGh3CQ=";
+              rev = "0093733aef20560a2651ea0144e869ced08df88f";
+              hash = "sha256-5bJetvGRLw9iU9BfKhmLfsAoEBI+Wedp9sGG3ZvTtLE=";
             };
 
             beamDeps = [
@@ -1069,8 +1071,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_editor_milkdown";
-              rev = "7be2ebec1654f3a3182eb718484845239b7d9abe";
-              hash = "sha256-y+7Mxk081itWg0h9uv4HSStqA6tDErFB6mTDiFauNZk=";
+              rev = "40e40c6bd656867b3d45de969169300694327f3b";
+              hash = "sha256-y5VywMqW4rDWSdxc24zA35aRovzqh2Z84ubM4Pf1iuI=";
             };
 
             beamDeps = [
@@ -1117,8 +1119,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_fail";
-              rev = "7fa5700a7fc8432722fdf680b1780becbc241044";
-              hash = "sha256-BRx0qtoXscgVTWdIkUhYCeNUBGm0arzMwfvYpNZoovU=";
+              rev = "ae3b337ee0deabb77f45ca3e47865673aba581e2";
+              hash = "sha256-iaoKkXqAU9QXC6Pjpc068WIL4ji9TpbaIiYI8s/eXIY=";
             };
 
             beamDeps = [
@@ -1139,8 +1141,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_federate_activitypub";
-              rev = "30ded0da0d885b83a5286e18954f9e4814c6a6a5";
-              hash = "sha256-cZKG3f+no5ytkx5Eb9ey8qpkDq/If/6zRLdLI2sBdnQ=";
+              rev = "74999a462a07f7e4719e77edffa99e363474b207";
+              hash = "sha256-5Y5nomT+42u24sq3BRwbAURzEfdEN+KxSyNs4iNOqtg=";
             };
 
             beamDeps = [
@@ -1172,8 +1174,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_files";
-              rev = "6e9c49f07b42d0a8287d1647512badb300540ddc";
-              hash = "sha256-rFYsq7P/0dkiegyenoN6daYFiodSk9KoNatnaxtJpv0=";
+              rev = "47077869996ed55bc1943e665aa6c10e5927feef";
+              hash = "sha256-mMG1IW3LCs7nQ3Pof1BeU8yWrz0bIN5clJTW7uHrYkY=";
             };
 
             beamDeps = [
@@ -1181,6 +1183,7 @@ let
               bonfire_ui_common
               bonfire_epics
               twinkle_star
+              faviconic
               unfurl
               entrepot
               entrepot_ecto
@@ -1189,7 +1192,6 @@ let
               mogrify
               sweet_xml
               sizeable
-              faviconic
               bonfire_api_graphql
               image
               evision
@@ -1212,8 +1214,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_geolocate";
-              rev = "2db7748f6811c460f00656563d2cea34b30f8200";
-              hash = "sha256-bTxG4i1GtC1gQ6y6lG7PnLqFo+lKUAp4KkpyOGpa04k=";
+              rev = "8d1b555490308f77b9713c32795a5d8160a8eece";
+              hash = "sha256-gozxMYDOZlGVXAtgJdeCunXb4fqt7LcGxO0NVGpcJk8=";
             };
 
             beamDeps = [
@@ -1245,8 +1247,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_invite_links";
-              rev = "e301eb16017ea8f5086d307a38160daafe19918f";
-              hash = "sha256-tRdmtT3a2zzE1OrHl9jq2GV8yT2ceRBdNfntHP/oMWk=";
+              rev = "02f775a79b39ae36fb514bfda4b43560b82f7993";
+              hash = "sha256-JZJvTHVMHwRHT3fh3zdpKYMMEiXI8KktTgw0i67hnbM=";
             };
 
             beamDeps = [
@@ -1270,8 +1272,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_mailer";
-              rev = "4ee19a4a1acb98f8cb4c8c03d3cc721a4b185e28";
-              hash = "sha256-kCSQ7AZLcXBagbvcETB+RZJn+yvoE/zZ+jKLUfKpmn0=";
+              rev = "8b62a8c92410d4c7cf76f62a37b4ee5b3167521a";
+              hash = "sha256-vNVRe04NU9nzqUvRbglSxz9xGvqVPUTgbfYlyskyGvE=";
             };
 
             beamDeps = [
@@ -1304,8 +1306,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_me";
-              rev = "59211c8985097a950c40e0f5374e0f8ecf83ebed";
-              hash = "sha256-x4WyZKqdMjXst1WEvQWLrKpwU5LdYhCh8+5efGhjsF8=";
+              rev = "24afd5813a81a26d5682893b5d198adbcbae00d1";
+              hash = "sha256-QUPNKfx+6qVI/xHDz+9Ch3aSnzoYPA9knExzX8kxmRw=";
             };
 
             beamDeps = [
@@ -1343,8 +1345,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_messages";
-              rev = "d0ee236cdec7cf0931acc16605da2a18037710ad";
-              hash = "sha256-l3ltAxvqENoPp2FmMq9P9WbL7g5XsvIsNXwj7UI3p/s=";
+              rev = "c0487b305fc06b21a8fb0baad6056713ed24ff37";
+              hash = "sha256-jo/2LoqauIQyF9XbqtkIQ+mau3BFdu8d48BXM2Vu+/8=";
             };
 
             beamDeps = [
@@ -1375,8 +1377,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_notify";
-              rev = "6d0fe439399d8c1b970d8044e503ed980d9bda3b";
-              hash = "sha256-zepRoPOMyxWjD/pzLaa8BhpHJP9pmQbCliYfA5ASeOA=";
+              rev = "82290410f176fe4b9512ac8ed71c1cfaa274c731";
+              hash = "sha256-2tMAkr9yc2KRS0pX+0jAEZSm+WSWquBxm58pTz0eR1c=";
             };
 
             beamDeps = [
@@ -1409,21 +1411,21 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_open_id";
-              rev = "e6beb086ebb8e8b37be8b526c4a9abb50a3c4536";
-              hash = "sha256-5w9tdI7SHWoE1Om09n4CuVBDtIUEjj7svAFh+ptSvAU=";
+              rev = "8a108f671d658d93bab8c527205ef8153c5ea045";
+              hash = "sha256-x0EK3G0wq7F/d14SWt5uMEoJBXnMfvnil4aln+8k/8Q=";
             };
 
             beamDeps = [
               bonfire_common
               bonfire_ui_common
               bonfire_me
-              boruta
               faker_fork
               jason
               nebulex_distributed
               nebulex
               openid_connect
               plug_crypto
+              boruta
             ];
           };
         in
@@ -1440,8 +1442,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_poll";
-              rev = "854da79f806f4ab544792082326efc3851409ce7";
-              hash = "sha256-cZa/GbZLzF/vntjC9MfCr3+CydkoLsFZ18GUWsXWUwg=";
+              rev = "26f0669c84de80c46227176305a34ab89bd7ecee";
+              hash = "sha256-WtoRANHcs44furjok3R9uZUnPKWY/XD1tgT4TW9+ggk=";
             };
 
             beamDeps = [
@@ -1470,8 +1472,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_posts";
-              rev = "268952434c7acc55b8fabea2d189fdaf8359ef98";
-              hash = "sha256-9ZgPyxTwMaY4vUSbjo4KIZme81vqhQphwfk3hZ/ZN1M=";
+              rev = "2336f1521be66db62bda0c87af5d226b04e40af7";
+              hash = "sha256-N30hXtHOZudpVqmHcwjTh6DWJsrd1a4TCRO+x4pt9WU=";
             };
 
             beamDeps = [
@@ -1502,8 +1504,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_search";
-              rev = "96959704db1986d8a8a1c864d5395f3456bc1fdf";
-              hash = "sha256-dXBHzRE5avWQtIdu7jnYbN49XNpizrOkmu3fgjeNx8o=";
+              rev = "41f329869dd8f4288d415baf6d1b6c371e3ca167";
+              hash = "sha256-z576hy7GKKa2O8UZYPL6GuCSVpazEMUYnSPNPvEJH9M=";
             };
 
             beamDeps = [
@@ -1538,8 +1540,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_social";
-              rev = "3e69c22fe43e75b32556a9cf33ad7b86a35ca274";
-              hash = "sha256-9mssjVfh7b96SqtEH6Bw22Ok/nkoqeVwl6eEZgYOiK4=";
+              rev = "438dd72cf7dcdfbdee2062763ca7e0d6da5918c3";
+              hash = "sha256-9QAp1l4jE+kejAD0blIwZGMzuy/SbDyZ7UslNYQRog8=";
             };
 
             beamDeps = [
@@ -1577,8 +1579,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_social_graph";
-              rev = "a93432ddb163e0f687a31fc0ea6f7575ff41ef5a";
-              hash = "sha256-f16VCELjF+5cuG7TeGX0Ev+i3FwhpIHJBslzzCDXQTs=";
+              rev = "9fa54e851fdf3d829875360faef0c5d60b9a8b21";
+              hash = "sha256-OP8VqKJtLea/OVwH0NKgENL4KI+ud1Ky8bvvCYa9Hng=";
             };
 
             beamDeps = [
@@ -1611,8 +1613,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_tag";
-              rev = "fbe09ace6cad298e751dbca815648d76dc84771a";
-              hash = "sha256-7rSN0Bwgl1BpEDCXrfhuCOaux22SbX0/UmAYF+0BeHY=";
+              rev = "a0c4eeef60bfbf242a3b3e88dddc5309c4cd2fe9";
+              hash = "sha256-05WgCvKoIZk2ubYfHhuRIrYlRsh0dfHFd/Kmpta4ZHE=";
             };
 
             beamDeps = [
@@ -1643,8 +1645,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_translation";
-              rev = "afcda6c26533d8ea99079cc2c370bbc240e92077";
-              hash = "sha256-iJtiGrdd5WxiVR3UrPYfk97tOWClyVgwr2tK32Oa+3k=";
+              rev = "28bf2e195d20db659744904883fc15a08312e1c3";
+              hash = "sha256-9cZ5GToZ7PIl1XqlsTzx/cqnqXhNshoBgwxUT0YfjRk=";
             };
 
             beamDeps = [
@@ -1668,8 +1670,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_boundaries";
-              rev = "296853fb5ff6df9f7d0c44500a64bb5cb12f5ffd";
-              hash = "sha256-/Axn65EXIVSCAGXRbRIxdhUg3fT+gAjo5IWuekAq/3Y=";
+              rev = "dc271c1d4b5ab9a315d443f1e712105c7a068de4";
+              hash = "sha256-fjIdOr6AvXfokaxxyZxqG+IY08ei6GZdfuqKZT10q28=";
             };
 
             beamDeps = [
@@ -1694,8 +1696,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_common";
-              rev = "bcebf6bcaf7dacc828d5e62f07c29d9006976743";
-              hash = "sha256-+cspzw6kB92xEahchpGiKEECgfuzFCRSBjfquw7qgEU=";
+              rev = "fb37e8245498d37bf95c65318ecb4ddb292a3ee4";
+              hash = "sha256-JxptvnrfFb3SEryFU9FoINfZZ1q+EpTCfhGlk9EDdEI=";
             };
 
             beamDeps = [
@@ -1752,8 +1754,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_me";
-              rev = "49e42ba490e717a4e4d294f08f0a75d6934911df";
-              hash = "sha256-PaKLstjZrgJ2S7AfOv5kn9e7HVMljMG4jOvM8X5Pkvo=";
+              rev = "8e6816dc2e8d9418ec5476ee4d71ad781b4cdcf8";
+              hash = "sha256-ad0wTYiU0GrJeeoDyjU/mhh6HrqQoFz8ssbh2QM6Wus=";
             };
 
             beamDeps = [
@@ -1789,8 +1791,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_messages";
-              rev = "1e586d8e7686f380d8094efb69890ff4ccd7a24c";
-              hash = "sha256-NGcYJWF1IhwXCRkcr8Ov0KA7yqxepO5/HX9m2FrNYMY=";
+              rev = "f1c9200d2ebfb8eb17af14fd63a5e37692be240f";
+              hash = "sha256-Na8WqIQRWoYa3ifAWxbyjgxPqk5wuZJwYriWTF96vjQ=";
             };
 
             beamDeps = [
@@ -1821,8 +1823,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_moderation";
-              rev = "ec31726a89240ec12c171ef8524e20e58da71679";
-              hash = "sha256-2SjwHJX8BYdgvvH8TV/o+pu1HEqzz3XAv2rB0iEsiHo=";
+              rev = "0907606a0fb37b5daac531bc03a3ec5997af5bfa";
+              hash = "sha256-y/GVGl7hOyWOuaHbdYo1P6Kgy0QD/rfvg9iJOhpCZ7M=";
             };
 
             beamDeps = [
@@ -1852,8 +1854,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_posts";
-              rev = "3f95a0b3c2a45bbf1c886708a401edf88fd3cb07";
-              hash = "sha256-Rnu8SCSRw7MVm/atdgK/9r5jno0AED7lUvl3Z7xsrlY=";
+              rev = "47e90a1ce7a7d502701bfce901e09dc77ef2334e";
+              hash = "sha256-6IzMuK06lC1RLmp9TYXq5nkFrFVmSvqfQaJdPu85QOc=";
             };
 
             beamDeps = [
@@ -1883,8 +1885,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_reactions";
-              rev = "47be6b27ef9411d649bb03a4798a6395d7c93f07";
-              hash = "sha256-zlRSiWLjHIqxiL+35Vd9ny6SMuL7qUTGnAoPXp8F1G8=";
+              rev = "18d5055355e969ac8b847b9ba58c7f53fcff602a";
+              hash = "sha256-6WIPJH33pjQXaNUQMLmWn45kb+jFmif930Sh9TMEQtE=";
             };
 
             beamDeps = [
@@ -1915,8 +1917,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_social";
-              rev = "0f938e8af2da41df2085c0ea36fabb0565dc341c";
-              hash = "sha256-sGtohUye3EI2Qw+EeKZx0CJHc0sUDoW89nlqjXjcS/Y=";
+              rev = "771a25d4cb8045996a8ad706c8980ac2ca67b875";
+              hash = "sha256-JXeny24Tp7Ts6LuGGM9Q5e/64UoJ7RuCpEdUo1P03vE=";
             };
 
             beamDeps = [
@@ -1949,8 +1951,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "bonfire_ui_social_graph";
-              rev = "52b4478aa6b49c244a7acc1d871ebe6f41e78df4";
-              hash = "sha256-efXGRnqjzu+W19z3rergDYWeGJWc+Zn5B1xJOJd3WQs=";
+              rev = "bd698e6d659dd7aa5cd27064cc66be7f7c46e934";
+              hash = "sha256-LpXVgmmVtxQh3QE71QhLuEiX3DKPE0jh2fdCnGuEL34=";
             };
 
             beamDeps = [
@@ -1970,7 +1972,7 @@ let
 
       boruta =
         let
-          version = "3.0.0-beta.4";
+          version = "3.0.0-master";
           drv = buildMix {
             inherit version;
             name = "boruta";
@@ -1979,8 +1981,8 @@ let
             src = fetchFromGitHub {
               owner = "malach-it";
               repo = "boruta_auth";
-              rev = "8fad18ab45b2f2022c4441910d5a146b79879acf";
-              hash = "sha256-ogC8qKiUN/+hit7Rr98XHODB9PvBKueVlojyFzYkGYc=";
+              rev = "cfdb52d742f37bfc146df659bb9f651018197ad0";
+              hash = "sha256-iQG1/leec3xJySUMaJ14A/s1M+CE76JzeCwl+m/vifw=";
             };
 
             beamDeps = [
@@ -1996,7 +1998,6 @@ let
               phoenix
               plug
               postgrex
-              puid
               secure_random
               shards
             ];
@@ -2077,7 +2078,7 @@ let
 
       castore =
         let
-          version = "1.0.20";
+          version = "1.0.21";
           drv = buildMix {
             inherit version;
             name = "castore";
@@ -2086,7 +2087,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "castore";
-              sha256 = "940eafbfd8b14bee649f083bc11b3b54ec555b54c3e4ea8213351ff6fee39c10";
+              sha256 = "e42e22723e25dbd46876d056a03f685513d6e98f6b5e555dc551321decd76c5c";
             };
           };
         in
@@ -2166,6 +2167,23 @@ let
         in
         drv;
 
+      circular_buffer =
+        let
+          version = "0.4.2";
+          drv = buildMix {
+            inherit version;
+            name = "circular_buffer";
+            appConfigPath = ./config;
+
+            src = fetchHex {
+              inherit version;
+              pkg = "circular_buffer";
+              sha256 = "bc5f4ba112bce88aa4692427a8b23aa5baddf7c810d5dc3e7696f398194f104e";
+            };
+          };
+        in
+        drv;
+
       cldr_utils =
         let
           version = "2.29.7";
@@ -2358,23 +2376,6 @@ let
         in
         drv;
 
-      crypto_rand =
-        let
-          version = "1.0.4";
-          drv = buildMix {
-            inherit version;
-            name = "crypto_rand";
-            appConfigPath = ./config;
-
-            src = fetchHex {
-              inherit version;
-              pkg = "crypto_rand";
-              sha256 = "ad1862fd3e1c938f60982902632474868ea96901d75dd53f0ec32dd55e123549";
-            };
-          };
-        in
-        drv;
-
       ctx =
         let
           version = "0.6.0";
@@ -2531,7 +2532,7 @@ let
 
       deps_nix =
         let
-          version = "3.1.0";
+          version = "3.1.1";
           drv = buildMix {
             inherit version;
             name = "deps_nix";
@@ -2540,8 +2541,8 @@ let
             src = fetchFromGitHub {
               owner = "code-supply";
               repo = "deps_nix";
-              rev = "102a5e657cc653fbf5b578555461c2c17e33a1fb";
-              hash = "sha256-cNmn8iKinLjPvetwFEOtSI7ZtNWY7DVRcwvzlBxaWiY=";
+              rev = "8ecd7ff6ab480fb8ee10768d60c7bb8e08978c29";
+              hash = "sha256-i3pMoWrKzBRZo77xFcCmjck4BngChPO8xPNTokuSVIk=";
             };
 
             beamDeps = [
@@ -2610,7 +2611,7 @@ let
 
       ecto =
         let
-          version = "3.14.1";
+          version = "3.14.2";
           drv = buildMix {
             inherit version;
             name = "ecto";
@@ -2619,7 +2620,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "ecto";
-              sha256 = "24b991956796700f467d0a3ef3d303138a3ef9ddddf8b98f43758ee067b20a30";
+              sha256 = "25d60b8c816a07d19d85b80bdf60978bd8b102209dda198d768cd7c6745339a6";
             };
 
             beamDeps = [
@@ -2756,8 +2757,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "ecto_sparkles";
-              rev = "02e90d74978582774d92b32673813d2baa6eb498";
-              hash = "sha256-8bLJI/OsRKGvhzcfaawbE1QH4GTIkq+1dRAqumKv714=";
+              rev = "1586f50a7628369d2dc8367aaa33b853c478d3d9";
+              hash = "sha256-4mnWPM0j0odHv39cETxsijUmwjT7ltjlmTUmmcP8JJ8=";
             };
 
             beamDeps = [
@@ -2885,8 +2886,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "ember";
-              rev = "226288ccb2addde9e1e2753081129043f4c8c57e";
-              hash = "sha256-O9tb/WasaedE6+rz7hvuJ4/i2M5IohIVi8QG8F+obTM=";
+              rev = "151925c7d9525588e58c3f61f8b0f8c2c9e9106c";
+              hash = "sha256-ssUM9tBs1sJfiCcswfaLtEClYEKLKPTZ05SYOWwDWTQ=";
             };
 
             beamDeps = [
@@ -2896,6 +2897,7 @@ let
               bonfire_mailer
               bonfire_epics
               bonfire_ecto
+              bonfire_fail
               bonfire_data_assort
               bonfire_boundaries
               bonfire_ui_boundaries
@@ -2920,15 +2922,18 @@ let
               bonfire_tag
               bonfire_classify
               bonfire_notify
+              bonfire_files
               ecto_sparkles
               needle
               needle_uid
               needle_ulid
               ex_ulid
               untangle
+              iconify_ex
               entrepot
               entrepot_ecto
               nodeinfo
+              emote
               paginator
               voodoo
               paper_trail
@@ -2967,7 +2972,6 @@ let
               sizeable
               geo
               recase
-              emote
               uniq
               rustler_precompiled
               decimal
@@ -3001,10 +3005,11 @@ let
             name = "emote";
             appConfigPath = ./config;
 
-            src = fetchHex {
-              inherit version;
-              pkg = "emote";
-              sha256 = "d11219eb76966b0f38adb5ad12eef8dc6c7bb3929cfcdcd4ce9deb2bf784a0ce";
+            src = fetchFromGitHub {
+              owner = "bonfire-networks";
+              repo = "emote";
+              rev = "6b5ed4f25e92538f9b0c3b028019c1ad4587f69d";
+              hash = "sha256-zMkmChLpAGK+nRdbUfpHViEIMhaJH3t6zswQ3HIDwRY=";
             };
 
             beamDeps = [
@@ -3025,8 +3030,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "entrepot";
-              rev = "c75704d8b4b76dbd2277b52822fa77ec8dc207aa";
-              hash = "sha256-sFLvmdAThsdTpVs+ThhwxR7zuZgMbye+pQSE2Y+80do=";
+              rev = "87be606ad3a18ec8556f7a572c65e08cec25a367";
+              hash = "sha256-a+AurYY7RLAhWJDTd4AK+DSPHgQTPCHnQKT40nV3DcE=";
             };
 
             beamDeps = [
@@ -3134,6 +3139,28 @@ let
         in
         drv;
 
+      ex_ast =
+        let
+          version = "0.13.1";
+          drv = buildMix {
+            inherit version;
+            name = "ex_ast";
+            appConfigPath = ./config;
+
+            src = fetchHex {
+              inherit version;
+              pkg = "ex_ast";
+              sha256 = "bd15f68cde5ec945b859bd67416f26cf5499f1aef9b067eb2163ed244c7e703a";
+            };
+
+            beamDeps = [
+              jason
+              sourceror
+            ];
+          };
+        in
+        drv;
+
       ex_aws =
         let
           version = "2.7.0";
@@ -3501,8 +3528,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "ex_confusables";
-              rev = "72826ede5b66ca0a1d1cdeb0c55085061a928ccb";
-              hash = "sha256-K57eAhRSwH/FNWNusikrGwGm3DZpdPoCC2d71xzap8g=";
+              rev = "20aae9dc53d825e75cc1b1e9b0bced0793056846";
+              hash = "sha256-p9rHKj7gXd9Uy5YQR3h831r+Z/Gdi/YkbiCK2X5hpKs=";
             };
           };
         in
@@ -3687,7 +3714,7 @@ let
 
       exla =
         let
-          version = "0.13.0";
+          version = "0.13.1";
           drv = buildMix {
             inherit version;
             name = "exla";
@@ -3696,7 +3723,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "exla";
-              sha256 = "781ec0231c4bbce87c1dc84cab4ae63ad763f03b2115e5d9b5481a97fbbe3ce5";
+              sha256 = "6249be89b4f9c9a544af4ca90353a5d4f1a63c6f1b84ab2e22327c9dc473fbf3";
             };
 
             beamDeps = [
@@ -3792,17 +3819,18 @@ let
             name = "faviconic";
             appConfigPath = ./config;
 
-            src = fetchHex {
-              inherit version;
-              pkg = "faviconic";
-              sha256 = "8ad360f59111744f11572a82c7d12b5c6ecff2a7c0661b75a1d50c2dc8c0269c";
+            src = fetchFromGitHub {
+              owner = "bonfire-networks";
+              repo = "faviconic";
+              rev = "e113ef1b07f5ec1987024a255bb99f01e2d3384b";
+              hash = "sha256-tszmrmFzjHCcEewMvK9RgBMPYFbSG0sNSz9NCOPZ1eU=";
             };
 
             beamDeps = [
-              floki
-              process_tree
               req
+              floki
               untangle
+              process_tree
             ];
           };
         in
@@ -4265,7 +4293,7 @@ let
 
       html_sanitize_ex =
         let
-          version = "1.5.2";
+          version = "1.5.4";
           drv = buildMix {
             inherit version;
             name = "html_sanitize_ex";
@@ -4274,7 +4302,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "html_sanitize_ex";
-              sha256 = "807dc922a7ce3c388dd888e22550e25600e10a4fcb4433c291240ea17b18d1ad";
+              sha256 = "354014f1a0b39bb2e0fd1005a3cab52fd7c4fd4b71a31ba8bef0fe2c55020364";
             };
 
             beamDeps = [
@@ -4357,22 +4385,24 @@ let
             name = "iconify_ex";
             appConfigPath = ./config;
 
-            src = fetchHex {
-              inherit version;
-              pkg = "iconify_ex";
-              sha256 = "5efa322d905d27c988d7d6ba24af63862045e856e09b134c4ba083c5e235e552";
+            src = fetchFromGitHub {
+              owner = "bonfire-networks";
+              repo = "iconify_ex";
+              rev = "9727d0b5e6fb76d345340030710e3fd091d4b169";
+              hash = "sha256-2wo5v5ya1LPBYzq7zWLsZE6VteZvteVMs4irH8Oregk=";
             };
 
             beamDeps = [
-              arrows
               emote
-              floki
               jason
-              phoenix_live_favicon
               phoenix_live_view
-              recase
               surface
+              phoenix_live_favicon
+              recase
+              arrows
               untangle
+              process_tree
+              floki
             ];
           };
         in
@@ -4396,7 +4426,7 @@ let
 
       igniter =
         let
-          version = "0.7.9";
+          version = "0.8.3";
           drv = buildMix {
             inherit version;
             name = "igniter";
@@ -4405,10 +4435,11 @@ let
             src = fetchHex {
               inherit version;
               pkg = "igniter";
-              sha256 = "123513d09f3af149db851aad8492b5b49f861d2c466a72031b2a0cbd9f45526f";
+              sha256 = "afc5e3848d885e680da5c3b65e5e7717555a08cd12305190ff2be76427af39ff";
             };
 
             beamDeps = [
+              ex_ast
               glob_ex
               jason
               owl
@@ -4602,7 +4633,7 @@ let
             name = "lazy_html";
             appConfigPath = ./config;
 
-            nativeBuildInputs = [
+            buildInputs = [
               lexbor
             ];
 
@@ -4692,7 +4723,7 @@ let
 
       lumis =
         let
-          version = "0.6.2";
+          version = "0.6.3";
           drv = buildMix {
             inherit version;
             name = "lumis";
@@ -4701,7 +4732,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "lumis";
-              sha256 = "c58c28580574fb080b1e9f68e889fa4d26df7553b57e171a78e8424fe7f2603b";
+              sha256 = "c0b3dd853f5d44a604202a732fe8c4d0575c4cca263d4e2b4a6f7794d00fab6e";
             };
 
             beamDeps = [
@@ -4969,7 +5000,7 @@ let
 
       mdex =
         let
-          version = "0.13.4";
+          version = "0.13.5";
           drv = buildMix {
             inherit version;
             name = "mdex";
@@ -4978,7 +5009,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "mdex";
-              sha256 = "915e579df919923c0685e6ea9851cf6e4a346d014795f03ce5a1a9c52455192b";
+              sha256 = "c57409fb6b34fbc58fbce0a6da670c9a4b5a2e94f86abdc56e9e213ed74620f2";
             };
 
             beamDeps = [
@@ -4995,7 +5026,7 @@ let
 
       mdex_native =
         let
-          version = "0.2.6";
+          version = "0.2.7";
           drv = buildMix {
             inherit version;
             name = "mdex_native";
@@ -5004,7 +5035,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "mdex_native";
-              sha256 = "eaaf2af27162c9879f5aef66344101dadf1898e71ea6ac9eb811c8d92d8e49ad";
+              sha256 = "05efa68775644ef6be6109f76c1f5f8778ff7e7ed9fe4a03541758158172bc77";
             };
 
             beamDeps = [
@@ -5145,7 +5176,7 @@ let
 
       mjml =
         let
-          version = "5.3.1";
+          version = "6.0.0";
           drv = buildMix {
             inherit version;
             name = "mjml";
@@ -5154,7 +5185,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "mjml";
-              sha256 = "e8878f1aabd162c21fc2ae588f6be015ed14dd98400ba9fc67d1dca1e6a10da5";
+              sha256 = "7bd24ddf52f84b99954cdd91044e183d114fbf4eccda53e97c3e099d5b3ac7ab";
             };
 
             beamDeps = [
@@ -5372,8 +5403,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "needle";
-              rev = "502c72ae628cf1e2458a3cbdb499ec6be048ce33";
-              hash = "sha256-dNOmbwhAUhvpmebgUVhiEYP9xCsLUZabO8mQRjMcckc=";
+              rev = "2aeb6613038a92cb97e139a44fb3937c7c9beace";
+              hash = "sha256-1Mj4s8tBh3q2j0fsZWGE9PtjrkKbGZ7zF6FFWPlgGeQ=";
             };
 
             beamDeps = [
@@ -5398,8 +5429,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "needle_uid";
-              rev = "ca0cd30a880fd5d2ef856763c1b8f1af603a7f06";
-              hash = "sha256-dn9XnodcI3BJAv46nUV1As/AKCAxXQ25DBRpHS8eXBk=";
+              rev = "12325d004950144cb910d3eb3a79152474f4abf0";
+              hash = "sha256-9iDUHcH5LUDACZHYnkDEbiPx8+VeY10iYw11jGgZKfI=";
             };
 
             beamDeps = [
@@ -5613,7 +5644,7 @@ let
 
       oban =
         let
-          version = "2.23.0";
+          version = "2.23.1";
           drv = buildMix {
             inherit version;
             name = "oban";
@@ -5622,7 +5653,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "oban";
-              sha256 = "8e5f0cec5abecce78dd08cb14dc5438db90ec3884987b44773ce76fe60dd3f81";
+              sha256 = "a9855b9f5d87e31de3e2f46731b163f372e329613892a56c5b2aacceb50ed508";
             };
 
             beamDeps = [
@@ -5638,7 +5669,7 @@ let
 
       oban_met =
         let
-          version = "1.2.0";
+          version = "1.3.0";
           drv = buildMix {
             inherit version;
             name = "oban_met";
@@ -5647,7 +5678,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "oban_met";
-              sha256 = "5c81fd33beeb172603cf83bea760298eeb8709d584fbe79ae2d07b09917d6110";
+              sha256 = "f5d29605a61f2fb57c3804bdd734e64a2a3a703fb0f9edf5a3af8485f618c6b1";
             };
 
             beamDeps = [
@@ -6010,7 +6041,7 @@ let
 
       phoenix =
         let
-          version = "1.8.9";
+          version = "1.8.13";
           drv = buildMix {
             inherit version;
             name = "phoenix";
@@ -6019,7 +6050,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "phoenix";
-              sha256 = "3477e2dd5a4f61820341169031bdfe21275f659923bea9c5c0ea2aa1c3fcc046";
+              sha256 = "ad14e24d10e5a52d5f80429053bbe3a5d124311a2868fceb0a01a2e859c44539";
             };
 
             beamDeps = [
@@ -6200,7 +6231,7 @@ let
 
       phoenix_live_view =
         let
-          version = "1.2.8";
+          version = "1.2.11";
           drv = buildMix {
             inherit version;
             name = "phoenix_live_view";
@@ -6209,7 +6240,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "phoenix_live_view";
-              sha256 = "b05ffe21f43c0ff219da62948b482c324aa5b8873e17b0c0cac58289a178af38";
+              sha256 = "c4087267cbd4dc4ed7ac36512a97830af8e9c857ca7cb22557f8640fc5f9d306";
             };
 
             beamDeps = [
@@ -6229,7 +6260,7 @@ let
 
       phoenix_pubsub =
         let
-          version = "2.2.0";
+          version = "2.3.0";
           drv = buildMix {
             inherit version;
             name = "phoenix_pubsub";
@@ -6238,7 +6269,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "phoenix_pubsub";
-              sha256 = "adc313a5bf7136039f63cfd9668fde73bba0765e0614cba80c06ac9460ff3e96";
+              sha256 = "eec7be6e9cf02e2551d389b558402d6c637cd3973796326e7ba4bb03c6b2e91d";
             };
           };
         in
@@ -6246,7 +6277,7 @@ let
 
       phoenix_seo =
         let
-          version = "0.2.1";
+          version = "0.3.1";
           drv = buildMix {
             inherit version;
             name = "phoenix_seo";
@@ -6255,7 +6286,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "phoenix_seo";
-              sha256 = "78fa241ed6f7a099ec015c77e18f314c7931ac73a95ccdca63ff9879738dc56e";
+              sha256 = "42dcd13b572951b1ece077f06ed73056bb45be06b1ee49ea9dc6042ba00d0759";
             };
 
             beamDeps = [
@@ -6523,7 +6554,7 @@ let
 
       postgrex =
         let
-          version = "0.22.3";
+          version = "0.22.4";
           drv = buildMix {
             inherit version;
             name = "postgrex";
@@ -6532,7 +6563,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "postgrex";
-              sha256 = "f018c13752b2b46e8d35d7e2d84c3276557cbfd880769109021a1d0ee36c1cfe";
+              sha256 = "4aae45a2d60e35b04eea2602440be152fae332901f1fc7a60fc7cb7f0f9a9c5a";
             };
 
             beamDeps = [
@@ -6578,27 +6609,6 @@ let
         in
         drv;
 
-      puid =
-        let
-          version = "1.1.2";
-          drv = buildMix {
-            inherit version;
-            name = "puid";
-            appConfigPath = ./config;
-
-            src = fetchHex {
-              inherit version;
-              pkg = "puid";
-              sha256 = "fbd1691e29e576c4fbf23852f4d256774702ad1f2a91b37e4344f7c278f1ffaa";
-            };
-
-            beamDeps = [
-              crypto_rand
-            ];
-          };
-        in
-        drv;
-
       ranch =
         let
           version = "2.2.1";
@@ -6703,7 +6713,7 @@ let
 
       req =
         let
-          version = "0.6.3";
+          version = "0.7.4";
           drv = buildMix {
             inherit version;
             name = "req";
@@ -6712,7 +6722,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "req";
-              sha256 = "e85b5c6c990e6c3f52bbba68e6f099118f2b8252825f96c7c3636b97a3de307d";
+              sha256 = "4b192d63253e8dcc6221ef992ea9ebef7d3555166e8423aa5b553e86bc3c69a2";
             };
 
             beamDeps = [
@@ -6828,7 +6838,7 @@ let
 
       sentry =
         let
-          version = "13.2.0";
+          version = "13.4.2";
           drv = buildMix {
             inherit version;
             name = "sentry";
@@ -6837,13 +6847,12 @@ let
             src = fetchHex {
               inherit version;
               pkg = "sentry";
-              sha256 = "f3397760ba0f0a2d8abb969c3e9f95e909839f7c45957249ee229c0e9738a3b4";
+              sha256 = "a465024da0f7c3e3277aba2ee260b4d77a6093fde44649ea32a3c61a8c53cdb9";
             };
 
             beamDeps = [
               finch
               hackney
-              igniter
               jason
               nimble_options
               nimble_ownership
@@ -6926,61 +6935,6 @@ let
         in
         drv;
 
-      social =
-        let
-          version = "0.0.1";
-          drv = buildMix {
-            inherit version;
-            name = "social";
-            appConfigPath = ./config;
-
-            src = fetchFromGitHub {
-              owner = "bonfire-networks";
-              repo = "social";
-              rev = "9d99d0f199660316e1aead23aba60f58c3119c5e";
-              hash = "sha256-OwymOQOZnh+mH4iUALBAMZoA9UGyy1JfzNgyvt66Olw=";
-            };
-
-            beamDeps = [
-              ember
-              bonfire_messages
-              bonfire_ui_messages
-              bonfire_ui_reactions
-              bonfire_classify
-              bonfire_search
-              bonfire_invite_links
-              bonfire_data_shared_user
-              bonfire_api_graphql
-              bonfire_open_id
-              bonfire_articles
-              bonfire_poll
-              bonfire_geolocate
-              bonfire_translation
-              mfm_parser
-              forecastr
-              activity_pub
-              ecto_sparkles
-              needle
-              needle_uid
-              needle_ulid
-              ex_ulid
-              bonfire_community_rules
-              absinthe
-              eqrcode
-              geo_postgis
-              geo
-              phoenix
-              phoenix_live_view
-              owl
-              httpoison
-              poison
-              rustler_precompiled
-              igniter
-            ];
-          };
-        in
-        drv.override (workarounds.rustlerPrecompiled { } drv);
-
       solid =
         let
           version = "0.18.0";
@@ -7013,8 +6967,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "sonix";
-              rev = "86395822b29bf99c8d0635127d846e1469971480";
-              hash = "sha256-4/pljd7nYzrKR445kI1AMVb5ibL/zuqwh1LR0WKKzFI=";
+              rev = "6a4637cc675644c7666e8cf8a607fb5197338065";
+              hash = "sha256-XwUtemGms/OJpCVfNE8UebbNp0T3xZiKsIqutcSVgFM=";
             };
 
             beamDeps = [
@@ -7201,7 +7155,7 @@ let
 
       swoosh =
         let
-          version = "1.26.3";
+          version = "1.27.0";
           drv = buildMix {
             inherit version;
             name = "swoosh";
@@ -7210,7 +7164,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "swoosh";
-              sha256 = "c7683d070fe8f8aa9d174e61b01f2d527be73cd8ac40037b7109184941eb569f";
+              sha256 = "5da7d3b11de5d61327275ed599cb311942ea6e23cdbb411981f46ee150cddf76";
             };
 
             beamDeps = [
@@ -7311,7 +7265,7 @@ let
 
       tesla =
         let
-          version = "1.20.0";
+          version = "1.21.0";
           drv = buildMix {
             inherit version;
             name = "tesla";
@@ -7320,7 +7274,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "tesla";
-              sha256 = "3ecb41cb458772332752c3acdfe983e23abb991f5a43cfd69a64e9ea3f4b0061";
+              sha256 = "1a0b8c9a7c3676beafd33db5e13f5e486af936c1a9a9f56b037e7861d916d333";
             };
 
             beamDeps = [
@@ -7453,7 +7407,7 @@ let
 
       tls_certificate_check =
         let
-          version = "1.33.0";
+          version = "1.34.0";
           drv = buildRebar3 {
             inherit version;
             name = "tls_certificate_check";
@@ -7461,7 +7415,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "tls_certificate_check";
-              sha256 = "cab9a7439e2dbfe91b38104f2d8a4b6d61dbc4d3a5ad59ac364713a88c6cfd9b";
+              sha256 = "c064f98d89d8019d9498227aa74b3e4115d30ffff5c288cdc3d11b6eabe44f80";
             };
 
             beamDeps = [
@@ -7633,8 +7587,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "unfurl";
-              rev = "eb6991fbcd262b286aa73394cc1fbd008721d096";
-              hash = "sha256-mRDhKdI5yaz1E2apJhqOCe5DVI/Y+yUcZ10e5cQ7rWE=";
+              rev = "a074662f61e00168de652563eaa82aaebbb30807";
+              hash = "sha256-qNGiS+1WdI52WKsyoEWuxEXmTGkiB1F7glSJSXbgrQE=";
             };
 
             beamDeps = [
@@ -7868,8 +7822,8 @@ let
             src = fetchFromGitHub {
               owner = "bonfire-networks";
               repo = "untangle";
-              rev = "8a292f67995b4080e29fdfe56e131bf2ef970b9a";
-              hash = "sha256-1CQMgnLxvPEVMdfyQSkzg+pTUYvQ1aiCycjSQLnqT2E=";
+              rev = "82243cb5d7c46bfc14790b3eeda94fbcf3cfad70";
+              hash = "sha256-Dcogmx8oq/3caVmtBIdQsvjXlV2F7qNYPjT4ryOfSNM=";
             };
 
             beamDeps = [
@@ -7882,7 +7836,7 @@ let
 
       unzip =
         let
-          version = "0.13.0";
+          version = "0.12.0";
           drv = buildMix {
             inherit version;
             name = "unzip";
@@ -7891,7 +7845,7 @@ let
             src = fetchHex {
               inherit version;
               pkg = "unzip";
-              sha256 = "4bcb9892ecbf2042606b43ab685a1bffe03c14003e6246f5453db2c829237fd9";
+              sha256 = "95655b72db368e5a84951f0bed586ac053b55ee3815fd96062fce10ce4fc998d";
             };
           };
         in
@@ -7927,6 +7881,9 @@ let
 
             nativeBuildInputs = [
               pkg-config
+            ];
+
+            buildInputs = [
               vips
             ];
 
diff --git a/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_editor_milkdown/missingHashes.json b/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_editor_milkdown/missingHashes.json
index 99beb3c501ba..bae73ca2b04d 100644
--- a/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_editor_milkdown/missingHashes.json
+++ b/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_editor_milkdown/missingHashes.json
@@ -1,6 +1,29 @@
 {
+  "@esbuild/aix-ppc64@npm:0.19.12": "0740fd9160dffa94e55cd58d2f9faf4624a2be68d2696376d5c60cfced508809275eac76315796a1aef8daf3b0975b0df0f2d94de10c14c3f40087b7c6eeb047",
+  "@esbuild/android-arm64@npm:0.19.12": "29d94e32a47af3ae1cc7c0364b00b3145db0b16539bd8d30356bb3a8769499867a7a3f1bc070f10a63cdb33c29752a43f3e4d4594a316e7d179e82bf12edf47c",
   "@esbuild/android-arm@npm:0.15.18": "5547a5477fc9e2239fff37e7d41eec59473fb912a9d01a2ebfebec18ec820c9ce1a0445866fda06d7f285e8d0bcdde974ffb1affbca8cb2b5a2d8b952a424a4c",
+  "@esbuild/android-arm@npm:0.19.12": "f6784506ff94332d1332536cfcabe54dacb6ddc0ce285cdc3d00bb30a71c5dc57b81e3552354c59fe992d6dbc0f66eb8040d18cba76d44ee9cd7b7ed2a3feece",
+  "@esbuild/android-x64@npm:0.19.12": "6253d60665402e38a080c101651c6e1617002b7aa53ed7a81f33d89fd5f99f37f11757bdd534faa3bf115dacf4723412a7cda532abdf0458bb478340772ba8d1",
+  "@esbuild/darwin-arm64@npm:0.19.12": "d934b758e8d6f7c69660f699a627963742a79dd5a917855c878700cc70eda3e629461e1fc69f8bb7242c15ec84f015e40f6877acd599604b784190514de4717f",
+  "@esbuild/darwin-x64@npm:0.19.12": "a436c4b3037a6a68c2b11fe487057c2cd4579363d94562d026a6d1a58eaf019c6ea94ba109e0b0a0597526fb6d2244d261fb7e6a18648f375ec90898b8bc14d6",
+  "@esbuild/freebsd-arm64@npm:0.19.12": "527060fd8bc2c9771d861a9a62935605e190dc17f454408fd87afc7d2fafe2a35cbca5cb171aaeab28cce187a21e5e2bfd607014e229360a8b4fa32438393203",
+  "@esbuild/freebsd-x64@npm:0.19.12": "b4d54892b0eec50f259fa6ab5527a5b4e48e1c68351d2c8febf60835bb5ac957564d2ab2ddf16ee66335b58a69ec367f48b125fb9646f8a39a11e1248c579501",
+  "@esbuild/linux-arm64@npm:0.19.12": "23dd17cd5b3f3d64726baa5632bd8079059ebf8419e3f9e82d900f8c781a7788980f6e6d1a604c1d84bd539f555227559f4916d52e2447a30f5886bbf1ed486c",
+  "@esbuild/linux-arm@npm:0.19.12": "76b9b411ba41320d57632347d1a09db7e745aec425db2cffe1c6467928c8d67bc122b544aa7fcbdca74a32262bfe0d48aa479931f6943bd84434389fada189a0",
+  "@esbuild/linux-ia32@npm:0.19.12": "be7a5294d9387fe09e154c5c771761291ce2278c2e04d36396f737736d185ab4a23d97830afaec67bb593549745ba9e240ac86b0ad4c0e0044e553c408105aed",
   "@esbuild/linux-loong64@npm:0.15.18": "e35a9691366a29973d32207ddb1835ff9559404fa77d8fda95bf1d8c685ce45197af2273c0632d12e1139ab54fb4bc77d1d61c030efd95b4ff06334ef7219de0",
+  "@esbuild/linux-loong64@npm:0.19.12": "964386dd94bdd05383e6a8223a6af222a113bef78e4c8f7a77684c9c2e56c30d876c502ce4d28b4d91d21c402cdd491eb1e62bb72448c7077276c4714b299263",
+  "@esbuild/linux-mips64el@npm:0.19.12": "5608d554f1db3311315eb29780e312e66d106d41ad53fb3458e201fbbddda198836fc4ca04314f7ae4e61462214c92494928804abab0759a384adff773da40d0",
+  "@esbuild/linux-ppc64@npm:0.19.12": "7523a8c6b4b46324698b6aecfc661b369326099ebf72a36562ce69d8a6e2158cbe1d9af6d2588f130000c49875b719910df4b426885fcbac1065af590c1cd985",
+  "@esbuild/linux-riscv64@npm:0.19.12": "da7aedccce7377c1991a3bfce3767a41c2bd688a361ff5df9a16b56874d1bd198c4fa70ca15bd7234497ea5ff9a44ddbbece95733a1dbd9f43918b4bf27fb76c",
+  "@esbuild/linux-s390x@npm:0.19.12": "5f55ca2284c1cd1034a0bdf1ded7d38f43539f028fd58ec157f36fd89701f5fd0d0d45514b82c4199e3bd16049635a3a16c96a694f5a8d9c8a40429ad3e2172e",
+  "@esbuild/linux-x64@npm:0.19.12": "401ff8f1d6d5ae6ebdd0d8e24cef86ba1c3adc4fac2014033c8e690331495cb57922e31cdaa96619e2b190a5bfc88ae8b90b1cd3a59952969a29da418bda58b1",
+  "@esbuild/netbsd-x64@npm:0.19.12": "0e4b3ae706cb82356e20862ec0066e9eb61bc7f7bf3cc09da27a72fa5790a59f5256f4e2cd255aac6023a37036c8ad805d51498dbd56fe7d913711858d3c8ebc",
+  "@esbuild/openbsd-x64@npm:0.19.12": "f55049053a978c178bf1d7f4857af395afa9b7708410707eef8149f42adc3ed6d72088419cc17f75f1b7be4991ad28007fe298be84f95ca4e02d28bac1b518c7",
+  "@esbuild/sunos-x64@npm:0.19.12": "da944741c1d6c8d814633445f068b27cdff337f309513982125f633d7365154ba6073719ba4389e471479886841d0152f37426f5bd890b7a8c33b89b7f775c82",
+  "@esbuild/win32-arm64@npm:0.19.12": "c9e6922908588569a8cf396ab0c5230cd1634db77039cb635d83eb825eba64a4ac3e19f28917185495d9d7b043161bfbd4cd49eb7d3592b88cf4594d9d628d08",
+  "@esbuild/win32-ia32@npm:0.19.12": "71487cca9ac6cce6bf214be36e5c6aa1eaac49a2bcd538fafb6168fecbbe2624edf2a057be531b5393c4e2672b24bd316a872cc081df1d9c06e3a12704662675",
+  "@esbuild/win32-x64@npm:0.19.12": "33341d6ae7d0682fb679170c91efa3933fc58dfe3d2f95c19b9856db55af6c8af4785f3669f3de34907ab222b2a6a201a8557213bd37dcc8406593e9eddbaa3c",
   "esbuild-android-64@npm:0.15.18": "f5fc62d6a7181542425ec792f68ae4f456e7a4addae1f10cdd84b370b8636f0af126edda898b0b491135f4363bdabc08fbfa3444082a0c15fbcebccc7b8f8c5c",
   "esbuild-android-arm64@npm:0.15.18": "a7f8c9e0547ea4aa046f14e102373a6e595ff99fd76113012504fcf218cbcf23ed36c8b64cdf59db68028107090b02873acdf77ec1bbe15749124fa2c8a5fed8",
   "esbuild-darwin-64@npm:0.15.18": "517259f5a498085b42f8d3e59fd3b6bf4802b947f771bb353b26e5170a2133cd2d0aa803ea1db1a31552fb83cf6740fd30ccc8e2409a8fb067f2d3fe7191c796",
diff --git a/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_editor_milkdown/yarnBerryOfflineCache.hash b/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_editor_milkdown/yarnBerryOfflineCache.hash
index e3b57a327f9a..fa9b5555fc55 100644
--- a/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_editor_milkdown/yarnBerryOfflineCache.hash
+++ b/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_editor_milkdown/yarnBerryOfflineCache.hash
@@ -1 +1 @@
-sha256-F+wiTeoWo5KoLXAV7Mk7VId/hT6HJwXayij4Nx3yNW4=
\ No newline at end of file
+sha256-uDyIwuE9H4SiON2XXTsyH2P3HFpizgtDrACeJhIpzuo=
\ No newline at end of file
diff --git a/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_geolocate/yarnBerryOfflineCache.hash b/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_geolocate/yarnBerryOfflineCache.hash
index 15bf78b74892..864adc60554c 100644
--- a/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_geolocate/yarnBerryOfflineCache.hash
+++ b/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_geolocate/yarnBerryOfflineCache.hash
@@ -1 +1 @@
-sha256-fbnpZ15WNue1uLqkbq84URpX7qnNw6C9sIYzDf8IJKo=
\ No newline at end of file
+sha256-D9mZFWxUZFtivxS8pBkvrbw5lfpjOwuyGLjleykglrY=
\ No newline at end of file
diff --git a/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_ui_common/yarnBerryOfflineCache.hash b/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_ui_common/yarnBerryOfflineCache.hash
index 6e68b131b33b..fe9532bba5c7 100644
--- a/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_ui_common/yarnBerryOfflineCache.hash
+++ b/pkgs/by-name/bo/bonfire/extensions/social/deps/bonfire_ui_common/yarnBerryOfflineCache.hash
@@ -1 +1 @@
-sha256-2hkAw8cl93uo2qmPIV6RbGNsMm05lkO39mivfaHvBLo=
\ No newline at end of file
+sha256-gwveWVdsdv7FErVMxz7vRbsYHGU3aFMY7bfXuYVpMy8=
\ No newline at end of file
diff --git a/pkgs/by-name/bo/bonfire/extensions/social/deps/iconify_ex/missingHashes.json b/pkgs/by-name/bo/bonfire/extensions/social/deps/iconify_ex/missingHashes.json
new file mode 100644
index 000000000000..0967ef424bce
--- /dev/null
+++ b/pkgs/by-name/bo/bonfire/extensions/social/deps/iconify_ex/missingHashes.json
@@ -0,0 +1 @@
+{}
diff --git a/pkgs/by-name/bo/bonfire/extensions/social/deps/iconify_ex/yarnBerryOfflineCache.hash b/pkgs/by-name/bo/bonfire/extensions/social/deps/iconify_ex/yarnBerryOfflineCache.hash
new file mode 100644
index 000000000000..94d273341420
--- /dev/null
+++ b/pkgs/by-name/bo/bonfire/extensions/social/deps/iconify_ex/yarnBerryOfflineCache.hash
@@ -0,0 +1 @@
+sha256-AbDAbsRA6xgZf9Q/mVLKdwpJGhHefeNuoQ45bmL/K7M=
\ No newline at end of file
diff --git a/pkgs/by-name/bo/bonfire/extensions/social/deps/lumis/Cargo.lock b/pkgs/by-name/bo/bonfire/extensions/social/deps/lumis/Cargo.lock
index 107d10592698..775054ecd720 100644
--- a/pkgs/by-name/bo/bonfire/extensions/social/deps/lumis/Cargo.lock
+++ b/pkgs/by-name/bo/bonfire/extensions/social/deps/lumis/Cargo.lock
@@ -19,15 +19,15 @@ checksum = "330a5ed07fa54e4702c9d6c4174f74427fc0ef6e214bbd677ae50a5099946470"
 
 [[package]]
 name = "bitflags"
-version = "2.13.1"
+version = "2.13.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b588b76d00fde79687d7646a9b5bdf3cc0f655e0bbd080335a95d7e96f3587da"
+checksum = "3ded4057c258ba199e2d26386d3af3780957ecaee6c4ef4041c6b4b8b97c0b06"
 
 [[package]]
 name = "borsh"
-version = "1.8.0"
+version = "1.8.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a88b7ea17d208c4193f2c1e6de3c35fe71f98c96982d5ced308bdcc749ff6e1f"
+checksum = "553c5d846a6ba5150c65e3b1b8ec073bcf1abc20f9b7220de384a4443ea4e20a"
 dependencies = [
  "bytes",
  "cfg_aliases",
@@ -73,9 +73,9 @@ dependencies = [
 
 [[package]]
 name = "crossbeam-deque"
-version = "0.8.7"
+version = "0.8.8"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "5181e0de7b61eb03a81e347d6dd8797bae9da5146707b51077e2d71a54ec0ceb"
+checksum = "622f3fc73690be383c7214310406f28a90e6edeadc3cea882f9d71e495b9711a"
 dependencies = [
  "crossbeam-epoch",
  "crossbeam-utils",
@@ -83,18 +83,18 @@ dependencies = [
 
 [[package]]
 name = "crossbeam-epoch"
-version = "0.9.20"
+version = "0.9.21"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "2d6914041f254d6e9176c01941b21115dcfb7089e55135a35411081bd106ef3f"
+checksum = "dc74980687109a3b14c72fd458107bf0baa1da1a1a805e178d15501ba9b86d9d"
 dependencies = [
  "crossbeam-utils",
 ]
 
 [[package]]
 name = "crossbeam-utils"
-version = "0.8.22"
+version = "0.8.23"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "61803da095bee82a81bb1a452ecc25d3b2f1416d1897eb86430c6159ef717c17"
+checksum = "a31eee39dddec8330830986fcd7625edb5a24ec90ea038215273bbc3adb08ac6"
 
 [[package]]
 name = "darling"
@@ -164,9 +164,9 @@ dependencies = [
 
 [[package]]
 name = "either"
-version = "1.17.0"
+version = "1.18.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9e5e8f6c15a24b9a3ee5efec809ccd006d3b30e8b3bb63c39af737c7f87daa1d"
+checksum = "252afb9ae5eaa683babdc6a068b3f5726eb19e05070c731f9b2a23a7c3e8ed34"
 
 [[package]]
 name = "equivalent"
@@ -176,9 +176,9 @@ checksum = "877a4ace8713b0bcf2a4e7eec82529c029f1d0619886d18145fea96c3ffe5c0f"
 
 [[package]]
 name = "find-msvc-tools"
-version = "0.1.9"
+version = "0.1.12"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "5baebc0774151f905a1a2cc41989300b1e6fbb29aff0ceffa1064fdd3088d582"
+checksum = "3e0f1c7c3a72c66fd80abe965175f7523475c0489a87d3ff9d6e8c87d87a9d2d"
 
 [[package]]
 name = "fnv"
@@ -212,9 +212,9 @@ checksum = "b9e0384b61958566e926dc50660321d12159025e767c18e043daf26b70104c39"
 
 [[package]]
 name = "indexmap"
-version = "2.14.0"
+version = "2.14.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d466e9454f08e4a911e14806c24e16fba1b4c121d1ea474396f396069cf949d9"
+checksum = "cc4e190f5d26ca7051642629da2c52fc03bde85a03197c99408dcd291734c855"
 dependencies = [
  "equivalent",
  "hashbrown",
@@ -274,7 +274,7 @@ dependencies = [
  "lumis-build",
  "lumis-core",
  "lumis-wasm-runtime",
- "prettyplease",
+ "prettyplease 0.2.37",
  "proc-macro2",
  "quote",
  "rayon",
@@ -367,26 +367,27 @@ dependencies = [
 
 [[package]]
 name = "lumis-build"
-version = "1.0.0"
+version = "1.1.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b53f577698ec4ecb8d23b052ce0a6701ae4fc8cd315417bb77ec045c01f00caa"
+checksum = "c2d43a6d891318b3540680d68c91635b8064c6b3879200ef40a8e8adb099ff0c"
 
 [[package]]
 name = "lumis-core"
-version = "2.3.0"
+version = "2.5.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "3ee88e1d6f9d2c10259903639c783045ad4c69e0e581171b5ce7771832366f8a"
+checksum = "b86aa67672256aa5dc91681d78f98b52dd3af7daae28c631673e98db8440596d"
 dependencies = [
  "derive_builder",
  "glob",
- "prettyplease",
+ "prettyplease 0.3.0",
  "proc-macro2",
  "quote",
  "regex",
  "serde",
  "serde_json",
- "syn 2.0.119",
+ "syn 3.0.5",
  "toml",
+ "typed-path",
  "v_htmlescape",
 ]
 
@@ -459,9 +460,9 @@ dependencies = [
 
 [[package]]
 name = "pkg-config"
-version = "0.3.33"
+version = "0.3.34"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "19f132c84eca552bf34cab8ec81f1c1dcc229b811638f9d283dceabe58c5569e"
+checksum = "f6b464fbc74e149a392436b17d523f769e057cb6877f6a5c4618bc6f11800548"
 
 [[package]]
 name = "prettyplease"
@@ -473,6 +474,16 @@ dependencies = [
  "syn 2.0.119",
 ]
 
+[[package]]
+name = "prettyplease"
+version = "0.3.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "2bfe0f4c752e450fc2faf62654f1c134747922825d5b04ca717b8874f41a40c0"
+dependencies = [
+ "proc-macro2",
+ "syn 3.0.5",
+]
+
 [[package]]
 name = "proc-macro2"
 version = "1.0.107"
@@ -620,7 +631,7 @@ checksum = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn 3.0.3",
+ "syn 3.0.5",
 ]
 
 [[package]]
@@ -654,9 +665,9 @@ checksum = "f8fadd59c855ef2080decdef8ff161eb6661b86933c9d82e5ba29dc602a55aba"
 
 [[package]]
 name = "smallvec"
-version = "1.15.2"
+version = "1.16.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "8ed6a63f02c8539c91a8685a86f4099661ba3da017932f6ebbea6de3f0fa7c90"
+checksum = "ba467056f1b547ed52077911161fc86985becbc60e8e1857c8a144dab0def891"
 
 [[package]]
 name = "smol_str"
@@ -693,9 +704,9 @@ dependencies = [
 
 [[package]]
 name = "syn"
-version = "3.0.3"
+version = "3.0.5"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "53e9bae58849f64dfa4f5d5ae372c8341f7305f82a3868709269343628b659a3"
+checksum = "12df2e0110f65b775f769bb17ef989067a1d931b2eb822bd4346631eeada89f9"
 dependencies = [
  "proc-macro2",
  "quote",
@@ -713,29 +724,29 @@ dependencies = [
 
 [[package]]
 name = "thiserror"
-version = "2.0.19"
+version = "2.0.20"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "09a43598840e33d5b0331f38c5e30d13bb11c11210a4b58f0d9b18a5a5eefcd9"
+checksum = "ec86235f5fcc2a73650310756d2ac5b138a5780bbbdfae3eeccec992c435ba4f"
 dependencies = [
  "thiserror-impl",
 ]
 
 [[package]]
 name = "thiserror-impl"
-version = "2.0.19"
+version = "2.0.20"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "43cbfe0cf76104d42a574802844187e84a305e531ed54455f11fbde0f10541cd"
+checksum = "bc04cd3e1236dd4a98afca4569f2deb3f120e5422a4023be2cb683f8486292af"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn 3.0.3",
+ "syn 3.0.5",
 ]
 
 [[package]]
 name = "toml"
-version = "1.1.4+spec-1.1.0"
+version = "1.1.6+spec-1.1.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "3aace63f4bbcdfc2c965b059de67119c89c4017a70d633be6c104910f67056f5"
+checksum = "920602543f0911ab71da12c50d59701da54c196d1a2bf5cb4b75667f137a406a"
 dependencies = [
  "indexmap",
  "serde_core",
@@ -772,9 +783,9 @@ checksum = "7d56353a2a665ad0f41a421187180aab746c8c325620617ad883a99a1cbe66d2"
 
 [[package]]
 name = "tree-sitter"
-version = "0.26.11"
+version = "0.26.13"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "af1c71c1c4cc0920b20d6b0f6572e7682cd07a6a2faec71067a31fa394c586df"
+checksum = "17ebdd3a5a7e28a1890b876fdbd0c3c0fe0a6336cffaa104f11b9f720c9daa29"
 dependencies = [
  "cc",
  "regex",
@@ -866,9 +877,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-cmake"
-version = "0.7.4"
+version = "0.7.5"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "164e0c4f4236ec5ceff14824a5528615cf462e100467e49826442ff57d327061"
+checksum = "d22893fac54133fdb93497efc45713d53a96d93b035288c7a8ab0c2af77c0ddd"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -996,9 +1007,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-fsharp"
-version = "0.3.11"
+version = "0.3.12"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "b069005841682d258b95e9ee8cb0c0a0f16b77318ff56000504169c80690c67b"
+checksum = "87affbae0d85926cebaa1abb18660904540708ab2c9ed7547f4809e6188125db"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -1146,9 +1157,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-language"
-version = "0.1.7"
+version = "0.1.8"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "009994f150cc0cd50ff54917d5bc8bffe8cad10ca10d81c34da2ec421ae61782"
+checksum = "ca0d1bf6fdd806e43ae5198f82f527056d359def39e54e67a0f478ac09dac081"
 
 [[package]]
 name = "tree-sitter-llvm"
@@ -1182,9 +1193,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-matlab"
-version = "1.3.0"
+version = "1.3.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "8e8d8831a78547f54860dd8467166b1ab0c466d03d43c4bb447af55c024281f7"
+checksum = "97962a0daf32492453fbea1984d34c4d8460b66b95c6c04feecc4cbf1b00a984"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -1362,9 +1373,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-scala"
-version = "0.26.0"
+version = "0.26.2"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "de5a4a7ff23a55474ce6a741d52aaeca7a82fe9421bb982b86e98c6ac8629397"
+checksum = "24e0ab4505990bfe30051761d40a7bf4033ce5a81c9eda9e20e987a5cdc84826"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -1422,9 +1433,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-systemverilog"
-version = "0.4.0"
+version = "0.4.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "cc40d99fa6fb0a24b9eb62082b5667d40359b5da175d17d44052b3b1bf9dcca9"
+checksum = "7d9f02d7fd20691acb5edf44a782f0b9fa278d9987befb1ae597c768707b95e6"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -1510,6 +1521,12 @@ dependencies = [
  "tree-sitter-language",
 ]
 
+[[package]]
+name = "typed-path"
+version = "0.12.3"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "8e28f89b80c87b8fb0cf04ab448d5dd0dd0ade2f8891bae878de66a75a28600e"
+
 [[package]]
 name = "unicode-ident"
 version = "1.0.24"
diff --git a/pkgs/by-name/bo/bonfire/extensions/social/deps/mdex_native/Cargo.lock b/pkgs/by-name/bo/bonfire/extensions/social/deps/mdex_native/Cargo.lock
index 25eb529e386d..decf7e3c7a7d 100644
--- a/pkgs/by-name/bo/bonfire/extensions/social/deps/mdex_native/Cargo.lock
+++ b/pkgs/by-name/bo/bonfire/extensions/social/deps/mdex_native/Cargo.lock
@@ -25,9 +25,9 @@ checksum = "683d7910e743518b0e34f1186f92494becacb047c7b6bf616c96772180fef923"
 
 [[package]]
 name = "ammonia"
-version = "4.1.3"
+version = "4.1.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "68b9d3370580a12f4b7a10fdcc18b28942c083ba570e3d954fe59d10951b85a2"
+checksum = "dc6d763210e2eb7670d1a5183a08bebefa3f97db2a738a684f2ce00bd49f681d"
 dependencies = [
  "cssparser 0.37.0",
  "html5ever",
@@ -218,7 +218,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "13b588ba4ac1a99f7f2964d24b3d896ddc6bf847ee3855dbd4366f058cfcd331"
 dependencies = [
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -242,7 +242,7 @@ dependencies = [
  "proc-macro2",
  "quote",
  "strsim",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -253,7 +253,7 @@ checksum = "fc34b93ccb385b40dc71c6fceac4b2ad23662c7eeb248cf10d529b7e055b6ead"
 dependencies = [
  "darling_core",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -280,7 +280,7 @@ dependencies = [
  "darling",
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -290,7 +290,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "ab63b0e2bf4d5928aff72e83a7dace85d7bba5fe12dcc3c5a572d78caffd3f3c"
 dependencies = [
  "derive_builder_core",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -311,7 +311,7 @@ dependencies = [
  "proc-macro2",
  "quote",
  "rustc_version",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -328,7 +328,7 @@ checksum = "1ac70aa55017e108007fbaf5aa0f54b021c98f92ff8af59d42eda9da96e3dd4f"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -660,9 +660,9 @@ checksum = "0ceec5bc11778974d1bcb055b18002eba7f4b3518b6a0081b3af5f21666da9ad"
 
 [[package]]
 name = "lol_html"
-version = "3.0.0"
+version = "3.0.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "2ae574a677ef0443a0bd3c291f0cab9d1e61a3ad85a1515e3cfc0bc720d5a48e"
+checksum = "5adbb62638edf7e6bc88835cd3ea388bdd53382af42045da0e414ea78aa0c91a"
 dependencies = [
  "bitflags",
  "cfg-if",
@@ -679,9 +679,9 @@ dependencies = [
 
 [[package]]
 name = "lumis"
-version = "0.12.0"
+version = "0.12.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "dc523e370941fcff714f21a5fc629dc464b3a38c37b2568d7d4e61f1debcf44f"
+checksum = "fa35aa3a0ebd0186f7cfb30e6b83b2756cef4641ab92ea9d3ba48fd9598b3870"
 dependencies = [
  "anyhow",
  "cc",
@@ -690,6 +690,7 @@ dependencies = [
  "glob",
  "lumis-build",
  "lumis-core",
+ "lumis-wasm-runtime",
  "prettyplease",
  "proc-macro2",
  "quote",
@@ -699,7 +700,7 @@ dependencies = [
  "serde_json",
  "smol_str",
  "streaming-iterator",
- "syn",
+ "syn 2.0.118",
  "termcolor",
  "thiserror",
  "toml",
@@ -730,10 +731,8 @@ dependencies = [
  "tree-sitter-glsl",
  "tree-sitter-go",
  "tree-sitter-graphql",
- "tree-sitter-haskell",
  "tree-sitter-hcl",
  "tree-sitter-heex",
- "tree-sitter-highlight",
  "tree-sitter-html",
  "tree-sitter-ini",
  "tree-sitter-java",
@@ -791,9 +790,9 @@ checksum = "b53f577698ec4ecb8d23b052ce0a6701ae4fc8cd315417bb77ec045c01f00caa"
 
 [[package]]
 name = "lumis-core"
-version = "2.2.0"
+version = "2.3.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "524e8a66d6c1bbfb30b28d8c39c13883c91b1376b3c751fc2330f5da37646df2"
+checksum = "3ee88e1d6f9d2c10259903639c783045ad4c69e0e581171b5ce7771832366f8a"
 dependencies = [
  "derive_builder",
  "glob",
@@ -803,11 +802,22 @@ dependencies = [
  "regex",
  "serde",
  "serde_json",
- "syn",
+ "syn 2.0.118",
  "toml",
  "v_htmlescape",
 ]
 
+[[package]]
+name = "lumis-wasm-runtime"
+version = "0.1.0"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "dd8985a86bf502f1828df2da60eac7d3887ce7129b0d5fd33ff4ab4d3a28be9d"
+dependencies = [
+ "streaming-iterator",
+ "thiserror",
+ "tree-sitter",
+]
+
 [[package]]
 name = "lzma-sys"
 version = "0.1.20"
@@ -1008,7 +1018,7 @@ dependencies = [
  "phf_shared 0.13.1",
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1021,7 +1031,7 @@ dependencies = [
  "phf_shared 0.14.0",
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1099,7 +1109,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "479ca8adacdd7ce8f1fb39ce9ecccbfe93a3f1344b3d0d97f20bc0196208f62b"
 dependencies = [
  "proc-macro2",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1231,7 +1241,7 @@ dependencies = [
  "inventory",
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1282,9 +1292,9 @@ checksum = "8a7852d02fc848982e0c167ef163aaff9cd91dc640ba85e263cb1ce46fae51cd"
 
 [[package]]
 name = "serde"
-version = "1.0.228"
+version = "1.0.229"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "9a8e94ea7f378bd32cbbd37198a4a91436180c5bb472411e48b5ec2e2124ae9e"
+checksum = "4148590afebada386688f18773da617792bf2ef03ffc1e4cbd2b1d45b023e0ba"
 dependencies = [
  "serde_core",
  "serde_derive",
@@ -1292,22 +1302,22 @@ dependencies = [
 
 [[package]]
 name = "serde_core"
-version = "1.0.228"
+version = "1.0.229"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "41d385c7d4ca58e59fc732af25c3983b67ac852c1a25000afe1175de458b67ad"
+checksum = "67dca2c9c51e58a4791a4b1ed58308b39c64224d349a935ab5039aa360942a48"
 dependencies = [
  "serde_derive",
 ]
 
 [[package]]
 name = "serde_derive"
-version = "1.0.228"
+version = "1.0.229"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "d540f220d3187173da220f885ab66608367b6574e925011a9353e4badda91d79"
+checksum = "e7a5d71263a5a7d47b41f6b3f06ba276f10cc18b0931f1799f710578e2309348"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 3.0.3",
 ]
 
 [[package]]
@@ -1429,6 +1439,17 @@ dependencies = [
  "unicode-ident",
 ]
 
+[[package]]
+name = "syn"
+version = "3.0.3"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "53e9bae58849f64dfa4f5d5ae372c8341f7305f82a3868709269343628b659a3"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "unicode-ident",
+]
+
 [[package]]
 name = "synstructure"
 version = "0.13.2"
@@ -1437,7 +1458,7 @@ checksum = "728a70f3dbaf5bab7f0c4b1ac8d7ae5ea60a4b5549c8a5914361c99147a709d2"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1497,7 +1518,7 @@ checksum = "ebc4ee7f67670e9b64d05fa4253e753e016c6c95ff35b89b7941d6b856dec1d5"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
@@ -1680,9 +1701,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-clojure-orchard"
-version = "0.2.5"
+version = "0.2.8"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "c3e2db28a1ab22649790656936325bdc69e992c38006258694ea39a7620e784d"
+checksum = "67b854ba5935d62a713280b867c09cae08c6ad2286895734b5550ed02122d8fd"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -1868,16 +1889,6 @@ dependencies = [
  "tree-sitter-language",
 ]
 
-[[package]]
-name = "tree-sitter-haskell"
-version = "0.23.1"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "977c51e504548cba13fc27cb5a2edab2124cf6716a1934915d07ab99523b05a4"
-dependencies = [
- "cc",
- "tree-sitter-language",
-]
-
 [[package]]
 name = "tree-sitter-hcl"
 version = "1.1.0"
@@ -1898,18 +1909,6 @@ dependencies = [
  "tree-sitter-language",
 ]
 
-[[package]]
-name = "tree-sitter-highlight"
-version = "0.26.10"
-source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "51d5c68e5dba9c2818166330961143812b22a286e51a107a0733766b50dfc87d"
-dependencies = [
- "regex",
- "streaming-iterator",
- "thiserror",
- "tree-sitter",
-]
-
 [[package]]
 name = "tree-sitter-html"
 version = "0.23.2"
@@ -2138,9 +2137,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-qmljs"
-version = "0.3.0"
+version = "0.3.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "67445ea937cd7eadaf2f628e2e7dd234374586cc31b4d1d63dbb5f5e7f9d9b62"
+checksum = "e6ed3a7040df54fed1183801ad482139622bf9b9ec1c5f7ee36c5ece25806c58"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -2268,9 +2267,9 @@ dependencies = [
 
 [[package]]
 name = "tree-sitter-systemverilog"
-version = "0.3.1"
+version = "0.4.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "48b2c568cff66b5c773aa1b5b1ce1a71cb763c2a79bbd94bb2cac9db57f39741"
+checksum = "cc40d99fa6fb0a24b9eb62082b5667d40359b5da175d17d44052b3b1bf9dcca9"
 dependencies = [
  "cc",
  "tree-sitter-language",
@@ -2522,7 +2521,7 @@ checksum = "de844c262c8848816172cef550288e7dc6c7b7814b4ee56b3e1553f275f1858e"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
  "synstructure",
 ]
 
@@ -2543,7 +2542,7 @@ checksum = "11532158c46691caf0f2593ea8358fed6bbf68a0315e80aae9bd41fbade684a1"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
  "synstructure",
 ]
 
@@ -2577,7 +2576,7 @@ checksum = "625dc425cab0dca6dc3c3319506e6593dcb08a9f387ea3b284dbd52a92c40555"
 dependencies = [
  "proc-macro2",
  "quote",
- "syn",
+ "syn 2.0.118",
 ]
 
 [[package]]
diff --git a/pkgs/by-name/bo/bonfire/extensions/social/deps/mjml/Cargo.lock b/pkgs/by-name/bo/bonfire/extensions/social/deps/mjml/Cargo.lock
index 37bd01beb63b..4058a5033b3a 100644
--- a/pkgs/by-name/bo/bonfire/extensions/social/deps/mjml/Cargo.lock
+++ b/pkgs/by-name/bo/bonfire/extensions/social/deps/mjml/Cargo.lock
@@ -16,9 +16,9 @@ checksum = "48c757948c5ede0e46177b7add2e67155f70e33c07fea8284df6576da70b3719"
 
 [[package]]
 name = "enum-as-inner"
-version = "0.6.1"
+version = "0.7.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a1e6a265c649f3f5979b601d26f1d05ada116434c87741c9493cb56218f76cbc"
+checksum = "0359ee92f81184d7985519e474bda2a5738476334edd3746c9b1265c067afe70"
 dependencies = [
  "heck",
  "proc-macro2",
@@ -90,7 +90,7 @@ dependencies = [
 
 [[package]]
 name = "mjml_nif"
-version = "5.3.1"
+version = "6.0.0"
 dependencies = [
  "mrml",
  "rustler",
@@ -98,9 +98,9 @@ dependencies = [
 
 [[package]]
 name = "mrml"
-version = "5.1.0"
+version = "6.0.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "8f2d4de127b05e0abf5bfe406ca8c766bb16e9150b040ff1525bccc20ee7c132"
+checksum = "3a92ff9ad398a7d556481a607b912370999bc6441537c90a979c16d73c91a832"
 dependencies = [
  "enum-as-inner",
  "htmlparser",
@@ -142,9 +142,9 @@ checksum = "357703d41365b4b27c590e3ed91eabb1b663f07c4c084095e60cbed4362dff0d"
 
 [[package]]
 name = "rustler"
-version = "0.37.2"
+version = "0.37.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "a5c708d8b686a8d426681908369f835af90349f7ebb92ab87ddf14a851efd556"
+checksum = "875c8fe88089b9bbc0977385e107d35bfae740c6b0734e60a1e9cc82d0017f49"
 dependencies = [
  "inventory",
  "libloading",
@@ -154,9 +154,9 @@ dependencies = [
 
 [[package]]
 name = "rustler_codegen"
-version = "0.37.2"
+version = "0.37.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "da3f478ec72581782a7dd62a5adb406aa076af7cedd7de63fa3676c927eb216a"
+checksum = "afb5848e9c4cf3796f190d9b4516523af27f3444a3af1771f20465f6586d40b2"
 dependencies = [
  "heck",
  "inventory",
diff --git a/pkgs/by-name/bo/bonfire/extensions/social/fetchFromGitHub.nix b/pkgs/by-name/bo/bonfire/extensions/social/fetchFromGitHub.nix
index bed293e4dc06..4f2c2abc0a1f 100644
--- a/pkgs/by-name/bo/bonfire/extensions/social/fetchFromGitHub.nix
+++ b/pkgs/by-name/bo/bonfire/extensions/social/fetchFromGitHub.nix
@@ -2,6 +2,6 @@
 fetchFromGitHub {
   owner = "bonfire-networks";
   repo = "social";
-  rev = "9d99d0f199660316e1aead23aba60f58c3119c5e";
-  hash = "sha256-OwymOQOZnh+mH4iUALBAMZoA9UGyy1JfzNgyvt66Olw=";
+  rev = "1f41e113bf75c6418f82e4daf4dc0f277d13711a";
+  hash = "sha256-1eD5AlxDVIawxbcw51pUvpjP9tKuTsZf7aJxibQhzXM=";
 }
diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
index c90243dfd9f0..f1d831bf5696 100644
--- a/pkgs/by-name/bo/bonfire/generic.nix
+++ b/pkgs/by-name/bo/bonfire/generic.nix
@@ -36,12 +36,12 @@ beamPkgs.mixRelease (
     finalAttrs = {
       pname = "bonfire-${finalAttrs.env.FLAVOUR}";
       inherit (finalAttrs.passthru.beamPackages) erlang elixir;
-      version = "1.0.7-beta.4";
+      version = "1.0.8-beta.9";
       src = fetchFromGitHub {
         owner = "bonfire-networks";
         repo = "bonfire-app";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-YuO6uqYcJwhzFdn47VY55xwwNJ0mvsnuuML6z43N3W8=";
+        hash = "sha256-I2jrwgR4m3BNZ6aeBvxVi5lehwBfHPHbSmyQc6VDYBY=";
       };
       __structuredAttrs = true;
       strictDeps = true;
