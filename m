From: "picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: 2.10.2 -> 2.11.0
Date: Sat, 24 Oct 2026 14:11:50 +0000
Message-ID: <578330.patch.6bbb2b9d1168@nixpkgs.nixlore.dev>
In-Reply-To: <578330@nixpkgs.nixlore.dev>
References: <578330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578330/commits/6bbb2b9d116827f58785cdf50b5e6601705b5983
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security release.

https://git.pleroma.social/pleroma/pleroma/pulls/8008
---
 pkgs/by-name/pl/pleroma/mix.nix     | 348 ++++++++++++++++++----------
 pkgs/by-name/pl/pleroma/package.nix |  91 ++------
 2 files changed, 236 insertions(+), 203 deletions(-)

diff --git a/pkgs/by-name/pl/pleroma/mix.nix b/pkgs/by-name/pl/pleroma/mix.nix
index 14f404c78941..3cc44ad2baa1 100644
--- a/pkgs/by-name/pl/pleroma/mix.nix
+++ b/pkgs/by-name/pl/pleroma/mix.nix
@@ -46,12 +46,12 @@ let
 
       bandit = buildMix rec {
         name = "bandit";
-        version = "1.10.4";
+        version = "1.13.1";
 
         src = fetchHex {
           pkg = "bandit";
           version = "${version}";
-          sha256 = "a5faf501042ac1f31d736d9d4a813b3db4ef812e634583b6a457b0928798a51d";
+          sha256 = "39028f0b5a21404661410a6c19275060a9822c9dcca70b7c3e4e4fa50b11da58";
         };
 
         beamDeps = [
@@ -178,14 +178,27 @@ let
         beamDeps = [ tzdata ];
       };
 
+      captcha = buildMix rec {
+        name = "captcha";
+        version = "1.0.4";
+
+        src = fetchHex {
+          pkg = "pleroma_captcha";
+          version = "${version}";
+          sha256 = "aee86d4da3522ef39ba814e6954c4ebe692e72664efcb8fa5819b1335999b577";
+        };
+
+        beamDeps = [ ];
+      };
+
       castore = buildMix rec {
         name = "castore";
-        version = "1.0.15";
+        version = "1.0.22";
 
         src = fetchHex {
           pkg = "castore";
           version = "${version}";
-          sha256 = "96ce4c69d7d5d7a0761420ef743e2f4096253931a3ba69e5ff8ef1844fe446d3";
+          sha256 = "c2a4d42723b4affbc1c3e15d8f6df3f7d8f1f627c84de643383634cce58493d5";
         };
 
         beamDeps = [ ];
@@ -206,12 +219,12 @@ let
 
       certifi = buildRebar3 rec {
         name = "certifi";
-        version = "2.12.0";
+        version = "2.18.0";
 
         src = fetchHex {
           pkg = "certifi";
           version = "${version}";
-          sha256 = "ee68d85df22e554040cdb4be100f33873ac6051387baf6a8f6ce82272340ff1c";
+          sha256 = "a8b61115e393a2298b20451a36beffdabe08e61bc16cc1926d7991f6721103bf";
         };
 
         beamDeps = [ ];
@@ -297,12 +310,12 @@ let
 
       cowboy = buildErlangMk rec {
         name = "cowboy";
-        version = "2.13.0";
+        version = "2.19.0";
 
         src = fetchHex {
           pkg = "cowboy";
           version = "${version}";
-          sha256 = "e724d3a70995025d654c1992c7b11dbfea95205c047d86ff9bf1cda92ddc5614";
+          sha256 = "986dae81f99fcb78ef2d8efc21d738cee189410840eeaf32eca84ada81dcf6d4";
         };
 
         beamDeps = [
@@ -329,12 +342,12 @@ let
 
       cowlib = buildRebar3 rec {
         name = "cowlib";
-        version = "2.15.0";
+        version = "2.21.0";
 
         src = fetchHex {
           pkg = "cowlib";
           version = "${version}";
-          sha256 = "4f00c879a64b4fe7c8fcb42a4281925e9ffdb928820b03c3ad325a617e857532";
+          sha256 = "0960248773762a5319b3c17285028bc76f54f58ef0f9451367401bdf67b46274";
         };
 
         beamDeps = [ ];
@@ -385,12 +398,12 @@ let
 
       db_connection = buildMix rec {
         name = "db_connection";
-        version = "2.8.0";
+        version = "2.10.1";
 
         src = fetchHex {
           pkg = "db_connection";
           version = "${version}";
-          sha256 = "008399dae5eee1bf5caa6e86d204dcb44242c82b1ed5e22c881f2c34da201b15";
+          sha256 = "18ed94c6e627b4bf452dbd4df61b69a35a1e768525140bc1917b7a685026a6a3";
         };
 
         beamDeps = [ telemetry ];
@@ -398,12 +411,12 @@ let
 
       decimal = buildMix rec {
         name = "decimal";
-        version = "2.3.0";
+        version = "3.2.0";
 
         src = fetchHex {
           pkg = "decimal";
           version = "${version}";
-          sha256 = "a4d66355cb29cb47c3cf30e71329e58361cfcb37c34235ef3bf1d7bf3773aeac";
+          sha256 = "190bca80580ce61aa69bb0eacadd7677710205c770225c2c2c07e32a5c31b234";
         };
 
         beamDeps = [ ];
@@ -435,27 +448,14 @@ let
         beamDeps = [ erlex ];
       };
 
-      earmark = buildMix rec {
-        name = "earmark";
-        version = "1.4.46";
-
-        src = fetchHex {
-          pkg = "earmark";
-          version = "${version}";
-          sha256 = "798d86db3d79964e759ddc0c077d5eb254968ed426399fbf5a62de2b5ff8910a";
-        };
-
-        beamDeps = [ ];
-      };
-
       earmark_parser = buildMix rec {
         name = "earmark_parser";
-        version = "1.4.44";
+        version = "1.4.46";
 
         src = fetchHex {
           pkg = "earmark_parser";
           version = "${version}";
-          sha256 = "4778ac752b4701a5599215f7030989c989ffdc4f6df457c5f36938cc2d2a2750";
+          sha256 = "9c44636e8a1c68c62f526b2dcd85d941dbbcee7ab82cf64ba06ce28bef8e89f5";
         };
 
         beamDeps = [ ];
@@ -463,12 +463,12 @@ let
 
       ecto = buildMix rec {
         name = "ecto";
-        version = "3.13.2";
+        version = "3.14.0";
 
         src = fetchHex {
           pkg = "ecto";
           version = "${version}";
-          sha256 = "669d9291370513ff56e7b7e7081b7af3283d02e046cf3d403053c557894a0b3e";
+          sha256 = "130d69ffb4285f9ce4792b65dfbb994fd13ea4cbc3cbea2524b199aa3de84af3";
         };
 
         beamDeps = [
@@ -514,16 +514,17 @@ let
 
       ecto_sql = buildMix rec {
         name = "ecto_sql";
-        version = "3.13.2";
+        version = "3.14.0";
 
         src = fetchHex {
           pkg = "ecto_sql";
           version = "${version}";
-          sha256 = "539274ab0ecf1a0078a6a72ef3465629e4d6018a3028095dc90f60a19c371717";
+          sha256 = "f4d8d36faf294c9417b5a37ec7ac8217ee2abdef5fcf197ba690f361548d3949";
         };
 
         beamDeps = [
           db_connection
+          decimal
           ecto
           postgrex
           telemetry
@@ -766,12 +767,12 @@ let
 
       finch = buildMix rec {
         name = "finch";
-        version = "0.20.0";
+        version = "0.23.0";
 
         src = fetchHex {
           pkg = "finch";
           version = "${version}";
-          sha256 = "2658131a74d051aabfcba936093c903b8e89da9a1b63e430bee62045fa9b2ee2";
+          sha256 = "80e58d3f936f57e3fdf404f83a3642897ae6d9fb642934e46da4d8fe761b99d5";
         };
 
         beamDeps = [
@@ -840,46 +841,59 @@ let
 
       gun = buildRebar3 rec {
         name = "gun";
-        version = "2.2.0";
+        version = "2.7.0";
 
         src = fetchHex {
           pkg = "gun";
           version = "${version}";
-          sha256 = "76022700c64287feb4df93a1795cff6741b83fb37415c40c34c38d2a4645261a";
+          sha256 = "2a90d073069e72654b6c9a91fae365b746ff5ce385a4a5bbf71ef53a8bf95d82";
         };
 
         beamDeps = [ cowlib ];
       };
 
+      h2 = buildRebar3 rec {
+        name = "h2";
+        version = "0.11.0";
+
+        src = fetchHex {
+          pkg = "h2";
+          version = "${version}";
+          sha256 = "c61f24361d0dc76375eaf35c2bf0e01235d81b7685538df571db036467fac358";
+        };
+
+        beamDeps = [ ];
+      };
+
       hackney = buildRebar3 rec {
         name = "hackney";
-        version = "1.20.1";
+        version = "4.7.3";
 
         src = fetchHex {
           pkg = "hackney";
           version = "${version}";
-          sha256 = "fe9094e5f1a2a2c0a7d10918fee36bfec0ec2a979994cff8cfe8058cd9af38e3";
+          sha256 = "3f460e01d5a1abba39c32d06e9a733bb76e35d1ab87a83868b6bb29d646fe25f";
         };
 
         beamDeps = [
           certifi
+          h2
           idna
-          metrics
           mimerl
           parse_trans
           ssl_verify_fun
-          unicode_util_compat
+          webtransport
         ];
       };
 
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
@@ -900,25 +914,25 @@ let
 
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
         name = "httpoison";
-        version = "1.8.2";
+        version = "3.0.0";
 
         src = fetchHex {
           pkg = "httpoison";
           version = "${version}";
-          sha256 = "2bb350d26972e30c96e2ca74a1aaf8293d61d0742ff17f01e0279fef11599921";
+          sha256 = "9130197b7658901c493d6fcfb842fb9676300fa8a6c8ed058c8889cf1a77f3c2";
         };
 
         beamDeps = [ hackney ];
@@ -926,25 +940,25 @@ let
 
       idna = buildRebar3 rec {
         name = "idna";
-        version = "6.1.1";
+        version = "7.1.0";
 
         src = fetchHex {
           pkg = "idna";
           version = "${version}";
-          sha256 = "92376eb7894412ed19ac475e4a86f7b413c1b9fbb5bd16dccd57934157944cea";
+          sha256 = "6ae959a025bf36df61a8cab8508d9654891b5426a84c44d82deaffd6ddf8c71f";
         };
 
-        beamDeps = [ unicode_util_compat ];
+        beamDeps = [ ];
       };
 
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
@@ -952,12 +966,12 @@ let
 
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
@@ -1043,12 +1057,12 @@ let
 
       majic = buildMix rec {
         name = "majic";
-        version = "1.1.1";
+        version = "1.2.0";
 
         src = fetchHex {
           pkg = "majic";
           version = "${version}";
-          sha256 = "7fbb0372f0447b3f777056177d6ab3f009742e68474f850521ff56b84bd85b96";
+          sha256 = "0bd0c65f8e4dcc595757d957577f6151b59246da9614ba87debfdc641ccc0514";
         };
 
         beamDeps = [
@@ -1152,12 +1166,12 @@ let
 
       mint = buildMix rec {
         name = "mint";
-        version = "1.7.1";
+        version = "1.11.0";
 
         src = fetchHex {
           pkg = "mint";
           version = "${version}";
-          sha256 = "fceba0a4d0f24301ddee3024ae116df1c3f4bb7a563a731f45fdfeb9d39a231b";
+          sha256 = "c6279ba2d6aa3a383a1d4cfbe7b59f42e6efd400f58d8e2acfeac48a438693ab";
         };
 
         beamDeps = [
@@ -1166,6 +1180,22 @@ let
         ];
       };
 
+      mix_audit = buildMix rec {
+        name = "mix_audit";
+        version = "2.1.5";
+
+        src = fetchHex {
+          pkg = "mix_audit";
+          version = "${version}";
+          sha256 = "87f9298e21da32f697af535475860dc1d3617a010e0b418d2ec6142bc8b42d69";
+        };
+
+        beamDeps = [
+          jason
+          yaml_elixir
+        ];
+      };
+
       mochiweb = buildRebar3 rec {
         name = "mochiweb";
         version = "2.18.0";
@@ -1259,12 +1289,12 @@ let
 
       nimble_ownership = buildMix rec {
         name = "nimble_ownership";
-        version = "1.0.1";
+        version = "1.0.2";
 
         src = fetchHex {
           pkg = "nimble_ownership";
           version = "${version}";
-          sha256 = "3825e461025464f519f3f3e4a1f9b68c47dc151369611629ad08b636b73bb22d";
+          sha256 = "098af64e1f6f8609c6672127cfe9e9590a5d3fcdd82bc17a377b8692fd81a879";
         };
 
         beamDeps = [ ];
@@ -1272,12 +1302,12 @@ let
 
       nimble_parsec = buildMix rec {
         name = "nimble_parsec";
-        version = "0.6.0";
+        version = "1.4.2";
 
         src = fetchHex {
           pkg = "nimble_parsec";
           version = "${version}";
-          sha256 = "27eac315a94909d4dc68bc07a4a83e06c8379237c5ea528a9acff4ca1c873c52";
+          sha256 = "4b21398942dda052b403bbe1da991ccd03a053668d147d53fb8c4e0efe09c973";
         };
 
         beamDeps = [ ];
@@ -1343,6 +1373,19 @@ let
         beamDeps = [ oban ];
       };
 
+      oban_plugins_lazarus = buildMix rec {
+        name = "oban_plugins_lazarus";
+        version = "0.1.1";
+
+        src = fetchHex {
+          pkg = "oban_plugins_lazarus";
+          version = "${version}";
+          sha256 = "7e9c51bc44d33f71c0a52cf0cd5c8d4c70380ede065c1042013f5123f2fc9729";
+        };
+
+        beamDeps = [ oban ];
+      };
+
       oban_web = buildMix rec {
         name = "oban_web";
         version = "2.11.6";
@@ -1382,12 +1425,12 @@ let
 
       open_api_spex = buildMix rec {
         name = "open_api_spex";
-        version = "3.22.0";
+        version = "3.22.3";
 
         src = fetchHex {
           pkg = "open_api_spex";
           version = "${version}";
-          sha256 = "dd751ddbdd709bb4a5313e9a24530da6e66594773c7242a0c2592cbd9f589063";
+          sha256 = "5f74f1878fdc38f8e961b0b943ac7af88dcf3a82a0c0ef6680ddfd3d161aecbd";
         };
 
         beamDeps = [
@@ -1400,12 +1443,12 @@ let
 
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
@@ -1424,6 +1467,30 @@ let
         beamDeps = [ comeonin ];
       };
 
+      phoenix = buildMix rec {
+        name = "phoenix";
+        version = "1.8.11";
+
+        src = fetchHex {
+          pkg = "phoenix";
+          version = "${version}";
+          sha256 = "44f028f4129e5a29487e868f84903373e3d032da151ad0c789c3849f464e7351";
+        };
+
+        beamDeps = [
+          bandit
+          jason
+          phoenix_pubsub
+          phoenix_template
+          phoenix_view
+          plug
+          plug_cowboy
+          plug_crypto
+          telemetry
+          websock_adapter
+        ];
+      };
+
       phoenix_ecto = buildMix rec {
         name = "phoenix_ecto";
         version = "4.6.5";
@@ -1492,14 +1559,12 @@ let
 
       phoenix_live_view = buildMix rec {
         name = "phoenix_live_view";
-        version = "1.1.19";
+        version = "1.2.9";
 
-        builInputs = [
-        ];
         src = fetchHex {
           pkg = "phoenix_live_view";
           version = "${version}";
-          sha256 = "sha256-1a01fWshVipbQx8K0J3+dtuc5WSMaUnxqsM0yMRFXTI=";
+          sha256 = "2f9528c3d7046edabbb30a91710ca33988f8d8bc20a964a1fc48b32134572afa";
         };
 
         beamDeps = [
@@ -1511,17 +1576,16 @@ let
           plug
           telemetry
         ];
-
       };
 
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
@@ -1576,14 +1640,27 @@ let
         ];
       };
 
+      pleroma_mfm_parser = buildMix rec {
+        name = "pleroma_mfm_parser";
+        version = "0.2.1";
+
+        src = fetchHex {
+          pkg = "pleroma_mfm_parser";
+          version = "${version}";
+          sha256 = "ec4845461da95d63ab3d592086d65114c45057a1f2d48d768f3def45b0d7696f";
+        };
+
+        beamDeps = [ ];
+      };
+
       plug = buildMix rec {
         name = "plug";
-        version = "1.19.1";
+        version = "1.20.3";
 
         src = fetchHex {
           pkg = "plug";
           version = "${version}";
-          sha256 = "560a0017a8f6d5d30146916862aaf9300b7280063651dd7e532b8be168511e62";
+          sha256 = "be266aee1b8536ef6409d58cf39a3121319f0ec47cfa1b24024485aa0e76ad76";
         };
 
         beamDeps = [
@@ -1595,12 +1672,12 @@ let
 
       plug_cowboy = buildMix rec {
         name = "plug_cowboy";
-        version = "2.7.4";
+        version = "2.9.0";
 
         src = fetchHex {
           pkg = "plug_cowboy";
           version = "${version}";
-          sha256 = "9b85632bd7012615bae0a5d70084deb1b25d2bcbb32cab82d1e9a1e023168aa3";
+          sha256 = "2002bafba4f3a45b55a58e68d70211b153a7ed18d37edb1ceb6e96e7a92c422e";
         };
 
         beamDeps = [
@@ -1612,12 +1689,12 @@ let
 
       plug_crypto = buildMix rec {
         name = "plug_crypto";
-        version = "2.1.1";
+        version = "2.2.1";
 
         src = fetchHex {
           pkg = "plug_crypto";
           version = "${version}";
-          sha256 = "6470bce6ffe41c8bd497612ffde1a7e4af67f36a15eea5f921af71cf3e11247c";
+          sha256 = "4417ccbd8f85e627321cd07d2ab9c4b621f1fd883b9905af241f9b4b780b94b6";
         };
 
         beamDeps = [ ];
@@ -1664,12 +1741,12 @@ let
 
       postgrex = buildMix rec {
         name = "postgrex";
-        version = "0.21.1";
+        version = "0.22.4";
 
         src = fetchHex {
           pkg = "postgrex";
           version = "${version}";
-          sha256 = "27d8d21c103c3cc68851b533ff99eef353e6a0ff98dc444ea751de43eb48bdac";
+          sha256 = "4aae45a2d60e35b04eea2602440be152fae332901f1fc7a60fc7cb7f0f9a9c5a";
         };
 
         beamDeps = [
@@ -1780,12 +1857,12 @@ let
 
       quic = buildRebar3 rec {
         name = "quic";
-        version = "0.10.2";
+        version = "1.8.0";
 
         src = fetchHex {
           pkg = "quic";
           version = "${version}";
-          sha256 = "7c196a66973c877a59768a5687f0a0610ff11817254d0a4e45cc4e3a16b1d00b";
+          sha256 = "6b1f8f08a45412ac503bc6771efb8edc696bb14079bc48d2ca960b92933da8a4";
         };
 
         beamDeps = [ ];
@@ -1793,12 +1870,12 @@ let
 
       ranch = buildRebar3 rec {
         name = "ranch";
-        version = "2.2.0";
+        version = "2.2.1";
 
         src = fetchHex {
           pkg = "ranch";
           version = "${version}";
-          sha256 = "fa0b99a1780c80218a4197a59ea8d3bdae32fbff7e88527d7d8a4787eff4f8e7";
+          sha256 = "55f05cce20ec2da1d90de5d5981afb93dbfc01325fc7e933189aa5c62f037c24";
         };
 
         beamDeps = [ ];
@@ -1817,19 +1894,19 @@ let
         beamDeps = [ ];
       };
 
-      rustler = buildMix rec {
-        name = "rustler";
-        version = "0.30.0";
+      remote_ip = buildMix rec {
+        name = "remote_ip";
+        version = "1.2.0";
 
         src = fetchHex {
-          pkg = "rustler";
+          pkg = "remote_ip";
           version = "${version}";
-          sha256 = "9ef1abb6a7dda35c47cfc649e6a5a61663af6cf842a55814a554a84607dee389";
+          sha256 = "2ff91de19c48149ce19ed230a81d377186e4412552a597d6a5137373e5877cb7";
         };
 
         beamDeps = [
-          jason
-          toml
+          combine
+          plug
         ];
       };
 
@@ -1887,12 +1964,12 @@ let
 
       swoosh = buildMix rec {
         name = "swoosh";
-        version = "1.16.12";
+        version = "1.28.0";
 
         src = fetchHex {
           pkg = "swoosh";
           version = "${version}";
-          sha256 = "0e262df1ae510d59eeaaa3db42189a2aa1b3746f73771eb2616fc3f7ee63cc20";
+          sha256 = "bb5c0b7c988beb53786254a61580597fe1017a652039061ee2b4c28b5097b10e";
         };
 
         beamDeps = [
@@ -1902,6 +1979,7 @@ let
           finch
           gen_smtp
           hackney
+          idna
           jason
           mail
           mime
@@ -1913,19 +1991,6 @@ let
         ];
       };
 
-      syslog = buildRebar3 rec {
-        name = "syslog";
-        version = "1.1.0";
-
-        src = fetchHex {
-          pkg = "syslog";
-          version = "${version}";
-          sha256 = "4c6a41373c7e20587be33ef841d3de6f3beba08519809329ecc4d27b15b659e1";
-        };
-
-        beamDeps = [ ];
-      };
-
       table_rex = buildMix rec {
         name = "table_rex";
         version = "4.1.0";
@@ -1996,12 +2061,12 @@ let
 
       tesla = buildMix rec {
         name = "tesla";
-        version = "1.15.3";
+        version = "1.20.0";
 
         src = fetchHex {
           pkg = "tesla";
           version = "${version}";
-          sha256 = "98bb3d4558abc67b92fb7be4cd31bb57ca8d80792de26870d362974b58caeda7";
+          sha256 = "3ecb41cb458772332752c3acdfe983e23abb991f5a43cfd69a64e9ea3f4b0061";
         };
 
         beamDeps = [
@@ -2020,12 +2085,12 @@ let
 
       thousand_island = buildMix rec {
         name = "thousand_island";
-        version = "1.4.3";
+        version = "1.6.0";
 
         src = fetchHex {
           pkg = "thousand_island";
           version = "${version}";
-          sha256 = "6e4ce09b0fd761a58594d02814d40f77daff460c48a7354a15ab353bb998ea0b";
+          sha256 = "4d4720470f091fc21a1311777c2ac66916c43621bffc068590c9f9bb3cd057a3";
         };
 
         beamDeps = [ telemetry ];
@@ -2048,19 +2113,6 @@ let
         ];
       };
 
-      toml = buildMix rec {
-        name = "toml";
-        version = "0.7.0";
-
-        src = fetchHex {
-          pkg = "toml";
-          version = "${version}";
-          sha256 = "0690246a2478c1defd100b0c9b89b4ea280a22be9a7b313a8a058a2408a2fa70";
-        };
-
-        beamDeps = [ ];
-      };
-
       trailing_format_plug = buildMix rec {
         name = "trailing_format_plug";
         version = "0.0.7";
@@ -2173,12 +2225,12 @@ let
 
       websock_adapter = buildMix rec {
         name = "websock_adapter";
-        version = "0.5.8";
+        version = "0.5.9";
 
         src = fetchHex {
           pkg = "websock_adapter";
           version = "${version}";
-          sha256 = "315b9a1865552212b5f35140ad194e67ce31af45bcee443d4ecb96b5fd3f3782";
+          sha256 = "5534d5c9adad3c18a0f58a9371220d75a803bf0b9a3d87e6fe072faaeed76a08";
         };
 
         beamDeps = [
@@ -2201,6 +2253,48 @@ let
 
         beamDeps = [ ];
       };
+
+      webtransport = buildRebar3 rec {
+        name = "webtransport";
+        version = "0.4.4";
+
+        src = fetchHex {
+          pkg = "webtransport";
+          version = "${version}";
+          sha256 = "80a6641e0f6628938ceee4c9d7a4f6d48a6089890da1ae3288ca8dab13a6005e";
+        };
+
+        beamDeps = [
+          h2
+          quic
+        ];
+      };
+
+      yamerl = buildRebar3 rec {
+        name = "yamerl";
+        version = "0.10.0";
+
+        src = fetchHex {
+          pkg = "yamerl";
+          version = "${version}";
+          sha256 = "346adb2963f1051dc837a2364e4acf6eb7d80097c0f53cbdc3046ec8ec4b4e6e";
+        };
+
+        beamDeps = [ ];
+      };
+
+      yaml_elixir = buildMix rec {
+        name = "yaml_elixir";
+        version = "2.12.2";
+
+        src = fetchHex {
+          pkg = "yaml_elixir";
+          version = "${version}";
+          sha256 = "e7c1b10122f973e6558462d51c39026ba0e14afbc6745318e990ea82cfe9e159";
+        };
+
+        beamDeps = [ yamerl ];
+      };
     };
 in
 self
diff --git a/pkgs/by-name/pl/pleroma/package.nix b/pkgs/by-name/pl/pleroma/package.nix
index 9872b6d1f24b..70052ad23b85 100644
--- a/pkgs/by-name/pl/pleroma/package.nix
+++ b/pkgs/by-name/pl/pleroma/package.nix
@@ -19,14 +19,14 @@ let
 in
 beamPackages.mixRelease rec {
   pname = "pleroma";
-  version = "2.10.2";
+  version = "2.11.0";
 
   src = fetchFromForgejo {
     domain = "git.pleroma.social";
     owner = "pleroma";
     repo = "pleroma";
     rev = "v${version}";
-    hash = "sha256-5BFzV2alNDjO/bS08+V4idzFaXQLr+4pNlLLXayBqIE=";
+    hash = "sha256-yQcvmoqKepL5l1YbWsgTBN0XGKSBLF4Rz9n+SJTcfo0=";
   };
 
   patches = [ ./Revert-Config-Restrict-permissions-of-OTP-config.patch ];
@@ -34,53 +34,8 @@ beamPackages.mixRelease rec {
   mixNixDeps = import ./mix.nix {
     inherit beamPackages lib;
     overrides = final: prev: {
-      # Upstream is pointing to
-      # https://github.com/feld/phoenix/commits/v1.7.14-websocket-headers/
-      # which is v1.7.14 with an extra patch applied on top.
-      phoenix = beamPackages.buildMix {
-        name = "phoenix";
-        version = "1.7.14-websocket-headers";
-        src = fetchFromGitHub {
-          owner = "phoenixframework";
-          repo = "phoenix";
-          tag = "v1.7.14";
-          hash = "sha256-hb8k0bUl28re1Bv2AIs17VHOP8zIyCfbpaVydu1Dh24=";
-        };
-        patches = [
-          (fetchpatch {
-            name = "0001-Support-passing-through-the-value-of-the-sec-websocket-protocol-header.patch";
-            url = "https://github.com/feld/phoenix/commit/fb6dc76c657422e49600896c64aab4253fceaef6.patch";
-            hash = "sha256-eMla+D3EcVTc1WwlRaKvLPV5eXwGfAgZOxiYlGSkBIQ=";
-          })
-        ];
-        beamDeps = with final; [
-          phoenix_pubsub
-          plug
-          plug_crypto
-          telemetry
-          phoenix_template
-          websock_adapter
-          phoenix_view
-          castore
-          plug_cowboy
-          jason
-        ];
-      };
       # mix2nix does not support git dependencies yet,
       # so we need to add them manually
-      captcha = beamPackages.buildMix {
-        name = "captcha";
-        version = "0.1.0";
-
-        src = fetchFromForgejo {
-          domain = "git.pleroma.social";
-          owner = "pleroma/elixir-libraries";
-          repo = "elixir-captcha";
-          rev = "e7b7cc34cc16b383461b966484c297e4ec9aeef6";
-          hash = "sha256-gcsZ8BzmKfSeX2QsWDxQd34nKxIM0eJKBAaxxYyFSlg=";
-        };
-        beamDeps = [ ];
-      };
       prometheus_ex = beamPackages.buildMix {
         name = "prometheus_ex";
         version = "3.0.5";
@@ -93,34 +48,20 @@ beamPackages.mixRelease rec {
         };
         beamDeps = with final; [ prometheus ];
       };
-      oban_plugins_lazarus = beamPackages.buildMix {
-        name = "oban_plugins_lazarus";
-        version = "0.1.0";
-        src = fetchFromForgejo {
-          domain = "git.pleroma.social";
-          owner = "pleroma/elixir-libraries";
-          repo = "oban_plugins_lazarus";
-          rev = "e49fc355baaf0e435208bf5f534d31e26e897711";
-          hash = "sha256-zSzPniRN7jQLAEGGOuwserDSLy2lSZ74NFMD/IOBsC8=";
-        };
-        beamDeps = with final; [ oban ];
-      };
-      remote_ip = beamPackages.buildMix {
-        name = "remote_ip";
-        version = "0.1.5";
-
-        src = fetchFromForgejo {
-          domain = "git.pleroma.social";
-          owner = "pleroma/elixir-libraries";
-          repo = "remote_ip";
-          rev = "b647d0deecaa3acb140854fe4bda5b7e1dc6d1c8";
-          hash = "sha256-pgON0uhTPVeeAC866Qz24Jvm1okoAECAHJrRzqaq+zA=";
+
+      syslog = beamPackages.buildRebar3 {
+        name = "syslog";
+        # the pleroma lockfile points to this git rev.
+        # erlang-syslog did not get a release since 2021. A bunch of
+        # fixes appeared since on main :/
+        version = "unstable-614a1fde7a8654bee2815b599bbdaae1bb0323b5";
+        src = fetchFromGitHub {
+          owner = "Vagabond";
+          repo = "erlang-syslog";
+          rev = "614a1fde7a8654bee2815b599bbdaae1bb0323b5";
+          hash = "sha256-Zs4gBs1bm2Grs+TRjtR89tPA0NmRN48yAtl1v4vU4KA=";
         };
-        beamDeps = with final; [
-          combine
-          plug
-          inet_cidr
-        ];
+        buildPlugins = with beamPackages; [ pc ];
       };
       majic = prev.majic.override { buildInputs = [ file ]; };
       # Some additional build inputs and build fixes
@@ -134,8 +75,6 @@ beamPackages.mixRelease rec {
         dontUseCmakeConfigure = true;
       };
 
-      syslog = prev.syslog.override { buildPlugins = with beamPackages; [ pc ]; };
-
       phoenix_live_view = prev.phoenix_live_view.override {
         # This listener breaks with elixir 1.18.
         # It's only using for dev, let's remove it.
