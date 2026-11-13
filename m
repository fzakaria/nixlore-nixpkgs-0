From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] manyfold: 0.153.0 -> 0.154.1
Date: Fri, 13 Nov 2026 13:08:41 +0000
Message-ID: <587670.patch.c6aefa0e233a@nixpkgs.nixlore.dev>
In-Reply-To: <587670@nixpkgs.nixlore.dev>
References: <587670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587670/commits/c6aefa0e233ac566bc9373651141b53e83bff523
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manyfold/Gemfile             |  12 +-
 pkgs/by-name/ma/manyfold/Gemfile.lock        | 141 ++++++++++---------
 pkgs/by-name/ma/manyfold/gemset.nix          |  93 ++++++------
 pkgs/by-name/ma/manyfold/missing-hashes.json | 117 +++++++--------
 pkgs/by-name/ma/manyfold/package.nix         |   7 +-
 pkgs/by-name/ma/manyfold/update.sh           |  22 ++-
 6 files changed, 206 insertions(+), 186 deletions(-)

diff --git a/pkgs/by-name/ma/manyfold/Gemfile b/pkgs/by-name/ma/manyfold/Gemfile
index fa9deaed23c7..ac5bf3ac2da4 100644
--- a/pkgs/by-name/ma/manyfold/Gemfile
+++ b/pkgs/by-name/ma/manyfold/Gemfile
@@ -31,7 +31,7 @@ gem "bootsnap", "~> 1.26", require: false
 # All are installed by default, but you can exclude ones you don't want with bundler.
 # e.g. `bundle install --without="postgres mysql"` or `bundle config set without "postgres mysql"`
 group :sqlite3 do
-  gem "sqlite3", "~> 2.9"
+  gem "sqlite3", "~> 2.10"
   gem "sqlite3_ar_regexp", "~> 3.0"
 end
 group :mysql do
@@ -39,7 +39,7 @@ group :mysql do
 end
 group :postgres do
   gem "pg", "~> 1.7"
-  gem "pghero", "~> 4.0"
+  gem "pghero", "~> 4.1"
   gem "pg_query", "~> 6.2"
 end
 
@@ -76,7 +76,7 @@ group :development, :test do
   # Documentation
   gem "yard-activerecord", "~> 0.0.17"
   gem "yard-activesupport-concern", "~> 0.0.1"
-  gem "yard-lint", "~> 1.12"
+  gem "yard-lint", "~> 1.13"
   gem "rubocop-yard", "~> 1.3"
 end
 
@@ -158,7 +158,7 @@ gem "shrine", "~> 3.10"
 gem "tus-server", "~> 2.3"
 gem "shrine-tus", "~> 3.0"
 
-gem "aws-sdk-s3", "< 1.234"
+gem "aws-sdk-s3", "< 1.238"
 
 gem "better_content_security_policy", "~> 0.1"
 
@@ -173,7 +173,7 @@ gem "nanoid", "~> 2.0"
 
 gem "kramdown", "~> 2.5"
 
-gem "omniauth", "~> 2.1"
+gem "omniauth", "~> 2.3"
 gem "omniauth_openid_connect", "~> 0.8"
 
 gem "sidekiq-cron", "~> 2.4"
@@ -189,7 +189,7 @@ gem "to_regexp", "~> 0.2"
 
 gem "activejob-unique", "~> 0.5"
 
-gem "job-iteration", "~> 1.15"
+gem "job-iteration", "~> 1.17"
 gem "rswag", "~> 2.17"
 gem "warning", "~> 1.6"
 
diff --git a/pkgs/by-name/ma/manyfold/Gemfile.lock b/pkgs/by-name/ma/manyfold/Gemfile.lock
index 74a2a19f23f4..4b2de4c6639e 100644
--- a/pkgs/by-name/ma/manyfold/Gemfile.lock
+++ b/pkgs/by-name/ma/manyfold/Gemfile.lock
@@ -135,10 +135,10 @@ GEM
       activerecord (>= 6.0)
     ast (2.4.3)
     attr_required (1.0.2)
-    aws-eventstream (1.4.0)
-    aws-partitions (1.1294.0)
-    aws-sdk-core (3.257.0)
-      aws-eventstream (~> 1, >= 1.3.0)
+    aws-eventstream (1.4.1)
+    aws-partitions (1.1300.0)
+    aws-sdk-core (3.263.0)
+      aws-eventstream (~> 1, >= 1.4.1)
       aws-partitions (~> 1, >= 1.992.0)
       aws-sigv4 (~> 1.9)
       base64
@@ -146,11 +146,11 @@ GEM
       jmespath (~> 1, >= 1.6.1)
       logger
       rexml (~> 3.4, >= 3.4.2)
-    aws-sdk-kms (1.132.0)
-      aws-sdk-core (~> 3, >= 3.256.0)
+    aws-sdk-kms (1.138.0)
+      aws-sdk-core (~> 3, >= 3.263.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-s3 (1.233.2)
-      aws-sdk-core (~> 3, >= 3.256.0)
+    aws-sdk-s3 (1.237.0)
+      aws-sdk-core (~> 3, >= 3.263.0)
       aws-sdk-kms (~> 1)
       aws-sigv4 (~> 1.5)
     aws-sigv4 (1.12.1)
@@ -170,13 +170,13 @@ GEM
     bigdecimal (3.3.1)
     bindata (2.5.1)
     bindex (0.8.1)
-    bootsnap (1.26.0)
+    bootsnap (1.26.1)
       msgpack (~> 1.5)
     brakeman (8.1.0)
       racc
     browser (6.2.0)
     builder (3.3.0)
-    bullet (8.3.0)
+    bullet (8.3.1)
       activesupport (>= 3.0.0)
       uniform_notifier (~> 1.11)
     byebug (13.0.0)
@@ -204,11 +204,11 @@ GEM
     crack (1.0.1)
       bigdecimal
       rexml
-    crass (1.0.7)
+    crass (1.0.8)
     cronex (0.15.0)
       tzinfo
       unicode (>= 0.4.4.5)
-    csv (3.3.6)
+    csv (3.3.7)
     data_migrate (11.3.1)
       activerecord (>= 6.1)
       railties (>= 6.1)
@@ -370,7 +370,8 @@ GEM
       guard-compat (~> 1.1)
       rspec (>= 2.99.0, < 4.0)
     hashdiff (1.2.1)
-    hashie (5.0.0)
+    hashie (5.2.0)
+      logger
     highline (3.1.2)
       reline
     htmlentities (4.4.2)
@@ -409,7 +410,7 @@ GEM
       actionview (>= 7.0.0)
       activesupport (>= 7.0.0)
     jmespath (1.6.2)
-    job-iteration (1.15.1)
+    job-iteration (1.17.0)
       activejob (>= 7.1)
     json (3.1.0)
     json-canonicalization (1.0.0)
@@ -508,12 +509,12 @@ GEM
       rubyzip (~> 2.3)
     mittsu-mesh_analysis (0.1.0)
       mittsu (~> 0.4)
-    msgpack (1.8.4)
+    msgpack (1.8.6)
     multi_json (1.21.2)
     multipart-post (2.4.1)
     mutex_m (0.3.0)
     mysql2 (0.5.6)
-    nanoid (2.0.0)
+    nanoid (2.0.1)
     naturally (2.3.0)
     nenv (0.3.0)
     net-http (0.9.1)
@@ -550,11 +551,11 @@ GEM
     notiffany (0.1.3)
       nenv (~> 0.1)
       shellany (~> 0.0)
-    omniauth (2.1.4)
-      hashie (>= 3.4.6)
+    omniauth (2.3.1)
+      hashie (>= 3.5.2)
       logger
-      rack (>= 2.2.3)
-      rack-protection
+      rack (>= 2.2.8)
+      rack-protection (>= 2.2.0)
     omniauth_openid_connect (0.8.0)
       omniauth (>= 1.9, < 3)
       openid_connect (~> 2.2)
@@ -573,12 +574,12 @@ GEM
       webfinger (~> 2.0)
     orm_adapter (0.5.0)
     ostruct (0.6.3)
-    pagy (43.8.0)
+    pagy (43.8.1)
       json
       uri
       yaml
     parallel (2.3.0)
-    parser (3.3.12.0)
+    parser (3.3.13.0)
       ast (~> 2.4.1)
       racc
     pg (1.7.0)
@@ -591,7 +592,7 @@ GEM
     pg (1.7.0-x86_64-linux-musl)
     pg_query (6.2.5)
       google-protobuf (>= 4.34.0)
-    pghero (4.0.1)
+    pghero (4.1.0)
       activerecord (>= 7.2)
     phlex (2.4.1)
       refract (~> 1.0)
@@ -824,10 +825,10 @@ GEM
     rubyzip (2.4.1)
     scoped_search (5.0.0)
       activerecord (>= 6.0)
-    scout_apm (6.3.1)
+    scout_apm (6.3.2)
       parser
     securerandom (0.4.1)
-    selenium-webdriver (4.51.0)
+    selenium-webdriver (4.52.0)
       base64 (~> 0.2)
       logger (~> 1.4)
       rubyzip (>= 1.2.2, < 4.0)
@@ -864,15 +865,15 @@ GEM
     spdx (4.1.5)
       treetop (~> 1.6)
     spring (4.7.0)
-    sqlite3 (2.10.0)
+    sqlite3 (2.10.2)
       mini_portile2 (~> 2.8.0)
-    sqlite3 (2.10.0-aarch64-linux-gnu)
-    sqlite3 (2.10.0-aarch64-linux-musl)
-    sqlite3 (2.10.0-arm64-darwin)
-    sqlite3 (2.10.0-x64-mingw-ucrt)
-    sqlite3 (2.10.0-x86_64-darwin)
-    sqlite3 (2.10.0-x86_64-linux-gnu)
-    sqlite3 (2.10.0-x86_64-linux-musl)
+    sqlite3 (2.10.2-aarch64-linux-gnu)
+    sqlite3 (2.10.2-aarch64-linux-musl)
+    sqlite3 (2.10.2-arm64-darwin)
+    sqlite3 (2.10.2-x64-mingw-ucrt)
+    sqlite3 (2.10.2-x86_64-darwin)
+    sqlite3 (2.10.2-x86_64-linux-gnu)
+    sqlite3 (2.10.2-x86_64-linux-musl)
     sqlite3_ar_regexp (3.0.0)
       activerecord (>= 6.0)
       sqlite3 (>= 1.4)
@@ -939,7 +940,7 @@ GEM
     validate_url (1.0.15)
       activemodel (>= 3.0.0)
       public_suffix
-    vcr (6.4.0)
+    vcr (6.4.1)
     vite_rails (3.11.1)
       railties (>= 5.1, < 9)
       vite_ruby (~> 3.0, >= 3.2.2)
@@ -981,7 +982,7 @@ GEM
       yard (>= 0.8.3)
     yard-activesupport-concern (0.0.1)
       yard (>= 0.8)
-    yard-lint (1.12.0)
+    yard-lint (1.13.1)
       yard (~> 0.9)
       zeitwerk (~> 2.6)
     zaru (1.1)
@@ -1007,7 +1008,7 @@ DEPENDENCIES
   altcha-rails (~> 0.1.0)
   arel_extensions (~> 2.5)
   assimp-ffi!
-  aws-sdk-s3 (< 1.234)
+  aws-sdk-s3 (< 1.238)
   better_content_security_policy (~> 0.1)
   bootsnap (~> 1.26)
   brakeman (~> 8.1)
@@ -1046,7 +1047,7 @@ DEPENDENCIES
   i18n_data (~> 1.1)
   image_processing
   jbuilder (~> 2.15)
-  job-iteration (~> 1.15)
+  job-iteration (~> 1.17)
   kramdown (~> 2.5)
   kramdown-parser-gfm (~> 1.1)
   letter_opener (~> 1.10)
@@ -1063,12 +1064,12 @@ DEPENDENCIES
   nanoid (~> 2.0)
   naturally (~> 2.3)
   noticed (~> 3.1)
-  omniauth (~> 2.1)
+  omniauth (~> 2.3)
   omniauth_openid_connect (~> 0.8)
   pagy (~> 43.8)
   pg (~> 1.7)
   pg_query (~> 6.2)
-  pghero (~> 4.0)
+  pghero (~> 4.1)
   phlex-rails (~> 2.4)
   public_suffix (~> 7.0)
   puma (~> 8.0)
@@ -1108,7 +1109,7 @@ DEPENDENCIES
   simplecov-cobertura
   spdx (~> 4.1)
   spring
-  sqlite3 (~> 2.9)
+  sqlite3 (~> 2.10)
   sqlite3_ar_regexp (~> 3.0)
   standard (~> 1.57)
   stimulus-rails (~> 1.3.4)
@@ -1130,7 +1131,7 @@ DEPENDENCIES
   with_model (~> 2.5)
   yard-activerecord (~> 0.0.17)
   yard-activesupport-concern (~> 0.0.1)
-  yard-lint (~> 1.12)
+  yard-lint (~> 1.13)
   zaru (~> 1.1)
 
 CHECKSUMS
@@ -1158,11 +1159,11 @@ CHECKSUMS
   assimp-ffi (0.1.8)
   ast (2.4.3) sha256=954615157c1d6a382bc27d690d973195e79db7f55e9765ac7c481c60bdb4d383
   attr_required (1.0.2) sha256=f0ebfc56b35e874f4d0ae799066dbc1f81efefe2364ca3803dc9ea6a4de6cb99
-  aws-eventstream (1.4.0) sha256=116bf85c436200d1060811e6f5d2d40c88f65448f2125bc77ffce5121e6e183b
-  aws-partitions (1.1294.0) sha256=e6045b27a414fd3ea5cbbf8b051f69b56b7d474fcade52d3f4969c3b45782ce6
-  aws-sdk-core (3.257.0) sha256=a92ad19c7ff668cec6688ee3200ee562da80647a3bbeed9fda02e8b0ca6492c6
-  aws-sdk-kms (1.132.0) sha256=094b0097bb3be9d5c1ac87e971ca7f5aebb746801dfb5f0f576480bf98dca69c
-  aws-sdk-s3 (1.233.2) sha256=b138737a0de8b02f163ae47a9fc184ac98fc9b90926237c7d7af716a14ea1221
+  aws-eventstream (1.4.1) sha256=ceb6a99c61df4bb00344e54aed0351574beca24f87a0d1487d1d2ed80929ce96
+  aws-partitions (1.1300.0) sha256=e3cc87a4ffe875d7326e6b9f5fe696ff9a59632227f3252061dcba1782664924
+  aws-sdk-core (3.263.0) sha256=9b6d396ed8b3e5ba19b0640fbdbfa1875b0c485353e1bb836f1e72b403c8892d
+  aws-sdk-kms (1.138.0) sha256=b3b4da50b962faa1333d6072f2eb04d8ad71569b32ee0d639657df3f8be8b37d
+  aws-sdk-s3 (1.237.0) sha256=1e8a96a5411124d66f85f397bd00a1d6df53da1946725b6d5980d921a8e11191
   aws-sigv4 (1.12.1) sha256=6973ff95cb0fd0dc58ba26e90e9510a2219525d07620c8babeb70ef831826c00
   base64 (0.3.0) sha256=27337aeabad6ffae05c265c450490628ef3ebd4b67be58257393227588f5a97b
   bcp47_spec (0.2.1) sha256=3fd62edf96c126bd9624e4319ac74082a966081859d1ee0ef3c3041640a37810
@@ -1172,11 +1173,11 @@ CHECKSUMS
   bigdecimal (3.3.1) sha256=eaa01e228be54c4f9f53bf3cc34fe3d5e845c31963e7fcc5bedb05a4e7d52218
   bindata (2.5.1) sha256=53186a1ec2da943d4cb413583d680644eb810aacbf8902497aac8f191fad9e58
   bindex (0.8.1) sha256=7b1ecc9dc539ed8bccfc8cb4d2732046227b09d6f37582ff12e50a5047ceb17e
-  bootsnap (1.26.0) sha256=ca96237015e6cd74a02963d5821cf00ac5ea134653b323e8cd6d702a7718bf1b
+  bootsnap (1.26.1) sha256=5b5bd90f8f13ea338627c1d56ffbe2ea25e743ac48c2afec1a9bea3a06a264e2
   brakeman (8.1.0) sha256=cfa9e5214e4925842f4bc849a64f8a7e6c5d0425fe98eac8d7b7bc60fdc17e07
   browser (6.2.0) sha256=281d5295788825c9396427c292c2d2be0a5c91875c93c390fde6e5d61a5ace2d
   builder (3.3.0) sha256=497918d2f9dca528fdca4b88d84e4ef4387256d984b8154e9d5d3fe5a9c8835f
-  bullet (8.3.0) sha256=61a27261323e0f8557d87df3f03d9b175ccb8431f422876268de9b0c79d4fd14
+  bullet (8.3.1) sha256=e38418cc49c9cf3fae2a2a0f04ec152fec4b57f12752b6e678f54bf847baab53
   byebug (13.0.0) sha256=d2263efe751941ca520fa29744b71972d39cbc41839496706f5d9b22e92ae05d
   caber (0.4.0)
   capybara (3.40.0) sha256=42dba720578ea1ca65fd7a41d163dd368502c191804558f6e0f71b391054aeef
@@ -1191,9 +1192,9 @@ CHECKSUMS
   connection_pool (3.0.2) sha256=33fff5ba71a12d2aa26cb72b1db8bba2a1a01823559fb01d29eb74c286e62e0a
   content_disposition (1.0.0) sha256=aa153da9c1543a45413a3f5f281d8dd50384bb0fba864fe1bd42ba80d88da516
   crack (1.0.1) sha256=ff4a10390cd31d66440b7524eb1841874db86201d5b70032028553130b6d4c7e
-  crass (1.0.7) sha256=94868719948664c89ddcaf0a37c65048413dfcb1c869470a5f7a7ceb5390b295
+  crass (1.0.8) sha256=7a0145c7a2c59f8e7923b3a69ce819c444823a00a5127d805298fea13be24efe
   cronex (0.15.0) sha256=21c794e085fad2951c4f2e279f440340a35ba2297e0b738f22f263f69fbe2186
-  csv (3.3.6) sha256=aba61e7e507a66f03d45cb1f3c4b6359861c3504038b422962875dce099e4456
+  csv (3.3.7) sha256=15a3f16f6628da8664d455eb634e7f22031bcf53044923caf56975109e71b9f8
   data_migrate (11.3.1) sha256=18b9b2189d15e482d5335f3fc2248b8b447204bd8257ded872dd077737168ffb
   database_cleaner-active_record (2.2.2) sha256=88296b9f3088c31f7c0d4fcec10f68e4b71c96698043916de59b04debec10388
   database_cleaner-core (2.0.1) sha256=8646574c32162e59ed7b5258a97a208d3c44551b854e510994f24683865d846c
@@ -1258,7 +1259,7 @@ CHECKSUMS
   guard-compat (1.2.1) sha256=3ad21ab0070107f92edfd82610b5cdc2fb8e368851e72362ada9703443d646fe
   guard-rspec (4.7.3) sha256=a47ba03cbd1e3c71e6ae8645cea97e203098a248aede507461a43e906e2f75ca
   hashdiff (1.2.1) sha256=9c079dbc513dfc8833ab59c0c2d8f230fa28499cc5efb4b8dd276cf931457cd1
-  hashie (5.0.0) sha256=9d6c4e51f2a36d4616cbc8a322d619a162d8f42815a792596039fc95595603da
+  hashie (5.2.0) sha256=357a22635195c2e3911fbbc3de9a7d528843d1f42ab0aae02171048f16332d72
   highline (3.1.2) sha256=67cbd34d19f6ef11a7ee1d82ffab5d36dfd5b3be861f450fc1716c7125f4bb4a
   htmlentities (4.4.2) sha256=bbafbdf69f2eca9262be4efef7e43e6a1de54c95eb600f26984f71d2fe96c5c3
   http (6.0.4) sha256=3768f902489ea8309424f1881c668af8d3ca73675648a755dfe2cb0030d42d26
@@ -1272,7 +1273,7 @@ CHECKSUMS
   irb (1.18.0) sha256=de9454a0703a54704b9811a5ef31a60c86949fbf4013fcf244fabc7c775248e3
   jbuilder (2.15.1) sha256=2430bec28fb0cebacb5875b1009cf9d8bc3c303ccb810c4c8b062a4b51457637
   jmespath (1.6.2) sha256=238d774a58723d6c090494c8879b5e9918c19485f7e840f2c1c7532cf84ebcb1
-  job-iteration (1.15.1) sha256=4232e9a54f7521a7aa084b0c1e35ddc5da4f6db1de432ae4fb5649904a90b1a5
+  job-iteration (1.17.0) sha256=e34c84dbe836cda6aecbd79a8ac72930f57df03afab10ee2feaec1c6e8ef796b
   json (3.1.0) sha256=3ce7ccf8fde58960177a3a756c31f292a4c1e1dedee884547096a5b0604e3bd8
   json-canonicalization (1.0.0) sha256=d4848a8cca7534455c6721f2d9fc9e5e9adca49486864a898810024f67d59446
   json-jwt (1.17.0) sha256=6ff99026b4c54281a9431179f76ceb81faa14772d710ef6169785199caadc4cc
@@ -1311,12 +1312,12 @@ CHECKSUMS
   mittsu (0.5.0) sha256=03855f4aa4dc35c6bd33e3df28ecad7b51c254ab5e9d4b4d862fb66543eb8c5f
   mittsu-3mf (0.1.0) sha256=cdcfdef4172447ebae039f7b6bd95fd5cee20ad14bc6c9e7a4799a0b7ead6c48
   mittsu-mesh_analysis (0.1.0) sha256=13550c35e56bcd10cbe8284fe1b3cf3a43f7bb7133f47995e0c8a8b5d2a9cd50
-  msgpack (1.8.4) sha256=4411c22d350dd1c20250f7eada3cca2695438c2f769cf0782f0cd065d90a3e7b
+  msgpack (1.8.6) sha256=a148c24e7d9026a88baf78918f6b1c297569bb6cc0f87953f444f3069950d4e5
   multi_json (1.21.2) sha256=245531eaf54bdba57aba515ff08b4503505c5e09911daa89c5a561e2f85bea8e
   multipart-post (2.4.1) sha256=9872d03a8e552020ca096adadbf5e3cb1cd1cdd6acd3c161136b8a5737cdb4a8
   mutex_m (0.3.0) sha256=cfcb04ac16b69c4813777022fdceda24e9f798e48092a2b817eb4c0a782b0751
   mysql2 (0.5.6) sha256=70f447d45d6b3cc16b00f7dd30366f708a81b4093a35d026ff7135d778d8da33
-  nanoid (2.0.0) sha256=78a5c93c1595981fb37712a166d7ea1ef15a679553e5d3c72337f231febd8bfc
+  nanoid (2.0.1) sha256=7cef1d987da891b4ca3289c24799140fa519ce31f1663fad2fc7a91e814cb376
   naturally (2.3.0) sha256=459923cf76c2e6613048301742363200c3c7e4904c324097d54a67401e179e01
   nenv (0.3.0) sha256=d9de6d8fb7072228463bf61843159419c969edb34b3cef51832b516ae7972765
   net-http (0.9.1) sha256=25ba0b67c63e89df626ed8fac771d0ad24ad151a858af2cc8e6a716ca4336996
@@ -1335,14 +1336,14 @@ CHECKSUMS
   nokogiri (1.19.4-x86_64-linux-musl) sha256=17dfb7c1fa194ae02fbf7c51a7afc8d278045ab3fdacfd86f91d02d7b274470b
   noticed (3.1.0) sha256=59ab222dc4b589a7da1d5583bb8f2022e905372e9ded211ddf889811c9693f2e
   notiffany (0.1.3) sha256=d37669605b7f8dcb04e004e6373e2a780b98c776f8eb503ac9578557d7808738
-  omniauth (2.1.4) sha256=42a05b0496f0d22e1dd85d42aaf602f064e36bb47a6826a27ab55e5ba608763c
+  omniauth (2.3.1) sha256=bb47bfcd5614b00cd89de4b45b0687123d09143dfeb5dbaf1bb57ff190bc2d2e
   omniauth_openid_connect (0.8.0) sha256=1f2f3890386e2a742221cee0d2e903b78d874e6fab9ea3bfa31c1462f4793d25
   openid_connect (2.3.0) sha256=0dbb9cefeb11e0a65e706349266355bbbb060382ae138fc9e199ab1aa622744c
   orm_adapter (0.5.0) sha256=aa5d0be5d540cbb46d3a93e88061f4ece6a25f6e97d6a47122beb84fe595e9b9
   ostruct (0.6.3) sha256=95a2ed4a4bd1d190784e666b47b2d3f078e4a9efda2fccf18f84ddc6538ed912
-  pagy (43.8.0) sha256=a95068f494b79aebf4fc0665a5957dc6e039bffd4fbc4a00df814f59ff41c016
+  pagy (43.8.1) sha256=8f136a4bded93b04c87bc385e8be24c8b5adbaab1c0fac1c4c0c63eddae9c2ff
   parallel (2.3.0) sha256=f75a3e904101ce6a1ccb6b8dc800cbafd42166d83330192438dcf29395167a6f
-  parser (3.3.12.0) sha256=21a6d7f755d5a24dfbdc6e6b772e4e879a52e7631a88bc5a3a134606052c9828
+  parser (3.3.13.0) sha256=e02f9b63c2fe05b0c68f692ba4df89b3cb113b663964f75d988fbebfd6c3deca
   pg (1.7.0) sha256=f7b536501284e883d4c9ef86dbde0313063e4aaafc23575b0017b0d572a26afb
   pg (1.7.0-aarch64-linux) sha256=101dd3a261000eb64b03ff41a5890674b735b626dbdce88652969b59fb0b1157
   pg (1.7.0-aarch64-linux-musl) sha256=5ca4d4619a1a39fb22de47350130956ece69cf0512858ee68dca926e46f65e4a
@@ -1352,7 +1353,7 @@ CHECKSUMS
   pg (1.7.0-x86_64-linux) sha256=d0a24f448b3c874c8b2658d4efbbbefce7315c228ede84f6f6f42089d1d704b6
   pg (1.7.0-x86_64-linux-musl) sha256=0c9bc93b6e0aca2a5b07daef00b7ec4f9882bfe21ef3872b4371f8ecffe1f1e1
   pg_query (6.2.5) sha256=2117d4228c3c1359afca62fddba6ce5d8c56bf5e0eff148e2f2bf5292bcd676d
-  pghero (4.0.1) sha256=5fa794616065f030a9efc64b30ce34ee99f9cd7077e4d312322b7df3a9b7fa17
+  pghero (4.1.0) sha256=e8000515afa825171c27648a1deae267864e054348efe2720d9186c2d2dac3de
   phlex (2.4.1) sha256=e596717fbfe38b5271840266758779ebe75092e02629f0c170287e6290a70b12
   phlex-rails (2.4.0) sha256=2bcddbd488681acb25753bab1887d3ac150e644244ff8ba307f2171a4d0195f5
   polyglot (0.3.5) sha256=59d66ef5e3c166431c39cb8b7c1d02af419051352f27912f6a43981b3def16af
@@ -1429,9 +1430,9 @@ CHECKSUMS
   ruby-progressbar (1.13.0) sha256=80fc9c47a9b640d6834e0dc7b3c94c9df37f08cb072b7761e4a71e22cff29b33
   rubyzip (2.4.1) sha256=8577c88edc1fde8935eb91064c5cb1aef9ad5494b940cf19c775ee833e075615
   scoped_search (5.0.0) sha256=eb797af7bb9e51d1e6256b5d2b88214fb4ec9277b298939831697352dc12aeb2
-  scout_apm (6.3.1) sha256=61f79ba5af6ebce7efbfd19e0312b9ec9186517ebe355efa914f461c6b508a80
+  scout_apm (6.3.2) sha256=9896811266128e07e63657a814179b9a5663111bc784528961a07485965a3656
   securerandom (0.4.1) sha256=cc5193d414a4341b6e225f0cb4446aceca8e50d5e1888743fac16987638ea0b1
-  selenium-webdriver (4.51.0) sha256=09edf1b7fc360e0570bac609676f804ed527fe0b2f285e03233561e29b0ec105
+  selenium-webdriver (4.52.0) sha256=5d45ba100ea8b57f5a8c25979a636d48b4c60c39973478930d78e884bdeecd2d
   shellany (0.0.1) sha256=0e127a9132698766d7e752e82cdac8250b6adbd09e6c0a7fbbb6f61964fedee7
   shrine (3.10.2) sha256=c41f392ee55609575e0fd4634fdb6a144aa37b29db6c6cd90e9bf92ae117e6aa
   shrine-tus (3.0.0) sha256=932344c54569eb260d9533edeb0cbb72cdfd5955d0ec861ea08dda024c6f486d
@@ -1445,14 +1446,14 @@ CHECKSUMS
   smart_properties (1.17.0) sha256=f9323f8122e932341756ddec8e0ac9ec6e238408a7661508be99439ca6d6384b
   spdx (4.1.5) sha256=e9e4cf58e8ccea488b5ad029dd7c0a4cdcdaf194ad14635a6b85e8bce513a83b
   spring (4.7.0) sha256=f81bf6d41f05518ed5d0128ce5c75fb6dd9c6153f158129c8b85c4461ca0b72c
-  sqlite3 (2.10.0) sha256=3fc6c4ac2249b1c54099e7b80e57afdd678e648c1f54de8ad3b4c775195c661a
-  sqlite3 (2.10.0-aarch64-linux-gnu) sha256=dafeea94182af2eb53a10797be359fa6ec4270532bd45255d1c2beb69f2eb743
-  sqlite3 (2.10.0-aarch64-linux-musl) sha256=ec4ffedded0bd8579629e14d0647cfee9092c0af0009c05d6404d90857b1cb8b
-  sqlite3 (2.10.0-arm64-darwin) sha256=f619f33adfd01a1827e8764a3da92b289c1a99d93707d021a242dccba6909c4e
-  sqlite3 (2.10.0-x64-mingw-ucrt) sha256=ec284ace2bca873737d0e8818f8eb31e5b84936b694f95933514872929b945d0
-  sqlite3 (2.10.0-x86_64-darwin) sha256=67306588548e62095855a511285daf33389d7f4311c1c33a1addd23e2b90cec5
-  sqlite3 (2.10.0-x86_64-linux-gnu) sha256=295f48b240ba663efa2e3b6f38cbc0f19f5c8a2823a71fda3bf15531be5dd0e8
-  sqlite3 (2.10.0-x86_64-linux-musl) sha256=876dd86a15c7828075ff7612e3d0ab0eb2eba0d8485b13fd4000e8a335f86bc5
+  sqlite3 (2.10.2) sha256=f1ea68cd3287f8a49f39a088ac9e4bd0ef4e7f394c3d4a60dd4c7e44b0566964
+  sqlite3 (2.10.2-aarch64-linux-gnu) sha256=e9aea2c2b3476fc875dd8a89313a9a2862818519c0186bfb5b56d6f57bb08d98
+  sqlite3 (2.10.2-aarch64-linux-musl) sha256=4986fc40cdf21342362b72a941df28e95cfe0e644f3ad2532d948b157c39dbee
+  sqlite3 (2.10.2-arm64-darwin) sha256=5b0d235ea037e6dcd1b8387a19d73be571917db9f93044d35741cf933a21a37d
+  sqlite3 (2.10.2-x64-mingw-ucrt) sha256=7fe1bf1adfca4fffeaec27371e0a20c1162d9d985681ec9560971a44fc41d198
+  sqlite3 (2.10.2-x86_64-darwin) sha256=fd2c67b49d313031af112e172c83ab321681a2b4996bf882eefac50be7bea08f
+  sqlite3 (2.10.2-x86_64-linux-gnu) sha256=ca92731ab464df9cae503fa1a439a549e2724f6953c8c05a7769b59366e38f15
+  sqlite3 (2.10.2-x86_64-linux-musl) sha256=b9f8fc62f3e0eb8966b41de251b492b4c8e9d1b23559beb6e150ad7f8d590941
   sqlite3_ar_regexp (3.0.0) sha256=90ce99f00b9256721104550853a227e31972c6488963f203aa50f053a8c7c005
   standard (1.57.0) sha256=4a65ea92421fbaf77fb54da91e16093cf79b335b8f62c35aaa3dd714c8592858
   standard-custom (1.0.2) sha256=424adc84179a074f1a2a309bb9cf7cd6bfdb2b6541f20c6bf9436c0ba22a652b
@@ -1486,7 +1487,7 @@ CHECKSUMS
   user_agent_parser (2.21.0) sha256=d945d914af9955a499a62038fe97d3ac3416b69e5243b3298c8755b48f3f57c7
   useragent (0.16.11) sha256=700e6413ad4bb954bb63547fa098dddf7b0ebe75b40cc6f93b8d54255b173844
   validate_url (1.0.15) sha256=72fe164c0713d63a9970bd6700bea948babbfbdcec392f2342b6704042f57451
-  vcr (6.4.0) sha256=077ac92cc16efc5904eb90492a18153b5e6ca5398046d8a249a7c96a9ea24ae6
+  vcr (6.4.1) sha256=74870fc87d1bdf1f24e847f57977ac9a5e55cde681f56f1172c7c82dc9f006aa
   vite_rails (3.11.1) sha256=61fa4a7c9248fc28f22a05e0760810bf79f645b776c721d888a815c5d21dd338
   vite_ruby (3.10.2) sha256=db465451eb180abbdc81f596ba63671d2b2552e2bb7bf3c1f7b79f9d58ca9a86
   warden (1.2.9) sha256=46684f885d35a69dbb883deabf85a222c8e427a957804719e143005df7a1efd0
@@ -1504,7 +1505,7 @@ CHECKSUMS
   yard (0.9.45) sha256=52e211493f7cb8a3ebf7e104a25a1e73937a3103092545d34cb88fafebb3dc51
   yard-activerecord (0.0.17) sha256=ba485dbf789795c2e9c296ffe6e5902ddb28fb50a6eef70e970746199134e055
   yard-activesupport-concern (0.0.1) sha256=be790cb0efc23e2e87677063598ac8b743586154657bbd9655a7f03ce78390ef
-  yard-lint (1.12.0) sha256=e9899cfb09e9cdc33bf300933981f87abea9bebd9a83d679209a5d4ce3b0a937
+  yard-lint (1.13.1) sha256=d695e4681507ff715fca1a929ec85b83211c3e8ba65adee92cb8078fa04a2051
   zaru (1.1) sha256=5c2f8b83d9598da062ed146bd464d00d5f1f53bc80d4abf8c5aeacd6f1a4406a
   zeitwerk (2.8.3) sha256=2c85125a8467ce069e20123d1e709a08955c9d29c118c25b46b7b7fafdbb92e5
   zxcvbn (0.1.10) sha256=46e49a7cadcaab543b0073715341607ed99ffcacfc96d6f883bf1bfefaf0aaa5
diff --git a/pkgs/by-name/ma/manyfold/gemset.nix b/pkgs/by-name/ma/manyfold/gemset.nix
index ee4f81ea6346..a9eb27e8210c 100644
--- a/pkgs/by-name/ma/manyfold/gemset.nix
+++ b/pkgs/by-name/ma/manyfold/gemset.nix
@@ -383,20 +383,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fqqdqg15rgwgz3mn4pj91agd20csk9gbrhi103d20328dfghsqi";
+      sha256 = "15nf544xhbhxgm4d38479yifqjspa41ysjp58h1v0jyzc6fakdnf";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "1.4.1";
   };
   aws-partitions = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ricg12kp74nyk9m5pna9x3pssxmd4ghb2xzrfjkxz8llhkmn176";
+      sha256 = "0929cs11gfnwc4h2bwr749imk6pzjvk5z7vbdqrdfxg8zyj8gk73";
       type = "gem";
     };
-    version = "1.1294.0";
+    version = "1.1300.0";
   };
   aws-sdk-core = {
     dependencies = [
@@ -413,10 +413,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1iljck5b1s02vagyvgivg9j81nk2wl721qwfd33cws7ngyfd2am9";
+      sha256 = "0bc9r01v8whydy1vpqakad40qnw7l6zvs3v4n0cvmrdkv1p3jvcv";
       type = "gem";
     };
-    version = "3.257.0";
+    version = "3.263.0";
   };
   aws-sdk-kms = {
     dependencies = [
@@ -427,10 +427,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1756vjcbz034aw7mzyqxh13bgsssgz573sc7mk0xbs9vpfbh0jq9";
+      sha256 = "0zdkx25kzpspjrihvvijkdb73bfq0kmz4wk07lrs3yk2p58dmd5k";
       type = "gem";
     };
-    version = "1.132.0";
+    version = "1.138.0";
   };
   aws-sdk-s3 = {
     dependencies = [
@@ -442,10 +442,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "088jx8a6lwdgsz3kfqljj2dzr65chk0ryyp478b2zc781mx76f5i";
+      sha256 = "148iw6l23nc0b5nmnwj637d57pynl40bv5zkhmpxc90i86jrd2hy";
       type = "gem";
     };
-    version = "1.233.2";
+    version = "1.237.0";
   };
   aws-sigv4 = {
     dependencies = [ "aws-eventstream" ];
@@ -573,10 +573,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06xz31vjlw3drpl27csk8q9ymi8ay0f85mb356h79kg62mq275na";
+      sha256 = "1qk4l833mslv3bnazhj8mi1yf9gawbxnzmf14y337shkiw7xjnsv";
       type = "gem";
     };
-    version = "1.26.0";
+    version = "1.26.1";
   };
   brakeman = {
     dependencies = [ "racc" ];
@@ -627,10 +627,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "057xsiwhr6yyd1i8f8pl662cnp0pkcyz1wvxv1bqa3ry69hp58k1";
+      sha256 = "0lxbp93zhjzmg3kbcli7y5blpv1g2pn083ra5ap3zky99761i173";
       type = "gem";
     };
-    version = "8.3.0";
+    version = "8.3.1";
   };
   byebug = {
     dependencies = [ "reline" ];
@@ -853,10 +853,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15djj19ynz3sbw54fsf8n7y3sha8a333f2mgvjfwhr46jhcqg1ll";
+      sha256 = "1zjfw8xs3zlqaa07s4m500x84i6437l9r9mk4dwqx7y5lb3la0bs";
       type = "gem";
     };
-    version = "1.0.7";
+    version = "1.0.8";
   };
   cronex = {
     dependencies = [
@@ -877,10 +877,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mj4kq4wwpc7c8ll52q30hsir1jrcd5kq7yb8lyz0rksa1z1x9mb";
+      sha256 = "1y5rf6g10xb9yp526j84ag7in0r2gx767ssmsij8dni8crpz38qm";
       type = "gem";
     };
-    version = "3.3.6";
+    version = "3.3.7";
   };
   data_migrate = {
     dependencies = [
@@ -1586,14 +1586,15 @@
     version = "1.2.1";
   };
   hashie = {
+    dependencies = [ "logger" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nh3arcrbz1rc1cr59qm53sdhqm137b258y8rcb4cvd3y98lwv4x";
+      sha256 = "0wid6cb8y13i47hamc1ayk8l722jgnddxhxv3y8y7hlma5ij4yim";
       type = "gem";
     };
-    version = "5.0.0";
+    version = "5.2.0";
   };
   highline = {
     dependencies = [ "reline" ];
@@ -1797,10 +1798,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19dij1590janzgj2lhyyn5nlznn5vlsiw32b12maf8bm9yjyjcj2";
+      sha256 = "0svrxzlcdhdfzvi0xcgs7bq7vx9h573qm6nprfpadk9nx3dq8k73";
       type = "gem";
     };
-    version = "1.15.1";
+    version = "1.17.0";
   };
   json = {
     groups = [
@@ -2268,6 +2269,7 @@
       "default"
       "development"
       "production"
+      "sqlite3"
       "test"
     ];
     platforms = [ ];
@@ -2341,10 +2343,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0yry1bcnbl0c5xwg173n5y647596r8ydmsppa01c5l8d6lnw44a4";
+      sha256 = "1rfla2chdws4yi9pky60djxnjx993imqz4bqmy5sh9lhgm7c4j51";
       type = "gem";
     };
-    version = "1.8.4";
+    version = "1.8.6";
   };
   multi_json = {
     groups = [ "default" ];
@@ -2391,10 +2393,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1z4bppz33wip4g3x7rakjmkmmw8yxbbnd88jfyriz64m2lyck9bq";
+      sha256 = "0xmk9j0ixaf75ynkyrpi6771k98g2jclghl96b5b94d8gnc1vvvw";
       type = "gem";
     };
-    version = "2.0.0";
+    version = "2.0.1";
   };
   naturally = {
     groups = [ "default" ];
@@ -2547,10 +2549,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0g3n12k5npmmgai2cs3snimy6r7h0bvalhjxv0fjxlphjq25p822";
+      sha256 = "0bidpj8g2zxm3fpxpdgy7la0jg8jhw35pd74kpc0rc0lav6vyixv";
       type = "gem";
     };
-    version = "2.1.4";
+    version = "2.3.1";
   };
   omniauth_openid_connect = {
     dependencies = [
@@ -2620,10 +2622,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05n087zmjkw1vw04mg2gznzkkq66gnasar86zksfp6mpjks6hl59";
+      sha256 = "1zy2x7dfsqqc9hfaq3qwmfxavdf84jzfi1f3gg408fyrvr5nl4wg";
       type = "gem";
     };
-    version = "43.8.0";
+    version = "43.8.1";
   };
   parallel = {
     groups = [
@@ -2652,10 +2654,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a4q5h2hcihk79dbr20scgkm56l79qp7fsvfvkxlv8nmapvxg9i1";
+      sha256 = "1jnyqgbbzglgk1fzfr1rcqxi3jxki7gs8av9iz3b01gyq9irnbz0";
       type = "gem";
     };
-    version = "3.3.12.0";
+    version = "3.3.13.0";
   };
   pg = {
     groups = [ "postgres" ];
@@ -2684,10 +2686,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05zsnylz6z9b689d7r3pf36zk6gf6k730jy6xylk1w35c1hr99sz";
+      sha256 = "1pn3vb9c51li1mrf5vs88c2lx1k7wbm1v2k44wf1f9d8mwaha078";
       type = "gem";
     };
-    version = "4.0.1";
+    version = "4.1.0";
   };
   phlex = {
     dependencies = [
@@ -3890,10 +3892,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "104aa1miqijgj7x5wddygr8qd4gcp49077nipzpygg3fmyjrpxv1";
+      sha256 = "0minbab8ax50c64m51673c8n6mlskcbi9a2p6vk0g3hjcq9835lq";
       type = "gem";
     };
-    version = "6.3.1";
+    version = "6.3.2";
   };
   securerandom = {
     groups = [
@@ -3926,10 +3928,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01f11sdy4q9m4c1mwa1g1gz2gmafh1pnf2f6p9q0a3inzjvz3v89";
+      sha256 = "0bfdxsyq9s3q1n9phd4p746cdd28dmirm5r5iid7zdd81q8bliax";
       type = "gem";
     };
-    version = "4.51.0";
+    version = "4.52.0";
   };
   shellany = {
     groups = [
@@ -4109,14 +4111,15 @@
     version = "4.7.0";
   };
   sqlite3 = {
+    dependencies = [ "mini_portile2" ];
     groups = [ "sqlite3" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06k6bhcpbixlsf5dwm0ziij8wryxmxbhxf77k50cbca94anc9iiz";
+      sha256 = "0r39asq48zjcvmh4lgac75zlxvyh9fgar25076gs9y476b6nispi";
       type = "gem";
     };
-    version = "2.10.0";
+    version = "2.10.2";
   };
   sqlite3_ar_regexp = {
     dependencies = [
@@ -4568,10 +4571,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rjalag6mjd796idhil076jnqpiv2lc2ljchxc25kz3fq4ncjyh7";
+      sha256 = "1ah6y34jvj67f88nzxc1wv6maplsmivpkxa7x0j1zpqvgp40z1vl";
       type = "gem";
     };
-    version = "6.4.0";
+    version = "6.4.1";
   };
   vite_rails = {
     dependencies = [
@@ -4714,7 +4717,7 @@
       "development"
       "production"
     ];
-    platforms = [ { engine = "mswin"; } ];
+    platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
       sha256 = "15jdx4cd2g4spi50g2gad1cxiwr89a5m6kr0b1p6x00kvk2kvx01";
@@ -4818,10 +4821,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dx9n3ilqpcs41wxd0wspnzakgksz20kk4q0ycxw7kg917xrr2g9";
+      sha256 = "0l909ah8y1xq5klxwnm6icz1q8c3bg49x4hsr9gp3zq72mlf95fn";
       type = "gem";
     };
-    version = "1.12.0";
+    version = "1.13.1";
   };
   zaru = {
     groups = [ "default" ];
diff --git a/pkgs/by-name/ma/manyfold/missing-hashes.json b/pkgs/by-name/ma/manyfold/missing-hashes.json
index fd6647240f1f..278a82d9a043 100644
--- a/pkgs/by-name/ma/manyfold/missing-hashes.json
+++ b/pkgs/by-name/ma/manyfold/missing-hashes.json
@@ -12,46 +12,47 @@
   "@parcel/watcher-linux-x64-musl@npm:2.6.0": "bfd0068ab8dbcbcc7ee574350572031c9f892c21609f0ae44e9d1226ffa825f3ab366051987ee926f08e9bdffa83ea0bc9f4daa81b513a8b7041e074f26819ef",
   "@parcel/watcher-win32-arm64@npm:2.6.0": "09be5a06a53f4a806ef885b3c0dd16748a17fe27a160a7e409fb45bd7492bedf83dc2b39f75d778f953e5462a77af13ac22fd7dc5007e99ff5a1ffb6d1a446ea",
   "@parcel/watcher-win32-x64@npm:2.6.0": "cd7947b2bdb2fbf6d2f00a843a3cd1cf4529440a432ccb54498472870cc346b141ccdbf10ad47891ca6d679d3b0ed14e2fe630c9620cc9faac5466be290da131",
-  "@rolldown/binding-android-arm-eabi@npm:1.2.14": "0b7b1f22cdb7dde3665712caead415fedb0f0ed80d94c92628001ff08274a835c85da89867e68edd30f7878c68625927c9fcd5a5522c9da951e15e1611158292",
-  "@rolldown/binding-android-arm64@npm:1.2.14": "25717f4c44a7534c4608f980c4b5e0457e5112e8fd2b6e782d1733d8efe9fb1a50679a8666bdeb8185d1be1eeb298b2842302a7ca389c11c288199214a6bb8b5",
-  "@rolldown/binding-darwin-arm64@npm:1.2.14": "9f652e953d2c719a4ad8363be04a98dd37ce73dc7164cd38f280e5c998a137a6b6da486fae6657b359a155e45617dd4f96bd6dc9f70ac86ee8e4c9d3889a6cbb",
-  "@rolldown/binding-darwin-x64@npm:1.2.14": "ecf3c32694b334437573fa291764661e29dee7e489929079033a62e2ff44ade6c55bbfe3c47532b9626b2dab2a2503f18dbcfe0016d56ed0ec3db055a6e80c2e",
-  "@rolldown/binding-freebsd-x64@npm:1.2.14": "f513d60f3a9c230d7b72cd1e8c204176432feb2f2651827d4fde89cb68f77dabbf648e8c15b5d65843e7e27e582f46346c72a72bce7150b282279b531a5b5e94",
-  "@rolldown/binding-linux-arm-gnueabihf@npm:1.2.14": "0aaec8990909de10037b9f4ced05973240e1fe1ee057f57aca386cdb4ca4d235a0d1642a612cff2c32d77f6d8ae7fc166de6eb3548edc07ece07fb94d1c99308",
-  "@rolldown/binding-linux-arm64-gnu@npm:1.2.14": "4e28a9975c624257e05e7a5ead3b75f655374b230050d989e9184612cefa1b2baf3f1e4339378207f87cdb22a01c2e7079b602c2cb33dd8f29f78dc96afa5ecb",
-  "@rolldown/binding-linux-arm64-musl@npm:1.2.14": "910bbd293ad4fd5a463718288d5a34ab55d23c97294a4cbf62bb5e00c861d6245ebe392588b058a7e8239c9d3d25ab85de43e70f1e1dc4377e090b7f6aaf945b",
-  "@rolldown/binding-linux-ppc64-gnu@npm:1.2.14": "f9025b301e37ea73450e6edfa281cf1a940861f274ab7ea007853f9f9534ddab999259c02678a27cd2c074ffee82ed54db89829d6aac95b48fc7a584c587c642",
-  "@rolldown/binding-linux-s390x-gnu@npm:1.2.14": "30c32e51f7d6381667fbd5d81d7670c9977c51f8411f28df14de23d3ea34a3ca7379fe2f014a98f41831e066c55c6085ebedce6555785e269bf1d4b89c2849bb",
-  "@rolldown/binding-linux-x64-gnu@npm:1.2.14": "48a289238de27d990fa613ed0a8689a8b1a7d2450692f173e611889478c7d7bda385e9fcca11dc1acaa681d7e6dc5ea602d927f11c275f71bbc985145fdcc3a6",
-  "@rolldown/binding-linux-x64-musl@npm:1.2.14": "b0727ef4e9f607784307654356ff545bba9d0419ce85f3d1de1e5dd366ecbf49324dfbfb872fe805eb7cec1829cacb0b94a6ef7b1c107fa6f05e4a739bdac44b",
-  "@rolldown/binding-openharmony-arm64@npm:1.2.14": "baffb4f4bfef2893f354efafec93de50864ba684f154e61720b8c2d5e70a0d5573a25a33006f742bab5e7ea2c6d6368542e6a9905e3fe313309965a779fbdb03",
-  "@rolldown/binding-win32-arm64-msvc@npm:1.2.14": "b198574e5038a5f704f615a7f43b2b95f552311787bfb1c80afe2b199f8d8ecd4334b43c423f8ff7754d947384013f03505e254a03c4a8de96a0a50a1ad9029d",
-  "@rolldown/binding-win32-x64-msvc@npm:1.2.14": "32b1606d4462de960f57e8b9862aa6c56a623e0883e1d328518ead5b9947eb2cd1a1f5e74d1668af305b32f2fada36d6f6c272663549b259adc76f96fdece43d",
-  "@rollup/rollup-android-arm-eabi@npm:4.64.7": "292a45fef1383a6d001f300dcbdeaf1fa8b56bf93953885fd364a9a764041fd20fef70425c716127f0bb3b0a0f718a3b3cc27c2f79d94e9a880da71930276382",
-  "@rollup/rollup-android-arm64@npm:4.64.7": "1a6f8f6aab5f8cd48a4f2bade52cdf33773aa6fdf28eda8722382f53e7df3054f2961dba8979548b79e6cfff5458dce89ec00c75b4da0fd36f32dd23f4ad96ef",
-  "@rollup/rollup-darwin-arm64@npm:4.64.7": "96b920f6ecfc27226db3233ad1827e6a859488a0f6310521162d52db5e1dcee617f67ab72f1b802e36067dc8e525a08044b7e59405d4dc03dc72caae5c5b5091",
-  "@rollup/rollup-darwin-x64@npm:4.64.7": "d9e3c531c086c0f6473a98f7ddab59a1cc9466f593d715f00d3fb533040f757afeb4ef8aec30c6c19163a44e3cda3ff0c32c75e177cc80d8c00e69f4fb353ef5",
-  "@rollup/rollup-freebsd-arm64@npm:4.64.7": "142bed62e2d70cdb4bccad180d361447125b6f70e0d9888ce113345c0e217f3025b698af1854731a2f21c2eb398d16a9e7210da46e8c82246255395f83cc2c35",
-  "@rollup/rollup-freebsd-x64@npm:4.64.7": "0556026a8570618661824cff092752b8421d455c6c2738b485bde55505961355fbc41e4d291069245d68327a6fb1e98860b0dcbefd1c04c6b9a9d432b01b89b9",
-  "@rollup/rollup-linux-arm-gnueabihf@npm:4.64.7": "71d0b8d186d935c8b98fa734bca51e4234b4ee7e051a978ffa7ad2f38049d937c26972bdd137da4ce6ca31d3092009aacd1906a44e22c2abb0040a97d8de8479",
-  "@rollup/rollup-linux-arm-musleabihf@npm:4.64.7": "7fc2252a3bb136a5e79c4cd1f3a8b6787798fa8cb3b9724ce8bab077e3c597f0d95aa9450c325e6696d50fef1660293b8f7044e88961f8d57fd6067284e7b869",
-  "@rollup/rollup-linux-arm64-gnu@npm:4.64.7": "1b413fde5983815b2004b6e96b99b519af710b7918d9633e5a59b52afbe705f6aab067f71cc5c4faeadc7bdf929cbdbc3a47a61a4ac0ab43595b7cbca85b6363",
-  "@rollup/rollup-linux-arm64-musl@npm:4.64.7": "17a11fde13109fb6c33859d621c356c45d9753a45b47fbfccb683df895801c524b2d5a91b839892cb5b8ff95a0703334b5bcc3b33c57aad76202fb6efa7d6571",
-  "@rollup/rollup-linux-loong64-gnu@npm:4.64.7": "d8847c57ddf520c04c244fa79b9f979607c0f35cf1718bbc5ab62757dbcb7671a9aa8836ed5fcbc8cd1d6a802c7602ba028addf335ce1898cd20d7a37edd45c3",
-  "@rollup/rollup-linux-loong64-musl@npm:4.64.7": "f50f73ceefd3c18b39b98678f50853e2df146213c1b5cfe8ca90f50e40e25405bb2ca6f250a2dbc3c13fe75cc3368e692710873be11bb3ba0580db07899ee78c",
-  "@rollup/rollup-linux-ppc64-gnu@npm:4.64.7": "7b6771be235a9208af0a8c3ed6870f77aec4169518198abb0bfcdb78a4a4ef6a20f177e406ba50af3012d8cced190744f1ae01ae7e75f6ca794433729edbc60f",
-  "@rollup/rollup-linux-ppc64-musl@npm:4.64.7": "4e632564420ce87edf0760ed93f715a6043d56532d20db64ac599bc6a0fd8e6f0701f6d2cfff5e316e2cc99107978d73d7a8f1891a6c54bf84503f39c0b71a71",
-  "@rollup/rollup-linux-riscv64-gnu@npm:4.64.7": "35576b3269327a85fec3afae9f6365fd99895675b5ce5af9522ff11f26718310384e0c83ea298357c4873be18264137095b31130dd36a308df785ce77f2dcae0",
-  "@rollup/rollup-linux-riscv64-musl@npm:4.64.7": "d496c0ea876c00017d06407f817fa68a377c6f6b561398a807289e971e399c853aebd9e715dd7c53e6965df0791cca934e4d222d01fa5fda75923c7b880ce613",
-  "@rollup/rollup-linux-s390x-gnu@npm:4.64.7": "dd1ef4a5b93bd0d74e042cbf9a15f3546d9bba66618a722e80f39b0f78521e12c1f559650b9d61d8e98ff738ebf7473e3b071f8aa0f67cf8732a0e8839370c4e",
-  "@rollup/rollup-linux-x64-gnu@npm:4.64.7": "61f680d44043e591edbdc568be1c9437dfe441a566deeda91513339d7f4b014b0f18de169eb1d108b7f21628fb293493a1a1a1d17c10982e9e852887b6a0ee95",
-  "@rollup/rollup-linux-x64-musl@npm:4.64.7": "5ce1d8448939a027dbd9881021fb0ebfc9edf2791bf3a05ac1556555b136864e445fb3ddc20c82d580344d543af5c6ec25e1499444ae49f1c9aeec801ec55cc5",
-  "@rollup/rollup-openbsd-x64@npm:4.64.7": "e8bd31b96ac948765e14a581fcfa8bdbd8a026b7dc77a1be4872a172f0aaf8c88c20d55ead77b89e074a23caf46272fab266771edef7294f8835145c9209cce9",
-  "@rollup/rollup-openharmony-arm64@npm:4.64.7": "ab3a8addf31e7e4c87afa6c773926971e66208a759f332aec0745b0ce000583449a5496dcd52b0381bd28e804b5eedc2c08a120001bd790c127c6c2cf0ff6b3b",
-  "@rollup/rollup-win32-arm64-msvc@npm:4.64.7": "2b98fc16dc54b3a43599dba8d6d37febe5992a7bb58fa2936a2613e57d18696208ea1e73056eec0f1ed82125bf460b067a8f7920f8404c6da8a7f2d8ba9bbd4d",
-  "@rollup/rollup-win32-ia32-msvc@npm:4.64.7": "ee62076f4402bd21b1bbbab24fd3697cf69d3db781893a5df78fcccb965266c8176e90bc597c49f5723cb8c11c4ae43828156787f9c9a619ad19bb11bd06f487",
-  "@rollup/rollup-win32-x64-gnu@npm:4.64.7": "d1fd83189dcfc8a2329957cd2ca0664ba07c99c71739e43a35aa673264a9f1bc18c24b4b6166a23e997be84c352a2a394c7e96e4a34157668189d65ead46bdc6",
-  "@rollup/rollup-win32-x64-msvc@npm:4.64.7": "f2d5b376a7a0a82a8883ed04face3b1e107495b8dd537092c1423a8ca873466e1f027fc444a082be089af8f0a1ff8bf355faabf593afbe1624be0c4ebe51c7b1",
+  "@rolldown/binding-android-arm-eabi@npm:1.2.16": "e7ca6e9a15813cb868f6324d051388d6c4f4bbbaeb4d86d1d66f3f2438dc93a40e5b3f40407ded8143345227031919a4fbf3c0123fe90c2ecd37b243359237ab",
+  "@rolldown/binding-android-arm64@npm:1.2.16": "80a67cf4a730b9b480853f7a4d1240e740e18ea00a534223c2667fd92683d30a24da5a1bc7f048529dd4aa84edee3d32e82a5ff548720b8f0d654ce0a1edbb13",
+  "@rolldown/binding-darwin-arm64@npm:1.2.16": "18611273099d9ff13b182e5e572b2733c698eb45040e137225e915ff515ecde9790cae7bc28ab6a493bd96ab198240864689b7231a20127ab4a8e60a126b22a6",
+  "@rolldown/binding-darwin-x64@npm:1.2.16": "ff765ddcb342596071dd97759ef1acb107ad4045aa0321bef1176a2a596d59496820c540cb1b8c80391c238ed471669f02cf40b038fdd5c405804ba621d0a654",
+  "@rolldown/binding-freebsd-x64@npm:1.2.16": "aad3e4a36aa10c2c5831734991674dae4a8bfb4600b1f641a328c27fddef7adba686ce0b6f2ac2c4a639e0b66f70eba2ae82da53eb0d32afda366235a7a20b9b",
+  "@rolldown/binding-linux-arm-gnueabihf@npm:1.2.16": "35b44e0e92ddd146cce8276f5bad0d05d1d2b8befcb1f7fe1927d822a6a83b9d098f76a4c5c86be1272bd3e625266fa0dddf31eb5ff6bb347b94de0e0fa53a7e",
+  "@rolldown/binding-linux-arm64-gnu@npm:1.2.16": "aa4e0ad08c0778e212dfdcef7effcd71319feed95986eed0c185ecdd3e9b261a51c092e35d9b482cd587de9bf742c63bbc12406743de01ef3171d6074ed7701c",
+  "@rolldown/binding-linux-arm64-musl@npm:1.2.16": "f7bffd684b5f772f72f6eb0ddae5470842b89d06313705369ad839a90bc3ce26af427e538529947b25440353004c9e129a5f19bb7773f88b68518f68eed972d8",
+  "@rolldown/binding-linux-ppc64-gnu@npm:1.2.16": "3262c81771a6bde2db58b224c7e4db97da439d8ca1cb457b684d1dbfe6c29c47845221cb4a905ac15a5948985118c58b0704e93fb582a06e1d89987172dc863c",
+  "@rolldown/binding-linux-s390x-gnu@npm:1.2.16": "4688ddfa0da799c72b5db0cae3af41519a7096f59d525dc158146432434a46673c729fc6e791603769a2eddec765e99fababe6bbda566e105dc124a81c0989d2",
+  "@rolldown/binding-linux-x64-gnu@npm:1.2.16": "126a8197f34b470325ab3df3dffb99ac1c557092da65c5d314a85104643153b282494cb7eaa99b39580e9b2fc302041a9767a478e1bba954dbcfc658c445857e",
+  "@rolldown/binding-linux-x64-musl@npm:1.2.16": "f56b0af2b9bac1606aba496b3cb503236b3b371d460ce9c1f7cfbbc25c01d3ae83646ac7922e78d28631539b45a6b8266437b9dae82df264f37b087eb58d634d",
+  "@rolldown/binding-openharmony-arm64@npm:1.2.16": "a8fd9fd5aff10af810e615791e8f1a8d25312505b68d88121682c0ad88e09ffb12e175e473caefabb85ad504812088993e2e89a5afae526ca874c33adf5cce99",
+  "@rolldown/binding-win32-arm64-msvc@npm:1.2.16": "8d55e0673061e393d7da5d5a43e055e11436a89f7e3aab3f7b80d339c37d5a6ad4e746f143c426c960f15984d923b11b86524c79019f2db1efc818f2c6845fbb",
+  "@rolldown/binding-win32-x64-msvc@npm:1.2.16": "7bf7424b9ef9d0162d5f4c228501bbd471d69a21782b0e41d32366d601c10f0538ca61aab991fe312eed5ce06bc59583be3233451f9f80180b1584fedcecb867",
+  "@rollup/rollup-android-arm-eabi@npm:4.67.4": "ab0115589d453e4f133d327db9561ad1aa2eb67f16e0ed5a9cefc7f9efc286daf12ef89bdc1ca6228b776cd0b00fd11a4eab7079c0e63feb6e4dbf5a3621d5f7",
+  "@rollup/rollup-android-arm64@npm:4.67.4": "c970a5561c6c59ab1e1c798a66c8ddc3d9e14a67dd7b2072f03d807b9f849ddb0105045e0921e93d191680a2d6ed90394c9d82df2c6b615a0defd798286a2dd7",
+  "@rollup/rollup-android-x64@npm:4.67.4": "544d029293d98dd8b56402d9ddd834cf7db47ec9cf3df27fac46e2139a4669a540dc9fe4ec2ecd5534cc870d65e635b8d1af7a21f8c11da163d0bf8bd622818d",
+  "@rollup/rollup-darwin-arm64@npm:4.67.4": "45aafced6744e39b86615ec5fb70d44214106e5359c76919b09a0c2dbe6568c695466291f3609d1817821c415551905d1de32d2c3cea960b2e8741f05ebb9ab1",
+  "@rollup/rollup-darwin-x64@npm:4.67.4": "3cabcfce5d8eb337f815ff155f38e3d8bb8d08e64325398225ddfcc50884337f25ff77d2109097ff38b94c7cecbd836bdad8b47206f3ae5e02c8a59f03d662d9",
+  "@rollup/rollup-freebsd-arm64@npm:4.67.4": "20e0f640a64137b0f57af0610a7360a9b0c7f140dedf1c22a9d3f4c8fea58ca0d40bd547a1d0c280823e6caf98f1d751e0c00cb48abc1ec16ca5727f92b3b971",
+  "@rollup/rollup-freebsd-x64@npm:4.67.4": "44ee6e523cebdcfabc7a10fd1f01158c402fd8181b30735683b609cc0fced22d273079b8c2b0f6ba32616f07efde9509a7904bdfcfe5463a159f7303ce7a8e8a",
+  "@rollup/rollup-linux-arm-gnueabihf@npm:4.67.4": "1edb918f3f3862590faffb65e7fba3b9e3417c3dc19b548dc9b126d2af5c72ce1b45bc6cc54068c5fd1dfd313cd5d6e3379744da15a45b1b33ac3fbb4e85f4be",
+  "@rollup/rollup-linux-arm-musleabihf@npm:4.67.4": "420364ec9a8235fa94cee4388d2ab3376f18de5f3e56e76fe7a21fda66bb3e6177342c1a395b553019000fdfa19aad0d754810d65c6a37c5d0e64e93dc1a0439",
+  "@rollup/rollup-linux-arm64-gnu@npm:4.67.4": "8b5a0417bc4ba0acaec9f994beec9d3e01c6d78a2b4b4b4e4a4d3fd32f703c104ee82a6dfcddbae98ec8e68b6dd77f108751ce121e6b78aa83f885ebe41245fb",
+  "@rollup/rollup-linux-arm64-musl@npm:4.67.4": "20eaac57f061e6475b178f8990ce537c9bed34522ae58c47d286e901bdb1020b2cf274f9e427cec8d8e83ef8b861532d3312fab238736fbf1326836fcea4d733",
+  "@rollup/rollup-linux-loong64-gnu@npm:4.67.4": "c64ba18801ecf12a97c0370e4f96e5096a9c59c80ff1ea684c8fc05e2e63313f70dfe5fbdac6fdd7b16ae420ee707c8315e9933d5b4e9d8d13016a644749ab6f",
+  "@rollup/rollup-linux-loong64-musl@npm:4.67.4": "00a664e31226d5453195a6eee866c038affd0c9061673da01a2e2c01f1f883f8e28dd0c3abc3af10812d046868c1ceb6304820724d5c8a6d698fba7a8c49639f",
+  "@rollup/rollup-linux-ppc64-gnu@npm:4.67.4": "77c832f9ce24315a09047715be67c0acd725bc44e9995708c5420f902628c967c1fd5422fecae39513244d7e697322849668f1b1a46eeefce24d8c646c554eff",
+  "@rollup/rollup-linux-ppc64-musl@npm:4.67.4": "87d1f936c983cf0d5ff21848205eec8ad7c0cc33d05ee1b741cf42884619e192f9f7bd76ee9a27d42c0613f45183347c70670627da5144d42b064b4056aad383",
+  "@rollup/rollup-linux-riscv64-gnu@npm:4.67.4": "adf20ad37df0165e4eefe351fcb5870fd498183317404c2dbaa97c03c11fd23edab65dd8352289f1bf25941a3b869a3128b5baa92fdfdc50f76d933f01754fec",
+  "@rollup/rollup-linux-riscv64-musl@npm:4.67.4": "407765d80e6adc549288bdb4df2c4e6cd7f4bed4a195730a810a666d8ebf04d8141e91217e20eefd2171b0fe78f30c90385b2eea2bfdc1bd9ea404859d8fe86d",
+  "@rollup/rollup-linux-s390x-gnu@npm:4.67.4": "50a1d34514c021ed6c29019006521fb7bb1bcd2694192f255dcaa70566e270f6840ebfa16652941fce0baf426bf64407cc08d92d8ccb8c386c61d82860dba959",
+  "@rollup/rollup-linux-x64-gnu@npm:4.67.4": "c31c121f7764223f6472534ca0efcb63cbfeb43cfad6222f253cfdb8bf994f7388dd7f46eaf786c7068849e21c7cc1ab2382d8b40d842915d6474f4740fa5be6",
+  "@rollup/rollup-linux-x64-musl@npm:4.67.4": "6a2878ca0bce56cd81641a5e2d22da633b988ae8172c411502eab9774e25c88a28c4090ce880d63ec26417a93a06166cea272b9cff24b7935bb73f3f2e637e56",
+  "@rollup/rollup-openbsd-x64@npm:4.67.4": "ab174b2f01a07881f95403d6c965367b885c7cf614b87915abcdcde69c0508e061b4f39bd5e76b2b53c18fde288584e4e7242fb82225a1081b103d6ed72eec10",
+  "@rollup/rollup-openharmony-arm64@npm:4.67.4": "2c12e92f9903bc5f8529887ada448ad870cc27394bde13df0f9acf34e56fc96c4f41044a20c3fd3da402ea4fd1c3ba6292549775ab12c8fd0b3f411ad80c7dd4",
+  "@rollup/rollup-win32-arm64-msvc@npm:4.67.4": "15275df32d9ad6d439eff4ead48170a15a237026a78e895edab4b30798d55a1efe13b732557f09701584dead5958ed1e78d0b420243ae752f74b48370e265a66",
+  "@rollup/rollup-win32-ia32-msvc@npm:4.67.4": "987bc5abf0afea5db93ed533b1c9d0238cd09d88cb21aa01aaf9eacd5b7e395386a7788dd87fa8de74c4d5b8cbe3fb3e8dfc171d08e796bd50775ebee3de2431",
+  "@rollup/rollup-win32-x64-gnu@npm:4.67.4": "7603310f8bad8bb1b7216aa8751b684a8a59705182162e5fc8fa9fa0ebc537797e7edcb00d0ccb8e3bf36a7542d8bb9d4a15a9477b0b7c4ea8db90002f9a4c23",
+  "@rollup/rollup-win32-x64-msvc@npm:4.67.4": "75519303d0c29090f52d62cbcbd37a3b59e77ef25f48603d11855c85286effc22140b6a07837d25b96636bd754bc0732282383e1e9fc578d07a5a4601ac681e8",
   "lightningcss-android-arm64@npm:1.33.0": "7e3de895d23a0471f47a72c23ac39037d90490b509760752081293be20eeea47d1dce682b2d830ea9f2699ed6cb791f74e8b67d3bf4e1451c99324596b7e54af",
   "lightningcss-darwin-arm64@npm:1.33.0": "48a3985b9f0610e92a4c947b7f812c3472a72c6302c59cb78ae76478e734f649c19bec588f5dca8f3ab00546eb6c35d30106d3ee6c6a92084582fb2d1ab05f0a",
   "lightningcss-darwin-x64@npm:1.33.0": "e71207ce1b31fafa53604fe46d05466a14a1008753c1f06f07abe321889ba331963451bded1de91046c6e4fce38e6ce5e0967bfc42cee718ffe9e5b78000187f",
@@ -63,22 +64,22 @@
   "lightningcss-linux-x64-musl@npm:1.33.0": "bf47bd9bb67d5ea98c994ab59f5aeb4de484139879ae789e50f37409406b5cc60317eb83069dbf7f9fa382f4b4e5b328a4c1976c9fd0742fdc7eb7dff77c4ccc",
   "lightningcss-win32-arm64-msvc@npm:1.33.0": "4add08b09b0af1bbc512d0c51de7a60f5b29ee64594cbf10667b9ffe6d4f13d9d6aa232e3036ff678054cf6d1a7f77a7696a177672ad18e27a736588b7973a5d",
   "lightningcss-win32-x64-msvc@npm:1.33.0": "89c27fc1120415a86758bb7c88a7b563cb088d63157f9d522910f272d72dcb9316b9a1db2e0caeead0314d094fb48b5b08f081fe8f7005224b65866b7c4506cd",
-  "sass-embedded-all-unknown@npm:1.105.2": "551f92dafe8115e09b1aa691332133e22af885942538d2b70fc081496f53ff640c123a0d0b68d2c48ed0dd1ec7c90ef2559e6f6bec485e7c76ac806584669493",
-  "sass-embedded-android-arm64@npm:1.105.2": "3578dec59334fe14f045c0d5963991dc15674b20aa910246b742e301c9066f8d82db9f54bac7521edd157c55170daea229dcce29bf5651cf0a47b3f0b53afbde",
-  "sass-embedded-android-arm@npm:1.105.2": "c056592fea8a2d4e10cb6cf737934517c0ab41ea94717b3dc52b1bad175d530255d24b856355d18669f6b7650b235845e704aaec16ad1f451a5e884299db2e59",
-  "sass-embedded-android-riscv64@npm:1.105.2": "1e54191917b2c1902e09612829ad97c2805c4341a3a23d65e15e01e78c19cf221940be8e93a4ce2851b45373566ed8ddd84868c4d32a0e42cd1c8785e525f8f8",
-  "sass-embedded-android-x64@npm:1.105.2": "483a323c1397639e2942704043a2fb3df4fcdbf86e55dbc3b878381ae98460129796c16dd32d604d4ab0f9dca91b19f803bbd4adc45685e866f0ccd792ea41be",
-  "sass-embedded-darwin-arm64@npm:1.105.2": "ccf8ec9c5781cbad82cac0add3cf7433dbdf50d568afd31257b2ef8c5e307420b618493c373a2485843db2e725d16ac6a80cc8188f7e8138de24007d8bd5751f",
-  "sass-embedded-darwin-x64@npm:1.105.2": "48bf214f63ad15178b85fa88fcd9347f18a3ce5cad7d71d857af0ef9d1eefa7349fdb05f1cfbb63d88ec6d8dc44cab8f6f66bbab632664ef79e4d407d4c6d553",
-  "sass-embedded-linux-arm64@npm:1.105.2": "0cf4f60e10633f7d55129dd35958748d35bb463fc986b8cde24b0268893c3a298911d7ab8d32e4cae6b42a3f688e844bdb9609c9ff6729262af8d79b9534ab2c",
-  "sass-embedded-linux-arm@npm:1.105.2": "c73a6c5ae74aa9dff9a06d500901f09e848eb5929a70cb5e8b4d7ecb6f954596b7ba4fcaf9ceab4d7dfd9fa9bc22bae93383abc8588a7496d7336d110c085343",
-  "sass-embedded-linux-musl-arm64@npm:1.105.2": "dc01cdeaeb13f36e6547352e9f485cbed657d452fa27ed73c79bb8789d70b08efd8df37611efdf75a0a670e1658a3901d71f233f29babca8f1c3587045fffea3",
-  "sass-embedded-linux-musl-arm@npm:1.105.2": "6e5bc3e5d73b22d376b3c6e947deb18765bb109d0bbe5f4c850df79ebee65776ee90a4eb3536873037c8108827e350b8f6a3a2ab23b8b50af299256d5d0b568e",
-  "sass-embedded-linux-musl-riscv64@npm:1.105.2": "9919deca2bc1a0fadacc638abaaa5cbdfbb7f088a4ad2e2d7bb6fed45c83f78e8550cbdc36c2d8545907428d1f8f593798a861d62591fdddb88c6307f96493b9",
-  "sass-embedded-linux-musl-x64@npm:1.105.2": "3c0660ffcb489c1b33ff545acea39f40f6de987539e1e02dc90ea1fc97733abd2960d9027fd53ecebec0dd6e2bed25acc18b7cfb6b242eb7caa638f4bc90b995",
-  "sass-embedded-linux-riscv64@npm:1.105.2": "cad3b537f48231f848d6d8d387418bea5e92491d52c0fcd2c50f516dd97b5bbfd5a9c78e21b7200fdaa718e17086619fc7d4de6dd1558a18e1e6f340c158d68e",
-  "sass-embedded-linux-x64@npm:1.105.2": "f2f2b53035adf658859b836f14c106f971e418d110833eb969909edd00b3b5c2daf62db8a8d482bdd234a56ea9306d0a5f567d6137786b36603790d167c075f9",
-  "sass-embedded-unknown-all@npm:1.105.2": "7c497777c921b31da44fd9cdc1e0eff6995ffb2613aff8f9408e7192b260822a072ee7a8861063e44db712f8e7dcbfbebeb6634402ebe260f548119c522fc4d9",
-  "sass-embedded-win32-arm64@npm:1.105.2": "0df5d79b7a0d569f9ab94fb01dd7f18dc495cce71500f5f3dd3453e8b683da0725a5ce03073fbebb80f07ca13d8e7b666a6afa2deef6aff876b370609515da4f",
-  "sass-embedded-win32-x64@npm:1.105.2": "270bfeeec233631637ff4dd4e99848baa9cc3e8c1ab4dfde3527f810f7b3b0e58a3a2b30f619f0d25f996a3f5347b18d5c970c874d7c24028c2c1bd7627dadc3"
+  "sass-embedded-all-unknown@npm:1.107.1": "85eeb440c0f737e473dbf48010f38f7486828a8735efaaf1054e03d186890437badd71e83fe867a02a57e7f086852e9f8a0aa12cf8f36472dc04621fa87f5925",
+  "sass-embedded-android-arm64@npm:1.107.1": "4d5045bfc911552b58d624a27af6f85f9ecb9f2dbe4004cb3285b790824bc3f10627c720962f4e3d1f3b7696dacbaadca21f7294dad9cb5af9ee61ec69461748",
+  "sass-embedded-android-arm@npm:1.107.1": "aa4c80e9a02e66b48b43565c06fec91b077d071cb9072d70f10141308ab194333620774f6c73835621ed6463c7e985ea4d9defce23d7f8734a95bb5b124a14cf",
+  "sass-embedded-android-riscv64@npm:1.107.1": "069bd0d2044fe5c1e1d9e5214e29549c8af8274ec549a69a5026ac73f321a6ffd9274d234ca78783c9da623779727cd3282bf7ac772aab8f985a83dd3462d079",
+  "sass-embedded-android-x64@npm:1.107.1": "ce0fd791a1bd8dfdb4b29a51f333fa3b365a5e6c9762fa34341ead408b0411c5ca4dc7e3363b0e926565c7934684665e637196a1dd0504507c130a0a94115c02",
+  "sass-embedded-darwin-arm64@npm:1.107.1": "e1a4824aaeb8f5f12e9f418e025944ce1e4e5e399b99d6aae86539a833baf0e970d8944c1df5d9d297cda99ac248555c8a55bb7c5b4387540f8d867c58575745",
+  "sass-embedded-darwin-x64@npm:1.107.1": "e3b2d4cc293d5dabab37ad90b9eff91e339956e0638688498e8f37be5c989abcf3295191b1040ce65f8d075aac00fd111c93a2bac04f32c0ca0f9ac486566a38",
+  "sass-embedded-linux-arm64@npm:1.107.1": "e3d1cec28cc567576ca47b46fac27dbb1cfc939d6b67649c31b9e455a0ea7bc175b2ca661c2e8f0d273edf66bf017544d75b9b45fd0ab1eb78bb098d26342bec",
+  "sass-embedded-linux-arm@npm:1.107.1": "4adf9c6ada05a72da0710eb6bae32f25930e5419009fc5435b81f1ee5f3a3bf0f4b9fe0b42d096cf9564da585055e7c254420ac0f10d74c00b80d78e1e5ad5df",
+  "sass-embedded-linux-musl-arm64@npm:1.107.1": "eda79e37308a4f64761e926bae93fed0c339ca4c7883fdaaa2e79790a41c6f547b0fa9585d2b6b1b001fbe919961e8ebb46c92e339c64f5ca875ed591c35dae6",
+  "sass-embedded-linux-musl-arm@npm:1.107.1": "eedb514da209b703db49ce2821ffcf647fd5b100490b5d7e231f69018ecb92beffd8598584cb79415b04d0f8548f51b87a7b68a5472515b59cd8bb9339aea6e8",
+  "sass-embedded-linux-musl-riscv64@npm:1.107.1": "4bc0b6df996f134183d4a135bdcb47c9357964c217ac967abd95b412ed4d3516ca21dfdf23d3a575c66440d3f0733ec096c6815f011d673e2c479ba910b87a5e",
+  "sass-embedded-linux-musl-x64@npm:1.107.1": "d12acc8516a720a7f4487f13f3f425d4b4475e4f993c87e8f9af0d050bbed38ad4d5990d221a6336e04da745112d0a60f94cd60918212722410e6f525a252a0c",
+  "sass-embedded-linux-riscv64@npm:1.107.1": "4941d47f9206c0560cffef9e5b78268ea22e138945ff6015afeb8f031bb8bcc4380dfced07cc86c1bd77217e90a72956df286ae5d96d0bdedb2bf8d613b5f098",
+  "sass-embedded-linux-x64@npm:1.107.1": "2b5fd5fd027c3b87e4708295b8c77febf292a28440ce04d1ed906f7961d731f93baa5bc6167e7ed5d2d9a931f0f4e92aa615f5ced2011366a0aaf1da2f4e3dcc",
+  "sass-embedded-unknown-all@npm:1.107.1": "d15e4c1261c209dbe6f61e7f55337ceb9fadc116c429419588467d0d1dbaadf5566139cd7ffa98754e0b735212850ad51b2fd23a28d618845713af3f61e342ba",
+  "sass-embedded-win32-arm64@npm:1.107.1": "e5cccb0703fe1d32ae9b77fdf68f93b2fb7d2600c7d65b3eaa5463a26c18a8ff732911433d1bca1b1a7ea5788613fa7904c9b3425cea28cb69cf6ad9e3af11be",
+  "sass-embedded-win32-x64@npm:1.107.1": "a18550ebc47d679923b1608641ba71839d68ed6525b4eb821b250185ab6ff6c22fa402acc83cc95d0852f9a94184e6f5999019e7c6b604c40d3cc3b40ae1f858"
 }
diff --git a/pkgs/by-name/ma/manyfold/package.nix b/pkgs/by-name/ma/manyfold/package.nix
index 19312dd69e95..241bec9acb77 100644
--- a/pkgs/by-name/ma/manyfold/package.nix
+++ b/pkgs/by-name/ma/manyfold/package.nix
@@ -26,6 +26,7 @@ let
       concurrent-ruby.platforms = [ ];
       tzinfo-data.platforms = [ ];
       tzinfo.platforms = [ ];
+      win32ole.platforms = [ { engine = "mswin"; } ];
     };
     groups = [
       "production"
@@ -40,7 +41,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "manyfold";
-  version = "0.153.0";
+  version = "0.154.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -49,7 +50,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "manyfold3d";
     repo = "manyfold";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hOt8IKAmvddnc4Wh0GxmNUymFPUA+soUzsSY26HDz+w=";
+    hash = "sha256-IXa8GZ72VoZjgPPbr2IBG/M90kaGSO1VxwltWJ+AjbM=";
   };
 
   prePatch = ''
@@ -79,7 +80,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-iQxlmCWx91SGfhFqYzxH627XPgG0GNJzVtEw5HfoqGs=";
+    hash = "sha256-je/ZAdkrWmAONl4Jp/R5Xx6ecMRS2ITX1cXY3YoS7rE=";
   };
 
   # dynamically loaded by ruby gems
diff --git a/pkgs/by-name/ma/manyfold/update.sh b/pkgs/by-name/ma/manyfold/update.sh
index 161ff382b75b..7c0f8d4d2b21 100755
--- a/pkgs/by-name/ma/manyfold/update.sh
+++ b/pkgs/by-name/ma/manyfold/update.sh
@@ -1,9 +1,9 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-update bundix bundler nixfmt-rfc-style yarn-berry_3.yarn-berry-fetcher nix-prefetch-git ruby_3_4
+#!nix-shell -i bash -p nix-update bundix bundler pkgs.nixfmt yarn-berry_3.yarn-berry-fetcher nix-prefetch-git ruby_3_4
 
 set -eux
 
-SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
+SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
 UPDATE_NIX_ATTR_PATH="${UPDATE_NIX_ATTR_PATH:-manyfold}"
 HOME=$(mktemp -d)
 
@@ -19,9 +19,23 @@ yarn-berry-fetcher missing-hashes "$src/yarn.lock" >"$SCRIPT_DIR/missing-hashes.
 # Update ruby deps
 cp --recursive --no-preserve=mode "$src"/. .
 BUNDLE_FORCE_RUBY_PLATFORM=true bundle lock
-bundix
+ruby -rbundix -rbundix/commandline -e '
+cli = Bundix::CommandLine.new
+gemset = cli.build_gemset
+def clean_nils(obj)
+  if obj.is_a?(Hash)
+    obj.transform_values { |v| clean_nils(v) }
+  elsif obj.is_a?(Array)
+    obj.compact.map { |v| clean_nils(v) }
+  else
+    obj
+  end
+end
+gemset = clean_nils(gemset)
+cli.save_gemset(gemset)
+'
 nixfmt gemset.nix
-install -D ./{Gemfile,Gemfile.lock,gemset.nix} -t "$SCRIPT_DIR"
+install -m 0644 -D ./{Gemfile,Gemfile.lock,gemset.nix} -t "$SCRIPT_DIR"
 popd
 
 # Update dependency hashes
