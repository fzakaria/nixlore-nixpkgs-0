From: "Picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: 2.9.1 -> 2.10.0
Date: Wed, 14 Jan 2026 10:03:21 +0000
Message-ID: <479989.patch.9fd6e9a1767f@nixpkgs.nixlore.dev>
In-Reply-To: <479989@nixpkgs.nixlore.dev>
References: <479989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479989/commits/9fd6e9a1767fc3b18a67d9329028651c9d61777e
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.pleroma.social/pleroma/pleroma/-/releases/v2.10.0
---
 pkgs/by-name/pl/pleroma/mix.nix     | 255 +++++++++++++++-------------
 pkgs/by-name/pl/pleroma/package.nix |  20 ++-
 2 files changed, 151 insertions(+), 124 deletions(-)

diff --git a/pkgs/by-name/pl/pleroma/mix.nix b/pkgs/by-name/pl/pleroma/mix.nix
index 4347e45fa236..391703350132 100644
--- a/pkgs/by-name/pl/pleroma/mix.nix
+++ b/pkgs/by-name/pl/pleroma/mix.nix
@@ -30,12 +30,12 @@ let
 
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
@@ -46,12 +46,12 @@ let
 
       bandit = buildMix rec {
         name = "bandit";
-        version = "1.5.5";
+        version = "1.5.7";
 
         src = fetchHex {
           pkg = "bandit";
           version = "${version}";
-          sha256 = "f21579a29ea4bc08440343b2b5f16f7cddf2fea5725d31b72cf973ec729079e1";
+          sha256 = "f2dd92ae87d2cbea2fa9aa1652db157b6cba6c405cb44d4f6dd87abba41371cd";
         };
 
         beamDeps = [
@@ -107,12 +107,12 @@ let
 
       benchee = buildMix rec {
         name = "benchee";
-        version = "1.3.0";
+        version = "1.4.0";
 
         src = fetchHex {
           pkg = "benchee";
           version = "${version}";
-          sha256 = "34f4294068c11b2bd2ebf2c59aac9c7da26ffa0068afdf3419f1b176e16c5f81";
+          sha256 = "299cd10dd8ce51c9ea3ddb74bb150f93d25e968f93e4c1fa31698a8e4fa5d715";
         };
 
         beamDeps = [
@@ -180,12 +180,12 @@ let
 
       castore = buildMix rec {
         name = "castore";
-        version = "1.0.8";
+        version = "1.0.15";
 
         src = fetchHex {
           pkg = "castore";
           version = "${version}";
-          sha256 = "0b2b66d2ee742cb1d9cb8c8be3b43c3a70ee8651f37b75a8b982e036752983f1";
+          sha256 = "96ce4c69d7d5d7a0761420ef743e2f4096253931a3ba69e5ff8ef1844fe446d3";
         };
 
         beamDeps = [ ];
@@ -193,12 +193,12 @@ let
 
       cc_precompiler = buildMix rec {
         name = "cc_precompiler";
-        version = "0.1.9";
+        version = "0.1.11";
 
         src = fetchHex {
           pkg = "cc_precompiler";
           version = "${version}";
-          sha256 = "9dcab3d0f3038621f1601f13539e7a9ee99843862e66ad62827b0c42b2f58a54";
+          sha256 = "3427232caf0835f94680e5bcf082408a70b48ad68a5f5c0b02a3bea9f3a075b9";
         };
 
         beamDeps = [ elixir_make ];
@@ -232,12 +232,12 @@ let
 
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
@@ -284,12 +284,12 @@ let
 
       covertool = buildRebar3 rec {
         name = "covertool";
-        version = "2.0.6";
+        version = "2.0.7";
 
         src = fetchHex {
           pkg = "covertool";
           version = "${version}";
-          sha256 = "5db3fcd82180d8ea4ad857d4d1ab21a8d31b5aee0d60d2f6c0f9e25a411d1e21";
+          sha256 = "46158ed6e1a0df7c0a912e314c7b8e053bd74daa5fc6b790614922a155b5720c";
         };
 
         beamDeps = [ ];
@@ -297,12 +297,12 @@ let
 
       cowboy = buildErlangMk rec {
         name = "cowboy";
-        version = "2.12.0";
+        version = "2.13.0";
 
         src = fetchHex {
           pkg = "cowboy";
           version = "${version}";
-          sha256 = "8a7abe6d183372ceb21caa2709bec928ab2b72e18a3911aa1771639bef82651e";
+          sha256 = "e724d3a70995025d654c1992c7b11dbfea95205c047d86ff9bf1cda92ddc5614";
         };
 
         beamDeps = [
@@ -329,12 +329,12 @@ let
 
       cowlib = buildRebar3 rec {
         name = "cowlib";
-        version = "2.13.0";
+        version = "2.15.0";
 
         src = fetchHex {
           pkg = "cowlib";
           version = "${version}";
-          sha256 = "e1e1284dc3fc030a64b1ad0d8382ae7e99da46c3246b815318a4b848873800a4";
+          sha256 = "4f00c879a64b4fe7c8fcb42a4281925e9ffdb928820b03c3ad325a617e857532";
         };
 
         beamDeps = [ ];
@@ -342,12 +342,12 @@ let
 
       credo = buildMix rec {
         name = "credo";
-        version = "1.7.7";
+        version = "1.7.12";
 
         src = fetchHex {
           pkg = "credo";
           version = "${version}";
-          sha256 = "8bc87496c9aaacdc3f90f01b7b0582467b69b4bd2441fe8aae3109d843cc2f2e";
+          sha256 = "8493d45c656c5427d9c729235b99d498bd133421f3e0a683e5c1b561471291e5";
         };
 
         beamDeps = [
@@ -385,12 +385,12 @@ let
 
       db_connection = buildMix rec {
         name = "db_connection";
-        version = "2.7.0";
+        version = "2.8.0";
 
         src = fetchHex {
           pkg = "db_connection";
           version = "${version}";
-          sha256 = "dcf08f31b2701f857dfc787fbad78223d61a32204f217f15e881dd93e4bdd3ff";
+          sha256 = "008399dae5eee1bf5caa6e86d204dcb44242c82b1ed5e22c881f2c34da201b15";
         };
 
         beamDeps = [ telemetry ];
@@ -398,12 +398,12 @@ let
 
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
@@ -424,12 +424,12 @@ let
 
       dialyxir = buildMix rec {
         name = "dialyxir";
-        version = "1.4.3";
+        version = "1.4.6";
 
         src = fetchHex {
           pkg = "dialyxir";
           version = "${version}";
-          sha256 = "bf2cfb75cd5c5006bec30141b131663299c661a864ec7fbbc72dfa557487a986";
+          sha256 = "8cf5615c5cd4c2da6c501faae642839c8405b49f8aa057ad4ae401cb808ef64d";
         };
 
         beamDeps = [ erlex ];
@@ -450,12 +450,12 @@ let
 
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
@@ -463,12 +463,12 @@ let
 
       ecto = buildMix rec {
         name = "ecto";
-        version = "3.11.2";
+        version = "3.13.2";
 
         src = fetchHex {
           pkg = "ecto";
           version = "${version}";
-          sha256 = "3c38bca2c6f8d8023f2145326cc8a80100c3ffe4dcbd9842ff867f7fc6156c65";
+          sha256 = "669d9291370513ff56e7b7e7081b7af3283d02e046cf3d403053c557894a0b3e";
         };
 
         beamDeps = [
@@ -497,12 +497,12 @@ let
 
       ecto_psql_extras = buildMix rec {
         name = "ecto_psql_extras";
-        version = "0.7.15";
+        version = "0.8.8";
 
         src = fetchHex {
           pkg = "ecto_psql_extras";
           version = "${version}";
-          sha256 = "b6127f3a5c6fc3d84895e4768cc7c199f22b48b67d6c99b13fbf4a374e73f039";
+          sha256 = "04c63d92b141723ad6fed2e60a4b461ca00b3594d16df47bbc48f1f4534f2c49";
         };
 
         beamDeps = [
@@ -514,12 +514,12 @@ let
 
       ecto_sql = buildMix rec {
         name = "ecto_sql";
-        version = "3.11.3";
+        version = "3.13.2";
 
         src = fetchHex {
           pkg = "ecto_sql";
           version = "${version}";
-          sha256 = "e5f36e3d736b99c7fee3e631333b8394ade4bafe9d96d35669fca2d81c2be928";
+          sha256 = "539274ab0ecf1a0078a6a72ef3465629e4d6018a3028095dc90f60a19c371717";
         };
 
         beamDeps = [
@@ -561,12 +561,12 @@ let
 
       erlex = buildMix rec {
         name = "erlex";
-        version = "0.2.6";
+        version = "0.2.7";
 
         src = fetchHex {
           pkg = "erlex";
           version = "${version}";
-          sha256 = "2ed2e25711feb44d52b17d2780eabf998452f6efda104877a3881c2f8c0c0c75";
+          sha256 = "3ed95f79d1a844c3f6bf0cea61e0d5612a42ce56da9c03f01df538685365efb0";
         };
 
         beamDeps = [ ];
@@ -617,12 +617,12 @@ let
 
       ex_aws_s3 = buildMix rec {
         name = "ex_aws_s3";
-        version = "2.5.3";
+        version = "2.5.8";
 
         src = fetchHex {
           pkg = "ex_aws_s3";
           version = "${version}";
-          sha256 = "4f09dd372cc386550e484808c5ac5027766c8d0cd8271ccc578b82ee6ef4f3b8";
+          sha256 = "84e512ca2e0ae6a6c497036dff06d4493ffb422cfe476acc811d7c337c16691c";
         };
 
         beamDeps = [
@@ -633,12 +633,12 @@ let
 
       ex_const = buildMix rec {
         name = "ex_const";
-        version = "0.2.4";
+        version = "0.3.0";
 
         src = fetchHex {
           pkg = "ex_const";
           version = "${version}";
-          sha256 = "96fd346610cc992b8f896ed26a98be82ac4efb065a0578f334a32d60a3ba9767";
+          sha256 = "76546322abb9e40ee4a2f454cf1c8a5b25c3672fa79bed1ea52c31e0d2428ca9";
         };
 
         beamDeps = [ ];
@@ -646,12 +646,12 @@ let
 
       ex_doc = buildMix rec {
         name = "ex_doc";
-        version = "0.31.1";
+        version = "0.38.2";
 
         src = fetchHex {
           pkg = "ex_doc";
           version = "${version}";
-          sha256 = "3178c3a407c557d8343479e1ff117a96fd31bafe52a039079593fb0524ef61b0";
+          sha256 = "732f2d972e42c116a70802f9898c51b54916e542cc50968ac6980512ec90f42b";
         };
 
         beamDeps = [
@@ -663,12 +663,12 @@ let
 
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
@@ -721,12 +721,12 @@ let
 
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
@@ -766,16 +766,15 @@ let
 
       finch = buildMix rec {
         name = "finch";
-        version = "0.18.0";
+        version = "0.20.0";
 
         src = fetchHex {
           pkg = "finch";
           version = "${version}";
-          sha256 = "69f5045b042e531e53edc2574f15e25e735b522c37e2ddb766e15b979e03aa65";
+          sha256 = "2658131a74d051aabfcba936093c903b8e89da9a1b63e430bee62045fa9b2ee2";
         };
 
         beamDeps = [
-          castore
           mime
           mint
           nimble_options
@@ -802,12 +801,12 @@ let
 
       floki = buildMix rec {
         name = "floki";
-        version = "0.35.2";
+        version = "0.38.0";
 
         src = fetchHex {
           pkg = "floki";
           version = "${version}";
-          sha256 = "6b05289a8e9eac475f644f09c2e4ba7e19201fd002b89c28c1293e7bd16773d9";
+          sha256 = "a5943ee91e93fb2d635b612caf5508e36d37548e84928463ef9dd986f0d1abd9";
         };
 
         beamDeps = [ ];
@@ -841,12 +840,12 @@ let
 
       gun = buildRebar3 rec {
         name = "gun";
-        version = "2.0.1";
+        version = "2.2.0";
 
         src = fetchHex {
           pkg = "gun";
           version = "${version}";
-          sha256 = "a10bc8d6096b9502205022334f719cc9a08d9adcfbfc0dbee9ef31b56274a20b";
+          sha256 = "76022700c64287feb4df93a1795cff6741b83fb37415c40c34c38d2a4645261a";
         };
 
         beamDeps = [ cowlib ];
@@ -875,12 +874,12 @@ let
 
       hpax = buildMix rec {
         name = "hpax";
-        version = "0.2.0";
+        version = "1.0.3";
 
         src = fetchHex {
           pkg = "hpax";
           version = "${version}";
-          sha256 = "bea06558cdae85bed075e6c036993d43cd54d447f76d8190a8db0dc5893fa2f1";
+          sha256 = "8eab6e1cfa8d5918c2ce4ba43588e894af35dbd8e91e6e55c817bca5847df34a";
         };
 
         beamDeps = [ ];
@@ -966,12 +965,12 @@ let
 
       joken = buildMix rec {
         name = "joken";
-        version = "2.6.0";
+        version = "2.6.2";
 
         src = fetchHex {
           pkg = "joken";
           version = "${version}";
-          sha256 = "5a95b05a71cd0b54abd35378aeb1d487a23a52c324fa7efdffc512b655b5aaa7";
+          sha256 = "5134b5b0a6e37494e46dbf9e4dad53808e5e787904b7c73972651b51cce3d72b";
         };
 
         beamDeps = [ jose ];
@@ -979,12 +978,12 @@ let
 
       jose = buildMix rec {
         name = "jose";
-        version = "1.11.6";
+        version = "1.11.10";
 
         src = fetchHex {
           pkg = "jose";
           version = "${version}";
-          sha256 = "6275cb75504f9c1e60eeacb771adfeee4905a9e182103aa59b53fed651ff9738";
+          sha256 = "0d6cd36ff8ba174db29148fc112b5842186b68a90ce9fc2b3ec3afe76593e614";
         };
 
         beamDeps = [ ];
@@ -1044,12 +1043,12 @@ let
 
       majic = buildMix rec {
         name = "majic";
-        version = "1.0.0";
+        version = "1.1.1";
 
         src = fetchHex {
           pkg = "majic";
           version = "${version}";
-          sha256 = "7905858f76650d49695f14ea55cd9aaaee0c6654fa391671d4cf305c275a0a9e";
+          sha256 = "7fbb0372f0447b3f777056177d6ab3f009742e68474f850521ff56b84bd85b96";
         };
 
         beamDeps = [
@@ -1088,12 +1087,12 @@ let
 
       makeup_erlang = buildMix rec {
         name = "makeup_erlang";
-        version = "0.1.3";
+        version = "1.0.2";
 
         src = fetchHex {
           pkg = "makeup_erlang";
           version = "${version}";
-          sha256 = "b78dc853d2e670ff6390b605d807263bf606da3c82be37f9d7f68635bd886fc9";
+          sha256 = "af33ff7ef368d5893e4a267933e7744e46ce3cf1f61e2dccf53a111ed3aa3727";
         };
 
         beamDeps = [ makeup ];
@@ -1140,12 +1139,12 @@ let
 
       mimerl = buildRebar3 rec {
         name = "mimerl";
-        version = "1.3.0";
+        version = "1.4.0";
 
         src = fetchHex {
           pkg = "mimerl";
           version = "${version}";
-          sha256 = "a1e15a50d1887217de95f0b9b0793e32853f7c258a5cd227650889b38839fe9d";
+          sha256 = "13af15f9f68c65884ecca3a3891d50a7b57d82152792f3e19d88650aa126b144";
         };
 
         beamDeps = [ ];
@@ -1153,12 +1152,12 @@ let
 
       mint = buildMix rec {
         name = "mint";
-        version = "1.6.1";
+        version = "1.7.1";
 
         src = fetchHex {
           pkg = "mint";
           version = "${version}";
-          sha256 = "4fc518dcc191d02f433393a72a7ba3f6f94b101d094cb6bf532ea54c89423780";
+          sha256 = "fceba0a4d0f24301ddee3024ae116df1c3f4bb7a563a731f45fdfeb9d39a231b";
         };
 
         beamDeps = [
@@ -1182,12 +1181,12 @@ let
 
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
@@ -1208,25 +1207,25 @@ let
 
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
 
       mua = buildMix rec {
         name = "mua";
-        version = "0.2.3";
+        version = "0.2.4";
 
         src = fetchHex {
           pkg = "mua";
           version = "${version}";
-          sha256 = "7fe861a87fcc06a980d3941bbcb2634e5f0f30fd6ad15ef6c0423ff9dc7e46de";
+          sha256 = "e7e4dacd5ad65f13e3542772e74a159c00bd2d5579e729e9bb72d2c73a266fb7";
         };
 
         beamDeps = [ castore ];
@@ -1258,6 +1257,19 @@ let
         beamDeps = [ ];
       };
 
+      nimble_ownership = buildMix rec {
+        name = "nimble_ownership";
+        version = "1.0.1";
+
+        src = fetchHex {
+          pkg = "nimble_ownership";
+          version = "${version}";
+          sha256 = "3825e461025464f519f3f3e4a1f9b68c47dc151369611629ad08b636b73bb22d";
+        };
+
+        beamDeps = [ ];
+      };
+
       nimble_parsec = buildMix rec {
         name = "nimble_parsec";
         version = "0.6.0";
@@ -1273,12 +1285,12 @@ let
 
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
@@ -1286,12 +1298,12 @@ let
 
       oban = buildMix rec {
         name = "oban";
-        version = "2.18.3";
+        version = "2.19.4";
 
         src = fetchHex {
           pkg = "oban";
           version = "${version}";
-          sha256 = "36ca6ca84ef6518f9c2c759ea88efd438a3c81d667ba23b02b062a0aa785475e";
+          sha256 = "5fcc6219e6464525b808d97add17896e724131f498444a292071bf8991c99f97";
         };
 
         beamDeps = [
@@ -1336,15 +1348,16 @@ let
 
       open_api_spex = buildMix rec {
         name = "open_api_spex";
-        version = "3.18.2";
+        version = "3.22.0";
 
         src = fetchHex {
           pkg = "open_api_spex";
           version = "${version}";
-          sha256 = "aa3e6dcfc0ad6a02596b2172662da21c9dd848dac145ea9e603f54e3d81b8d2b";
+          sha256 = "dd751ddbdd709bb4a5313e9a24530da6e66594773c7242a0c2592cbd9f589063";
         };
 
         beamDeps = [
+          decimal
           jason
           plug
           poison
@@ -1379,18 +1392,19 @@ let
 
       phoenix_ecto = buildMix rec {
         name = "phoenix_ecto";
-        version = "4.4.3";
+        version = "4.6.5";
 
         src = fetchHex {
           pkg = "phoenix_ecto";
           version = "${version}";
-          sha256 = "d36c401206f3011fefd63d04e8ef626ec8791975d9d107f9a0817d426f61ac07";
+          sha256 = "26ec3208eef407f31b748cadd044045c6fd485fbff168e35963d2f9dfff28d4b";
         };
 
         beamDeps = [
           ecto
           phoenix_html
           plug
+          postgrex
         ];
       };
 
@@ -1409,12 +1423,12 @@ let
 
       phoenix_live_dashboard = buildMix rec {
         name = "phoenix_live_dashboard";
-        version = "0.8.3";
+        version = "0.8.7";
 
         src = fetchHex {
           pkg = "phoenix_live_dashboard";
           version = "${version}";
-          sha256 = "f9470a0a8bae4f56430a23d42f977b5a6205fdba6559d76f932b876bfaec652d";
+          sha256 = "3a8625cab39ec261d48a13b7468dc619c0ede099601b084e343968309bd4d7d7";
         };
 
         beamDeps = [
@@ -1526,12 +1540,12 @@ let
 
       plug = buildMix rec {
         name = "plug";
-        version = "1.16.1";
+        version = "1.18.1";
 
         src = fetchHex {
           pkg = "plug";
           version = "${version}";
-          sha256 = "a13ff6b9006b03d7e33874945b2755253841b238c34071ed85b0e86057f8cddc";
+          sha256 = "57a57db70df2b422b564437d2d33cf8d33cd16339c1edb190cd11b1a3a546cc2";
         };
 
         beamDeps = [
@@ -1543,12 +1557,12 @@ let
 
       plug_cowboy = buildMix rec {
         name = "plug_cowboy";
-        version = "2.7.1";
+        version = "2.7.4";
 
         src = fetchHex {
           pkg = "plug_cowboy";
           version = "${version}";
-          sha256 = "02dbd5f9ab571b864ae39418db7811618506256f6d13b4a45037e5fe78dc5de3";
+          sha256 = "9b85632bd7012615bae0a5d70084deb1b25d2bcbb32cab82d1e9a1e023168aa3";
         };
 
         beamDeps = [
@@ -1560,12 +1574,12 @@ let
 
       plug_crypto = buildMix rec {
         name = "plug_crypto";
-        version = "2.1.0";
+        version = "2.1.1";
 
         src = fetchHex {
           pkg = "plug_crypto";
           version = "${version}";
-          sha256 = "131216a4b030b8f8ce0f26038bc4421ae60e4bb95c5cf5395e1421437824c4fa";
+          sha256 = "6470bce6ffe41c8bd497612ffde1a7e4af67f36a15eea5f921af71cf3e11247c";
         };
 
         beamDeps = [ ];
@@ -1612,12 +1626,12 @@ let
 
       postgrex = buildMix rec {
         name = "postgrex";
-        version = "0.17.5";
+        version = "0.21.1";
 
         src = fetchHex {
           pkg = "postgrex";
           version = "${version}";
-          sha256 = "50b8b11afbb2c4095a3ba675b4f055c416d0f3d7de6633a595fc131a828a67eb";
+          sha256 = "27d8d21c103c3cc68851b533ff99eef353e6a0ff98dc444ea751de43eb48bdac";
         };
 
         beamDeps = [
@@ -1728,12 +1742,12 @@ let
 
       ranch = buildRebar3 rec {
         name = "ranch";
-        version = "1.8.0";
+        version = "2.2.0";
 
         src = fetchHex {
           pkg = "ranch";
           version = "${version}";
-          sha256 = "49fbcfd3682fab1f5d109351b61257676da1a2fdbe295904176d5e521a2ddfe5";
+          sha256 = "fa0b99a1780c80218a4197a59ea8d3bdae32fbff7e88527d7d8a4787eff4f8e7";
         };
 
         beamDeps = [ ];
@@ -1741,12 +1755,12 @@ let
 
       recon = buildMix rec {
         name = "recon";
-        version = "2.5.4";
+        version = "2.5.6";
 
         src = fetchHex {
           pkg = "recon";
           version = "${version}";
-          sha256 = "e9ab01ac7fc8572e41eb59385efeb3fb0ff5bf02103816535bacaedf327d0263";
+          sha256 = "96c6799792d735cc0f0fd0f86267e9d351e63339cbe03df9d162010cefc26bb0";
         };
 
         beamDeps = [ ];
@@ -1770,12 +1784,12 @@ let
 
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
@@ -1796,12 +1810,12 @@ let
 
       statistex = buildMix rec {
         name = "statistex";
-        version = "1.0.0";
+        version = "1.1.0";
 
         src = fetchHex {
           pkg = "statistex";
           version = "${version}";
-          sha256 = "ff9d8bee7035028ab4742ff52fc80a2aa35cece833cf5319009b52f1b5a86c27";
+          sha256 = "f5950ea26ad43246ba2cce54324ac394a4e7408fdcf98b8e230f503a0cba9cf5";
         };
 
         beamDeps = [ ];
@@ -1809,12 +1823,12 @@ let
 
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
@@ -1822,12 +1836,12 @@ let
 
       swoosh = buildMix rec {
         name = "swoosh";
-        version = "1.16.9";
+        version = "1.16.12";
 
         src = fetchHex {
           pkg = "swoosh";
           version = "${version}";
-          sha256 = "878b1a7a6c10ebbf725a3349363f48f79c5e3d792eb621643b0d276a38acc0a6";
+          sha256 = "0e262df1ae510d59eeaaa3db42189a2aa1b3746f73771eb2616fc3f7ee63cc20";
         };
 
         beamDeps = [
@@ -1863,12 +1877,12 @@ let
 
       table_rex = buildMix rec {
         name = "table_rex";
-        version = "4.0.0";
+        version = "4.1.0";
 
         src = fetchHex {
           pkg = "table_rex";
           version = "${version}";
-          sha256 = "c35c4d5612ca49ebb0344ea10387da4d2afe278387d4019e4d8111e815df8f55";
+          sha256 = "95932701df195d43bc2d1c6531178fc8338aa8f38c80f098504d529c43bc2601";
         };
 
         beamDeps = [ ];
@@ -1902,12 +1916,12 @@ let
 
       telemetry_metrics_prometheus_core = buildMix rec {
         name = "telemetry_metrics_prometheus_core";
-        version = "1.2.0";
+        version = "1.2.1";
 
         src = fetchHex {
           pkg = "telemetry_metrics_prometheus_core";
           version = "${version}";
-          sha256 = "9cba950e1c4733468efbe3f821841f34ac05d28e7af7798622f88ecdbbe63ea3";
+          sha256 = "5e2c599da4983c4f88a33e9571f1458bf98b0cf6ba930f1dc3a6e8cf45d5afb6";
         };
 
         beamDeps = [
@@ -1918,12 +1932,12 @@ let
 
       telemetry_poller = buildRebar3 rec {
         name = "telemetry_poller";
-        version = "1.0.0";
+        version = "1.3.0";
 
         src = fetchHex {
           pkg = "telemetry_poller";
           version = "${version}";
-          sha256 = "b3a24eafd66c3f42da30fc3ca7dda1e9d546c12250a2d60d7b81d264fbec4f6e";
+          sha256 = "51f18bed7128544a50f75897db9974436ea9bfba560420b646af27a9a9b35211";
         };
 
         beamDeps = [ telemetry ];
@@ -1931,12 +1945,12 @@ let
 
       tesla = buildMix rec {
         name = "tesla";
-        version = "1.11.0";
+        version = "1.15.3";
 
         src = fetchHex {
           pkg = "tesla";
           version = "${version}";
-          sha256 = "b83ab5d4c2d202e1ea2b7e17a49f788d49a699513d7c4f08f2aef2c281be69db";
+          sha256 = "98bb3d4558abc67b92fb7be4cd31bb57ca8d80792de26870d362974b58caeda7";
         };
 
         beamDeps = [
@@ -1947,6 +1961,7 @@ let
           jason
           mime
           mint
+          mox
           poison
           telemetry
         ];
@@ -1954,12 +1969,12 @@ let
 
       thousand_island = buildMix rec {
         name = "thousand_island";
-        version = "1.3.5";
+        version = "1.3.14";
 
         src = fetchHex {
           pkg = "thousand_island";
           version = "${version}";
-          sha256 = "2be6954916fdfe4756af3239fb6b6d75d0b8063b5df03ba76fd8a4c87849e180";
+          sha256 = "d0d24a929d31cdd1d7903a4fe7f2409afeedff092d277be604966cd6aa4307ef";
         };
 
         beamDeps = [ telemetry ];
@@ -2023,12 +2038,12 @@ let
 
       ueberauth = buildMix rec {
         name = "ueberauth";
-        version = "0.10.7";
+        version = "0.10.8";
 
         src = fetchHex {
           pkg = "ueberauth";
           version = "${version}";
-          sha256 = "0bccf73e2ffd6337971340832947ba232877aa8122dba4c95be9f729c8987377";
+          sha256 = "f2d3172e52821375bccb8460e5fa5cb91cfd60b19b636b6e57e9759b6f8c10c1";
         };
 
         beamDeps = [ plug ];
@@ -2036,12 +2051,12 @@ let
 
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
@@ -2108,12 +2123,12 @@ let
 
       websock_adapter = buildMix rec {
         name = "websock_adapter";
-        version = "0.5.6";
+        version = "0.5.8";
 
         src = fetchHex {
           pkg = "websock_adapter";
           version = "${version}";
-          sha256 = "e04378d26b0af627817ae84c92083b7e97aca3121196679b73c73b99d0d133ea";
+          sha256 = "315b9a1865552212b5f35140ad194e67ce31af45bcee443d4ecb96b5fd3f3782";
         };
 
         beamDeps = [
diff --git a/pkgs/by-name/pl/pleroma/package.nix b/pkgs/by-name/pl/pleroma/package.nix
index 0a05709893d2..33d206419ef1 100644
--- a/pkgs/by-name/pl/pleroma/package.nix
+++ b/pkgs/by-name/pl/pleroma/package.nix
@@ -20,14 +20,14 @@ let
 in
 beamPackages.mixRelease rec {
   pname = "pleroma";
-  version = "2.9.1";
+  version = "2.10.0";
 
   src = fetchFromGitLab {
     domain = "git.pleroma.social";
     owner = "pleroma";
     repo = "pleroma";
     rev = "v${version}";
-    sha256 = "sha256-mZcr+LlRQFDZVU5yAm0XkFdFHCDp4DZNLoVUlWxknMI=";
+    sha256 = "sha256-kW4AcOYHtm8lVXRroDCUM7jY7o39JHx/J/mfy2XfBgs=";
   };
 
   patches = [ ./Revert-Config-Restrict-permissions-of-OTP-config.patch ];
@@ -77,8 +77,8 @@ beamPackages.mixRelease rec {
           domain = "git.pleroma.social";
           owner = "pleroma/elixir-libraries";
           repo = "elixir-captcha";
-          rev = "90f6ce7672f70f56708792a98d98bd05176c9176";
-          sha256 = "sha256-s7EuAhmCsQA/4p2NJHJSWB/DZ5hA+7EelPsUOvKr2Po=";
+          rev = "e7b7cc34cc16b383461b966484c297e4ec9aeef6";
+          sha256 = "sha256-gcsZ8BzmKfSeX2QsWDxQd34nKxIM0eJKBAaxxYyFSlg=";
         };
         beamDeps = [ ];
       };
@@ -94,6 +94,18 @@ beamPackages.mixRelease rec {
         };
         beamDeps = with final; [ prometheus ];
       };
+      oban_plugins_lazarus = beamPackages.buildMix {
+        name = "oban_plugins_lazarus";
+        version = "0.1.0";
+        src = fetchFromGitLab {
+          domain = "git.pleroma.social";
+          owner = "pleroma/elixir-libraries";
+          repo = "oban_plugins_lazarus";
+          rev = "e49fc355baaf0e435208bf5f534d31e26e897711";
+          hash = "sha256-zSzPniRN7jQLAEGGOuwserDSLy2lSZ74NFMD/IOBsC8=";
+        };
+        beamDeps = with final; [ oban ];
+      };
       remote_ip = beamPackages.buildMix {
         name = "remote_ip";
         version = "0.1.5";
