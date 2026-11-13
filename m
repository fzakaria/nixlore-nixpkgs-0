From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] manyfold: 0.154.1 -> 0.154.4
Date: Fri, 13 Nov 2026 13:08:43 +0000
Message-ID: <587670.patch.ff1562a44030@nixpkgs.nixlore.dev>
In-Reply-To: <587670@nixpkgs.nixlore.dev>
References: <587670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587670/commits/ff1562a440300c730a2bc812984951c2c291d6b6
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ma/manyfold/Gemfile             |  37 +-
 pkgs/by-name/ma/manyfold/Gemfile.lock        | 431 +++++++++----------
 pkgs/by-name/ma/manyfold/gemset.nix          | 286 ++++++------
 pkgs/by-name/ma/manyfold/missing-hashes.json | 166 +++----
 pkgs/by-name/ma/manyfold/package.nix         |  10 +-
 pkgs/by-name/ma/manyfold/update.sh           |   2 +-
 6 files changed, 465 insertions(+), 467 deletions(-)

diff --git a/pkgs/by-name/ma/manyfold/Gemfile b/pkgs/by-name/ma/manyfold/Gemfile
index ac5bf3ac2da4..1373cddb09a6 100644
--- a/pkgs/by-name/ma/manyfold/Gemfile
+++ b/pkgs/by-name/ma/manyfold/Gemfile
@@ -4,9 +4,9 @@ git_source(:github) { |repo| "https://github.com/#{repo}.git" }
 ruby file: ".ruby-version"
 
 # Bundle edge Rails instead: gem 'rails', github: 'rails/rails'
-gem "rails", "8.1.4"
+gem "rails", "8.1.4.1"
 # Use Puma as the app server
-gem "puma", "~> 8.0"
+gem "puma", "~> 8.1"
 # Bundle and deliver assets
 gem "vite_rails", "~> 3.11"
 # Build JSON APIs with ease. Read more: https://github.com/rails/jbuilder
@@ -50,7 +50,7 @@ group :development, :test do
   gem "standard", "~> 1.57"
   gem "factory_bot"
   gem "faker", "~> 3.8"
-  gem "guard", "~> 2.20"
+  gem "guard", "~> 2.21"
   gem "guard-rspec", "~> 4.7"
   gem "database_cleaner-active_record", "~> 2.2"
   gem "rubocop-rails", require: false
@@ -61,8 +61,8 @@ group :development, :test do
   gem "rubocop-i18n", require: false
   gem "rubocop-performance", "~> 1.26", require: false
   gem "rubocop-pundit", github: "manyfold3d/rubocop-pundit", require: false
-  gem "rubyzip", "~> 2.4"
-  gem "i18n-tasks", "~> 1.1"
+  gem "rubyzip", "~> 3.7"
+  gem "i18n-tasks", "~> 1.2"
   gem "simplecov", "~> 1.3", require: false
   gem "simplecov-cobertura", require: false
   gem "with_model", "~> 2.5"
@@ -77,7 +77,7 @@ group :development, :test do
   gem "yard-activerecord", "~> 0.0.17"
   gem "yard-activesupport-concern", "~> 0.0.1"
   gem "yard-lint", "~> 1.13"
-  gem "rubocop-yard", "~> 1.3"
+  gem "rubocop-yard", "~> 1.4"
 end
 
 group :development do
@@ -109,13 +109,12 @@ gem "rails-settings-cached", "~> 2.10"
 
 gem "pagy", "~> 43.8"
 
-gem "lograge", "~> 0.15"
+gem "lograge", "~> 0.16"
 
 gem "acts_as_favoritor", "~> 6.0"
 
 gem "mittsu", "~> 0.5"
 gem "mittsu-mesh_analysis"
-gem "mittsu-3mf"
 
 gem "rails-controller-testing", "~> 1.0", group: :test
 
@@ -158,22 +157,22 @@ gem "shrine", "~> 3.10"
 gem "tus-server", "~> 2.3"
 gem "shrine-tus", "~> 3.0"
 
-gem "aws-sdk-s3", "< 1.238"
+gem "aws-sdk-s3", "< 1.246"
 
 gem "better_content_security_policy", "~> 0.1"
 
 gem "devise_zxcvbn", "~> 6.0"
 
-gem "fedipub", "~> 0.10"
-gem "fedipub-moderation", "~> 0.5"
+gem "fedipub", "~> 0.11"
+gem "fedipub-moderation", "~> 0.6"
 gem "caber", github: "manyfold3d/caber"
 gem "fasp_client", "~> 0.6"
 
 gem "nanoid", "~> 2.0"
 
-gem "kramdown", "~> 2.5"
+gem "kramdown", "~> 2.6"
 
-gem "omniauth", "~> 2.3"
+gem "omniauth", "~> 2.4"
 gem "omniauth_openid_connect", "~> 0.8"
 
 gem "sidekiq-cron", "~> 2.4"
@@ -189,7 +188,7 @@ gem "to_regexp", "~> 0.2"
 
 gem "activejob-unique", "~> 0.5"
 
-gem "job-iteration", "~> 1.17"
+gem "job-iteration", "~> 1.18"
 gem "rswag", "~> 2.17"
 gem "warning", "~> 1.6"
 
@@ -211,11 +210,11 @@ gem "scoped_search", "~> 5.0"
 
 gem "altcha-rails", "~> 0.1.0"
 
-gem "reverse_markdown", "~> 3.0"
+gem "reverse_markdown", "~> 3.1"
 
 gem "graphlient", "~> 0.9.0"
 
-gem "webmock", "~> 3.34", group: :test
+gem "webmock", "~> 3.36", group: :test
 
 gem "image_processing"
 gem "mini_magick"
@@ -239,8 +238,12 @@ gem "user_agent_parser", "~> 2.21"
 
 gem "marcel", "~> 1.2"
 
-gem "naturally", "~> 2.3"
+gem "naturally", "~> 2.4"
 
 gem "rouge", "~> 5.1"
 
 gem "faraday-multipart", "~> 1.2"
+
+gem "private_address_check", "~> 0.8.0"
+
+gem "prism", "~> 1.7" # Locked as 2.x broke compatibility with some gems. Will get updated by Dependabot eventually.
diff --git a/pkgs/by-name/ma/manyfold/Gemfile.lock b/pkgs/by-name/ma/manyfold/Gemfile.lock
index 053cfc3d2e81..2caba7779b54 100644
--- a/pkgs/by-name/ma/manyfold/Gemfile.lock
+++ b/pkgs/by-name/ma/manyfold/Gemfile.lock
@@ -41,29 +41,29 @@ GEM
   specs:
     action_text-trix (2.1.19)
       railties
-    actioncable (8.1.4)
-      actionpack (= 8.1.4)
-      activesupport (= 8.1.4)
+    actioncable (8.1.4.1)
+      actionpack (= 8.1.4.1)
+      activesupport (= 8.1.4.1)
       nio4r (~> 2.0)
       websocket-driver (>= 0.6.1)
       zeitwerk (~> 2.6)
-    actionmailbox (8.1.4)
-      actionpack (= 8.1.4)
-      activejob (= 8.1.4)
-      activerecord (= 8.1.4)
-      activestorage (= 8.1.4)
-      activesupport (= 8.1.4)
+    actionmailbox (8.1.4.1)
+      actionpack (= 8.1.4.1)
+      activejob (= 8.1.4.1)
+      activerecord (= 8.1.4.1)
+      activestorage (= 8.1.4.1)
+      activesupport (= 8.1.4.1)
       mail (>= 2.8.0)
-    actionmailer (8.1.4)
-      actionpack (= 8.1.4)
-      actionview (= 8.1.4)
-      activejob (= 8.1.4)
-      activesupport (= 8.1.4)
+    actionmailer (8.1.4.1)
+      actionpack (= 8.1.4.1)
+      actionview (= 8.1.4.1)
+      activejob (= 8.1.4.1)
+      activesupport (= 8.1.4.1)
       mail (>= 2.8.0)
       rails-dom-testing (~> 2.2)
-    actionpack (8.1.4)
-      actionview (= 8.1.4)
-      activesupport (= 8.1.4)
+    actionpack (8.1.4.1)
+      actionview (= 8.1.4.1)
+      activesupport (= 8.1.4.1)
       nokogiri (>= 1.8.5)
       rack (>= 2.2.4)
       rack-session (>= 1.0.1)
@@ -71,22 +71,22 @@ GEM
       rails-dom-testing (~> 2.2)
       rails-html-sanitizer (~> 1.6)
       useragent (~> 0.16)
-    actiontext (8.1.4)
+    actiontext (8.1.4.1)
       action_text-trix (~> 2.1.15)
-      actionpack (= 8.1.4)
-      activerecord (= 8.1.4)
-      activestorage (= 8.1.4)
-      activesupport (= 8.1.4)
+      actionpack (= 8.1.4.1)
+      activerecord (= 8.1.4.1)
+      activestorage (= 8.1.4.1)
+      activesupport (= 8.1.4.1)
       globalid (>= 0.6.0)
       nokogiri (>= 1.8.5)
-    actionview (8.1.4)
-      activesupport (= 8.1.4)
+    actionview (8.1.4.1)
+      activesupport (= 8.1.4.1)
       builder (~> 3.1)
       erubi (~> 1.11)
       rails-dom-testing (~> 2.2)
-      rails-html-sanitizer (~> 1.6)
-    activejob (8.1.4)
-      activesupport (= 8.1.4)
+      rails-html-sanitizer (~> 1.6, >= 1.7.2)
+    activejob (8.1.4.1)
+      activesupport (= 8.1.4.1)
       globalid (>= 0.3.6)
     activejob-status (1.0.2)
       activejob (>= 6.0)
@@ -94,21 +94,21 @@ GEM
     activejob-unique (0.5.1)
       activejob (>= 7.1, < 8.2)
       redlock (>= 2.0, < 3)
-    activemodel (8.1.4)
-      activesupport (= 8.1.4)
-    activerecord (8.1.4)
-      activemodel (= 8.1.4)
-      activesupport (= 8.1.4)
+    activemodel (8.1.4.1)
+      activesupport (= 8.1.4.1)
+    activerecord (8.1.4.1)
+      activemodel (= 8.1.4.1)
+      activesupport (= 8.1.4.1)
       timeout (>= 0.4.0)
     activerecord-nulldb-adapter (1.2.2)
       activerecord (>= 6.1, < 8.2)
-    activestorage (8.1.4)
-      actionpack (= 8.1.4)
-      activejob (= 8.1.4)
-      activerecord (= 8.1.4)
-      activesupport (= 8.1.4)
+    activestorage (8.1.4.1)
+      actionpack (= 8.1.4.1)
+      activejob (= 8.1.4.1)
+      activerecord (= 8.1.4.1)
+      activesupport (= 8.1.4.1)
       marcel (~> 1.0)
-    activesupport (8.1.4)
+    activesupport (8.1.4.1)
       base64
       bigdecimal
       concurrent-ruby (~> 1.0, >= 1.3.1)
@@ -126,7 +126,7 @@ GEM
       zeitwerk (>= 2.4, < 3.0)
     acts_as_favoritor (6.0.2)
       activerecord (>= 5.0)
-    addressable (2.9.0)
+    addressable (2.10.0)
       public_suffix (>= 2.0.2, < 8.0)
     aes_key_wrap (1.1.0)
     altcha-rails (0.1.0)
@@ -136,8 +136,8 @@ GEM
     ast (2.4.3)
     attr_required (1.0.2)
     aws-eventstream (1.4.1)
-    aws-partitions (1.1300.0)
-    aws-sdk-core (3.263.0)
+    aws-partitions (1.1311.0)
+    aws-sdk-core (3.272.0)
       aws-eventstream (~> 1, >= 1.4.1)
       aws-partitions (~> 1, >= 1.992.0)
       aws-sigv4 (~> 1.9)
@@ -146,11 +146,11 @@ GEM
       jmespath (~> 1, >= 1.6.1)
       logger
       rexml (~> 3.4, >= 3.4.2)
-    aws-sdk-kms (1.138.0)
-      aws-sdk-core (~> 3, >= 3.263.0)
+    aws-sdk-kms (1.145.0)
+      aws-sdk-core (~> 3, >= 3.270.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-s3 (1.237.0)
-      aws-sdk-core (~> 3, >= 3.263.0)
+    aws-sdk-s3 (1.245.1)
+      aws-sdk-core (~> 3, >= 3.269.0)
       aws-sdk-kms (~> 1)
       aws-sigv4 (~> 1.5)
     aws-sigv4 (1.12.1)
@@ -170,9 +170,9 @@ GEM
     bigdecimal (3.3.1)
     bindata (2.5.1)
     bindex (0.8.1)
-    bootsnap (1.26.1)
+    bootsnap (1.26.2)
       msgpack (~> 1.5)
-    brakeman (8.1.0)
+    brakeman (8.1.1)
       racc
     browser (6.2.0)
     builder (3.3.0)
@@ -199,7 +199,7 @@ GEM
       rails (>= 7.2, < 8.2)
     coderay (1.1.3)
     concurrent-ruby (1.3.8)
-    connection_pool (3.0.2)
+    connection_pool (3.0.3)
     content_disposition (1.0.0)
     crack (1.0.1)
       bigdecimal
@@ -216,7 +216,7 @@ GEM
       activerecord (>= 5.a)
       database_cleaner-core (~> 2.0)
     database_cleaner-core (2.0.1)
-    date (3.5.1)
+    date (3.6.0)
     devise (5.0.4)
       bcrypt (~> 3.0)
       orm_adapter (~> 0.1)
@@ -276,10 +276,11 @@ GEM
       ed25519 (~> 1.4)
       linzer (~> 0.7)
       rails (~> 8.0)
-    fedipub (0.10.0)
+    fedipub (0.11.2)
       faraday
       faraday-follow_redirects
       jbuilder (~> 2.7)
+      json (~> 2.0)
       json-ld (>= 3.2.0)
       json-ld-preloaded (>= 3.2.0)
       kaminari (>= 1.2.0)
@@ -287,8 +288,8 @@ GEM
       ostruct (>= 0.6.3)
       pundit (>= 2.3.0)
       rails (>= 7.2.0)
-    fedipub-moderation (0.5.0)
-      fedipub (~> 0.9)
+    fedipub-moderation (0.6.0)
+      fedipub (~> 0.11)
       public_suffix (>= 6, < 8)
       rails (>= 7.2.2)
     ffi (1.17.4)
@@ -354,7 +355,7 @@ GEM
     graphql-client (0.26.0)
       activesupport (>= 3.0)
       graphql (>= 1.13.0)
-    guard (2.20.2)
+    guard (2.21.0)
       formatador (>= 0.2.4)
       listen (>= 2.7, < 4.0)
       logger (~> 1.6)
@@ -369,8 +370,8 @@ GEM
       guard (~> 2.1)
       guard-compat (~> 1.1)
       rspec (>= 2.99.0, < 4.0)
-    hashdiff (1.2.1)
-    hashie (5.2.0)
+    hashdiff (1.3.0)
+    hashie (6.0.0)
       logger
     highline (3.1.2)
       reline
@@ -385,14 +386,14 @@ GEM
     i18n-js (4.2.4)
       glob (>= 0.4.0)
       i18n
-    i18n-tasks (1.1.2)
+    i18n-tasks (1.2.1)
       activesupport (>= 4.0.2)
       ast (>= 2.1.0)
       erubi
       highline (>= 3.0.0)
       i18n
       parser (>= 3.2.2.1)
-      prism
+      prism (>= 0.28)
       rails-i18n
       rainbow (>= 2.2.2, < 4.0)
       ruby-progressbar (~> 1.8, >= 1.8.1)
@@ -400,8 +401,8 @@ GEM
     i18n_data (1.1.0)
       simple_po_parser (~> 1.1)
     image_processing (2.2.0)
-    io-console (0.9.4)
-    irb (1.18.0)
+    io-console (0.9.5)
+    irb (1.19.0)
       pp (>= 0.6.0)
       prism (>= 1.3.0)
       rdoc (>= 4.0.0)
@@ -410,9 +411,9 @@ GEM
       actionview (>= 7.0.0)
       activesupport (>= 7.0.0)
     jmespath (1.6.2)
-    job-iteration (1.17.0)
+    job-iteration (1.18.1)
       activejob (>= 7.1)
-    json (3.1.0)
+    json (2.21.2)
     json-canonicalization (1.0.0)
     json-jwt (1.17.0)
       activesupport (>= 4.2)
@@ -447,7 +448,7 @@ GEM
       activerecord
       kaminari-core (= 1.2.2)
     kaminari-core (1.2.2)
-    kramdown (2.5.2)
+    kramdown (2.6.1)
       rexml (>= 3.4.4)
     kramdown-parser-gfm (1.1.0)
       kramdown (~> 2.0)
@@ -473,16 +474,16 @@ GEM
     llhttp (0.6.2)
     locale (2.1.4)
     logger (1.7.0)
-    lograge (0.15.1)
+    lograge (0.16.0)
       actionpack (>= 4)
       activesupport (>= 4)
       logger
       railties (>= 4)
       request_store (~> 1.0)
     logstash-event (1.2.02)
-    loofah (2.25.2)
+    loofah (2.25.3)
       crass (~> 1.0.2)
-      nokogiri (>= 1.12.0)
+      nokogiri (>= 1.19.5)
     lumberjack (1.4.2)
     mail (2.9.1)
       logger
@@ -498,28 +499,24 @@ GEM
       logger
     mini_mime (1.1.5)
     mini_portile2 (2.8.9)
-    minitest (6.0.6)
+    minitest (6.1.0)
       drb (~> 2.0)
-      prism (~> 1.5)
+      prism (>= 1.5, < 3)
     mittsu (0.5.0)
       chunky_png
-    mittsu-3mf (0.1.0)
-      builder (~> 3.3)
-      mittsu (~> 0.4)
-      rubyzip (~> 2.3)
     mittsu-mesh_analysis (0.1.0)
       mittsu (~> 0.4)
-    msgpack (1.8.6)
+    msgpack (1.8.7)
     multi_json (1.21.2)
     multipart-post (2.4.1)
     mutex_m (0.3.0)
     mysql2 (0.5.6)
     nanoid (2.0.1)
-    naturally (2.3.0)
+    naturally (2.4.0)
     nenv (0.3.0)
     net-http (0.9.1)
       uri (>= 0.11.1)
-    net-imap (0.6.7)
+    net-imap (0.6.8)
       date
       net-protocol
     net-pop (0.1.2)
@@ -529,29 +526,29 @@ GEM
     net-smtp (0.5.2)
       net-protocol
     nio4r (2.7.5)
-    nokogiri (1.19.4)
+    nokogiri (1.19.7)
       mini_portile2 (~> 2.8.2)
       racc (~> 1.4)
-    nokogiri (1.19.4-aarch64-linux-gnu)
+    nokogiri (1.19.7-aarch64-linux-gnu)
       racc (~> 1.4)
-    nokogiri (1.19.4-aarch64-linux-musl)
+    nokogiri (1.19.7-aarch64-linux-musl)
       racc (~> 1.4)
-    nokogiri (1.19.4-arm64-darwin)
+    nokogiri (1.19.7-arm64-darwin)
       racc (~> 1.4)
-    nokogiri (1.19.4-x64-mingw-ucrt)
+    nokogiri (1.19.7-x64-mingw-ucrt)
       racc (~> 1.4)
-    nokogiri (1.19.4-x86_64-darwin)
+    nokogiri (1.19.7-x86_64-darwin)
       racc (~> 1.4)
-    nokogiri (1.19.4-x86_64-linux-gnu)
+    nokogiri (1.19.7-x86_64-linux-gnu)
       racc (~> 1.4)
-    nokogiri (1.19.4-x86_64-linux-musl)
+    nokogiri (1.19.7-x86_64-linux-musl)
       racc (~> 1.4)
-    noticed (3.1.0)
+    noticed (3.1.1)
       rails (>= 7.1.0)
     notiffany (0.1.3)
       nenv (~> 0.1)
       shellany (~> 0.0)
-    omniauth (2.3.1)
+    omniauth (2.4.2)
       hashie (>= 3.5.2)
       logger
       rack (>= 2.2.8)
@@ -574,12 +571,12 @@ GEM
       webfinger (~> 2.0)
     orm_adapter (0.5.0)
     ostruct (0.6.3)
-    pagy (43.8.1)
+    pagy (43.8.5)
       json
       uri
       yaml
     parallel (2.3.0)
-    parser (3.3.13.0)
+    parser (3.3.14.0)
       ast (~> 2.4.1)
       racc
     pg (1.7.0)
@@ -594,7 +591,7 @@ GEM
       google-protobuf (>= 4.34.0)
     pghero (4.1.0)
       activerecord (>= 7.2)
-    phlex (2.4.1)
+    phlex (2.4.2)
       refract (~> 1.0)
       zeitwerk (~> 2.7)
     phlex-rails (2.4.0)
@@ -604,23 +601,24 @@ GEM
     polyglot (0.3.5)
     pp (0.6.4)
       prettyprint
-    prettyprint (0.2.0)
+    prettyprint (0.2.1)
     prime (0.1.4)
       forwardable
       singleton
     prism (1.9.0)
-    pry (0.16.0)
+    private_address_check (0.8.0)
+    pry (0.16.1)
       coderay (~> 1.1)
       method_source (~> 1.0)
       reline (>= 0.6.0)
     public_suffix (7.0.5)
-    puma (8.0.2)
+    puma (8.1.2)
       nio4r (~> 2.0)
     pundit (2.5.2)
       activesupport (>= 3.0.0)
     raabro (1.4.0)
     racc (1.8.1)
-    rack (3.2.7)
+    rack (3.2.9)
     rack-contrib (2.5.0)
       rack (< 4)
     rack-cors (3.0.0)
@@ -633,7 +631,7 @@ GEM
       faraday-follow_redirects
       json-jwt (>= 1.11.0)
       rack (>= 2.1.0)
-    rack-protection (4.2.1)
+    rack-protection (4.2.2)
       base64 (>= 0.1.0)
       logger (>= 1.6.0)
       rack (>= 3.0.0, < 4)
@@ -642,24 +640,24 @@ GEM
     rack-session (2.1.2)
       base64 (>= 0.1.0)
       rack (>= 3.0.0)
-    rack-test (2.2.0)
+    rack-test (2.3.0)
       rack (>= 1.3)
     rackup (2.3.1)
       rack (>= 3)
-    rails (8.1.4)
-      actioncable (= 8.1.4)
-      actionmailbox (= 8.1.4)
-      actionmailer (= 8.1.4)
-      actionpack (= 8.1.4)
-      actiontext (= 8.1.4)
-      actionview (= 8.1.4)
-      activejob (= 8.1.4)
-      activemodel (= 8.1.4)
-      activerecord (= 8.1.4)
-      activestorage (= 8.1.4)
-      activesupport (= 8.1.4)
+    rails (8.1.4.1)
+      actioncable (= 8.1.4.1)
+      actionmailbox (= 8.1.4.1)
+      actionmailer (= 8.1.4.1)
+      actionpack (= 8.1.4.1)
+      actiontext (= 8.1.4.1)
+      actionview (= 8.1.4.1)
+      activejob (= 8.1.4.1)
+      activemodel (= 8.1.4.1)
+      activerecord (= 8.1.4.1)
+      activestorage (= 8.1.4.1)
+      activesupport (= 8.1.4.1)
       bundler (>= 1.15.0)
-      railties (= 8.1.4)
+      railties (= 8.1.4.1)
     rails-controller-testing (1.0.5)
       actionpack (>= 5.0.1.rc1)
       actionview (>= 5.0.1.rc1)
@@ -668,8 +666,8 @@ GEM
       activesupport (>= 5.0.0)
       minitest
       nokogiri (>= 1.6)
-    rails-html-sanitizer (1.7.1)
-      loofah (~> 2.25, >= 2.25.2)
+    rails-html-sanitizer (1.7.2)
+      loofah (~> 2.25, >= 2.25.3)
       nokogiri (>= 1.15.7, != 1.16.7, != 1.16.6, != 1.16.5, != 1.16.4, != 1.16.3, != 1.16.2, != 1.16.1, != 1.16.0.rc1, != 1.16.0)
     rails-i18n (8.0.1)
       i18n (>= 0.7, < 2)
@@ -681,9 +679,9 @@ GEM
       browser
       railties
       redis
-    railties (8.1.4)
-      actionpack (= 8.1.4)
-      activesupport (= 8.1.4)
+    railties (8.1.4.1)
+      actionpack (= 8.1.4.1)
+      activesupport (= 8.1.4.1)
       irb (~> 1.13)
       rackup (>= 1.0.0)
       rake (>= 12.2)
@@ -724,7 +722,7 @@ GEM
     refract (1.1.0)
       prism
       zeitwerk
-    regexp_parser (2.13.1)
+    regexp_parser (2.13.3)
     reline (0.7.0)
       io-console (~> 0.5)
     request_store (1.7.0)
@@ -732,7 +730,7 @@ GEM
     responders (3.2.1)
       actionpack (>= 7.0)
       railties (>= 7.0)
-    reverse_markdown (3.0.2)
+    reverse_markdown (3.1.0)
       nokogiri
     rexml (3.4.4)
     roda (3.107.0)
@@ -744,15 +742,15 @@ GEM
       rspec-core (~> 3.13.0)
       rspec-expectations (~> 3.13.0)
       rspec-mocks (~> 3.13.0)
-    rspec-core (3.13.6)
+    rspec-core (3.13.7)
       rspec-support (~> 3.13.0)
-    rspec-expectations (3.13.5)
+    rspec-expectations (3.13.6)
       diff-lcs (>= 1.2.0, < 2.0)
       rspec-support (~> 3.13.0)
-    rspec-mocks (3.13.8)
+    rspec-mocks (3.13.9)
       diff-lcs (>= 1.2.0, < 2.0)
       rspec-support (~> 3.13.0)
-    rspec-rails (8.0.4)
+    rspec-rails (8.1.0)
       actionpack (>= 7.2)
       activesupport (>= 7.2)
       railties (>= 7.2)
@@ -760,7 +758,7 @@ GEM
       rspec-expectations (>= 3.13.0, < 5.0.0)
       rspec-mocks (>= 3.13.0, < 5.0.0)
       rspec-support (>= 3.13.0, < 5.0.0)
-    rspec-support (3.13.7)
+    rspec-support (3.13.8)
     rswag (2.17.0)
       rswag-api (= 2.17.0)
       rswag-specs (= 2.17.0)
@@ -787,9 +785,9 @@ GEM
       rubocop-ast (>= 1.49.0, < 2.0)
       ruby-progressbar (~> 1.7)
       unicode-display_width (>= 2.4.0, < 4.0)
-    rubocop-ast (1.50.0)
+    rubocop-ast (1.51.0)
       parser (>= 3.3.7.2)
-      prism (~> 1.7)
+      prism (>= 1.7)
     rubocop-capybara (3.1.0)
       lint_roller (~> 1.1)
       rubocop (~> 1.89)
@@ -817,18 +815,18 @@ GEM
       lint_roller (~> 1.1)
       rubocop (~> 1.89)
       rubocop-rspec (~> 3.5)
-    rubocop-yard (1.3.0)
+    rubocop-yard (1.4.0)
       lint_roller
       rubocop (~> 1.72)
       yard
     ruby-progressbar (1.13.0)
-    rubyzip (2.4.1)
+    rubyzip (3.7.0)
     scoped_search (5.0.0)
       activerecord (>= 6.0)
-    scout_apm (6.3.2)
+    scout_apm (6.4.0)
       parser
     securerandom (0.4.1)
-    selenium-webdriver (4.52.0)
+    selenium-webdriver (4.53.0)
       base64 (~> 0.2)
       logger (~> 1.4)
       rubyzip (>= 1.2.2, < 4.0)
@@ -961,7 +959,7 @@ GEM
       activesupport
       faraday (~> 2.0)
       faraday-follow_redirects
-    webmock (3.34.0)
+    webmock (3.36.0)
       addressable (>= 2.8.0)
       crack (>= 0.3.2)
       hashdiff (>= 0.4.0, < 2.0.0)
@@ -1008,7 +1006,7 @@ DEPENDENCIES
   altcha-rails (~> 0.1.0)
   arel_extensions (~> 2.5)
   assimp-ffi!
-  aws-sdk-s3 (< 1.238)
+  aws-sdk-s3 (< 1.246)
   better_content_security_policy (~> 0.1)
   bootsnap (~> 1.26)
   brakeman (~> 8.1)
@@ -1034,56 +1032,57 @@ DEPENDENCIES
   faker (~> 3.8)
   faraday-multipart (~> 1.2)
   fasp_client (~> 0.6)
-  fedipub (~> 0.10)
-  fedipub-moderation (~> 0.5)
+  fedipub (~> 0.11)
+  fedipub-moderation (~> 0.6)
   ffi-libarchive (~> 1.1)
   get_process_mem (~> 1.0)
   gitlab-sidekiq-fetcher!
   graphlient (~> 0.9.0)
-  guard (~> 2.20)
+  guard (~> 2.21)
   guard-rspec (~> 4.7)
   i18n-js (~> 4.2)
-  i18n-tasks (~> 1.1)
+  i18n-tasks (~> 1.2)
   i18n_data (~> 1.1)
   image_processing
   jbuilder (~> 2.15)
-  job-iteration (~> 1.17)
-  kramdown (~> 2.5)
+  job-iteration (~> 1.18)
+  kramdown (~> 2.6)
   kramdown-parser-gfm (~> 1.1)
   letter_opener (~> 1.10)
   listen (~> 3.10)
-  lograge (~> 0.15)
+  lograge (~> 0.16)
   logstash-event (~> 1.2)
   marcel (~> 1.2)
   memo_wise (~> 1.13)
   mini_magick
   mittsu (~> 0.5)
-  mittsu-3mf
   mittsu-mesh_analysis
   mysql2 (~> 0.5)
   nanoid (~> 2.0)
-  naturally (~> 2.3)
+  naturally (~> 2.4)
   noticed (~> 3.1)
-  omniauth (~> 2.3)
+  omniauth (~> 2.4)
   omniauth_openid_connect (~> 0.8)
   pagy (~> 43.8)
   pg (~> 1.7)
   pg_query (~> 6.2)
   pghero (~> 4.1)
   phlex-rails (~> 2.4)
+  prism (~> 1.7)
+  private_address_check (~> 0.8.0)
   public_suffix (~> 7.0)
-  puma (~> 8.0)
+  puma (~> 8.1)
   pundit (~> 2.5)
   rack-contrib (~> 2.5)
   rack-cors (~> 3.0)
-  rails (= 8.1.4)
+  rails (= 8.1.4.1)
   rails-controller-testing (~> 1.0)
   rails-i18n (~> 8.0.0)
   rails-settings-cached (~> 2.10)
   rails_performance (~> 1.6)
   redis (~> 5.4)
   redis-namespace
-  reverse_markdown (~> 3.0)
+  reverse_markdown (~> 3.1)
   rolify (~> 6.0)
   rouge (~> 5.1)
   rspec-rails
@@ -1096,8 +1095,8 @@ DEPENDENCIES
   rubocop-rails
   rubocop-rspec
   rubocop-rspec_rails
-  rubocop-yard (~> 1.3)
-  rubyzip (~> 2.4)
+  rubocop-yard (~> 1.4)
+  rubyzip (~> 3.7)
   scoped_search (~> 5.0)
   scout_apm
   selenium-webdriver
@@ -1127,7 +1126,7 @@ DEPENDENCIES
   vite_rails (~> 3.11)
   warning (~> 1.6)
   web-console (~> 4.3)
-  webmock (~> 3.34)
+  webmock (~> 3.36)
   with_model (~> 2.5)
   yard-activerecord (~> 0.0.17)
   yard-activesupport-concern (~> 0.0.1)
@@ -1136,23 +1135,23 @@ DEPENDENCIES
 
 CHECKSUMS
   action_text-trix (2.1.19) sha256=7012f59421009cf284aa651294896414d653a61a2417c9b8714c8476d2f74009
-  actioncable (8.1.4) sha256=cfcd72f8c861e01ccdc96d772ad8c5ad6ed0ea7c571aef81a794b6027eaa7f11
-  actionmailbox (8.1.4) sha256=9c4525e577ebb671ce558f3ea78b8a634f64e56a0e6e8d105b28b873793a06eb
-  actionmailer (8.1.4) sha256=f82d95d6762ae46ea38f221d3363639266af4f8e56d50e2bd367558674baf093
-  actionpack (8.1.4) sha256=245493cc51be195a7645e6fc184880fa7e5b32ff1a08e053ee31f58c76e30ea4
-  actiontext (8.1.4) sha256=33ee99bea7da6af911fc7d98b17013a8e1ec62aa01b20b20e9a5366f40dbf644
-  actionview (8.1.4) sha256=eff1efd07c4d969abad288322b423bcb67fdbab5e324c91ca37352b80f226076
-  activejob (8.1.4) sha256=4ed5b2ed8d4cc5c8f5f09becfef8346f202a4884eee0c8c73cae5ac378824099
+  actioncable (8.1.4.1) sha256=007670f7297973e94809e9f32a56624a7aa60b6e9d6696cd078064ce86d1c7fc
+  actionmailbox (8.1.4.1) sha256=18b43dd842bf3a3e31b8e38b7917c21e48c128fc8b263c893481cc66ee1a8f78
+  actionmailer (8.1.4.1) sha256=a7b71dedf744e48dd6751e97350634edce9a2f7beeceac332dcccb91729ad066
+  actionpack (8.1.4.1) sha256=8c6f2e7cbd2653ef0539bde1ff20eb3e2e264e366affe56f0ba7f06d3670cb4b
+  actiontext (8.1.4.1) sha256=fb59611dc16e2b6bbfcec66793acfae6cdd64b1e35ef3f9175424f31e62c38da
+  actionview (8.1.4.1) sha256=d25b4d9cf8d0c0195ffcfe8b2cf3fcbe6fea54fd7c17f1a9cb8182881463f12b
+  activejob (8.1.4.1) sha256=82c4c9311ea1016d5f7f134a0c5f9b6527cad5a6237f5f3f60aa17984ef36229
   activejob-status (1.0.2) sha256=e333a8d3335c8bf24ee0f1c308e6cef6fa9d344f11f71d3863c2a771e693d861
   activejob-unique (0.5.1) sha256=758271a050f0c9423fbc61c9b1fd4fedb71734b8ce254c9371c42219c15313e5
-  activemodel (8.1.4) sha256=9a0906c127bd118aa5f06157db12b8f750da83dccee72db2f658547a0ae7a0e8
-  activerecord (8.1.4) sha256=3b4957ea7f246c9231bd7faa909312eac03a9101aaf87977b6c52733ff00b04f
+  activemodel (8.1.4.1) sha256=063caf105372fbc98b2d789e4be23de63ac5c043f7d9330f04e2caddb7012805
+  activerecord (8.1.4.1) sha256=bd65599ca0b5d210937f835d42c7aff69d271741c75aab022730be6cbce67e87
   activerecord-nulldb-adapter (1.2.2) sha256=01e0b2e49af11ad56a92e274a3d8c9fb3c50a12a5460218c4c4b45355d9ef968
-  activestorage (8.1.4) sha256=f4956f3ec9ee63e5e0b332b57c877cb627f82b56f4cc902279310d2aa285c7a8
-  activesupport (8.1.4) sha256=891dd3fe43c4fc8391934b237b1189bb1f661c932a84a840043db9d46a4e80df
+  activestorage (8.1.4.1) sha256=0f4e2f114f3584723a80a2c089aacc6170e765a0b2c385c9782e26ed78f05c66
+  activesupport (8.1.4.1) sha256=16ac4f341ca65c85a1fcdb8ac73f68891aae9e3c4a6f9c3a27daed8b00017ed7
   acts-as-taggable-on (13.0.0) sha256=dca776c6ddebc458d175b57554ad692488e283f27047117e01ed871f1cba6135
   acts_as_favoritor (6.0.2) sha256=8aa14accb36232d350e9e11153ffbfae4d956917d0c8c9d86e3e405b3025f93e
-  addressable (2.9.0) sha256=7fdf6ac3660f7f4e867a0838be3f6cf722ace541dd97767fa42bc6cfa980c7af
+  addressable (2.10.0) sha256=5e13b9c001adf01dd65ad6e0d2a91d2bc07885c0ff2b83f48cbcd95e08d9de62
   aes_key_wrap (1.1.0) sha256=b935f4756b37375895db45669e79dfcdc0f7901e12d4e08974d5540c8e0776a5
   altcha-rails (0.1.0) sha256=e3362fa1a07f3d3951a118f9beffd42a4959a7b64fe396ad4d65aa5cc6f22ee4
   arel_extensions (2.5.0) sha256=ce0f71ce1c2e955caf80b14fcb37138c7f30531d3b712d1a90ae6463ae2db450
@@ -1160,10 +1159,10 @@ CHECKSUMS
   ast (2.4.3) sha256=954615157c1d6a382bc27d690d973195e79db7f55e9765ac7c481c60bdb4d383
   attr_required (1.0.2) sha256=f0ebfc56b35e874f4d0ae799066dbc1f81efefe2364ca3803dc9ea6a4de6cb99
   aws-eventstream (1.4.1) sha256=ceb6a99c61df4bb00344e54aed0351574beca24f87a0d1487d1d2ed80929ce96
-  aws-partitions (1.1300.0) sha256=e3cc87a4ffe875d7326e6b9f5fe696ff9a59632227f3252061dcba1782664924
-  aws-sdk-core (3.263.0) sha256=9b6d396ed8b3e5ba19b0640fbdbfa1875b0c485353e1bb836f1e72b403c8892d
-  aws-sdk-kms (1.138.0) sha256=b3b4da50b962faa1333d6072f2eb04d8ad71569b32ee0d639657df3f8be8b37d
-  aws-sdk-s3 (1.237.0) sha256=1e8a96a5411124d66f85f397bd00a1d6df53da1946725b6d5980d921a8e11191
+  aws-partitions (1.1311.0) sha256=de5d8bb04d3f184317e7c02bbf1ee4ee5f5095fe1461b8fbd618ebba607a6f93
+  aws-sdk-core (3.272.0) sha256=decc1b6385865ea0756bb3d5926e7cef4628d8ec2b76d6748fd71df50997590d
+  aws-sdk-kms (1.145.0) sha256=ddbe86fca434f9a28bd0480b68fc0ce8bae555b6fd41b370bb00caa2dcf58853
+  aws-sdk-s3 (1.245.1) sha256=f668ce78afffb2ce8bf22a63a44c8685c9a3c345d596d1bf88efca3e5edaf83a
   aws-sigv4 (1.12.1) sha256=6973ff95cb0fd0dc58ba26e90e9510a2219525d07620c8babeb70ef831826c00
   base64 (0.3.0) sha256=27337aeabad6ffae05c265c450490628ef3ebd4b67be58257393227588f5a97b
   bcp47_spec (0.2.1) sha256=3fd62edf96c126bd9624e4319ac74082a966081859d1ee0ef3c3041640a37810
@@ -1173,8 +1172,8 @@ CHECKSUMS
   bigdecimal (3.3.1) sha256=eaa01e228be54c4f9f53bf3cc34fe3d5e845c31963e7fcc5bedb05a4e7d52218
   bindata (2.5.1) sha256=53186a1ec2da943d4cb413583d680644eb810aacbf8902497aac8f191fad9e58
   bindex (0.8.1) sha256=7b1ecc9dc539ed8bccfc8cb4d2732046227b09d6f37582ff12e50a5047ceb17e
-  bootsnap (1.26.1) sha256=5b5bd90f8f13ea338627c1d56ffbe2ea25e743ac48c2afec1a9bea3a06a264e2
-  brakeman (8.1.0) sha256=cfa9e5214e4925842f4bc849a64f8a7e6c5d0425fe98eac8d7b7bc60fdc17e07
+  bootsnap (1.26.2) sha256=f0d749dcda6bf5e3d324bc7e126009b2127d2b83db74273d8ded3b4c8e322bb7
+  brakeman (8.1.1) sha256=a038d25ef911be910171222d2355e11ff5b5048cc4e2f08e7a4c11eccd4f418a
   browser (6.2.0) sha256=281d5295788825c9396427c292c2d2be0a5c91875c93c390fde6e5d61a5ace2d
   builder (3.3.0) sha256=497918d2f9dca528fdca4b88d84e4ef4387256d984b8154e9d5d3fe5a9c8835f
   bullet (8.3.1) sha256=e38418cc49c9cf3fae2a2a0f04ec152fec4b57f12752b6e678f54bf847baab53
@@ -1189,7 +1188,7 @@ CHECKSUMS
   cocooned (3.0.1) sha256=847050b064744a893a1ccd9f2fcea5afd2a993c1344f28c6945f982e1fdf65b9
   coderay (1.1.3) sha256=dc530018a4684512f8f38143cd2a096c9f02a1fc2459edcfe534787a7fc77d4b
   concurrent-ruby (1.3.8) sha256=b2f1be836e968ccc78ccfce277ea79c72a88633f22306782c16ff23fb415d1e1
-  connection_pool (3.0.2) sha256=33fff5ba71a12d2aa26cb72b1db8bba2a1a01823559fb01d29eb74c286e62e0a
+  connection_pool (3.0.3) sha256=e0f8ee3ee0039396753e06e8a2dde0ef028e40f7df29e97f57da7577c489cb5e
   content_disposition (1.0.0) sha256=aa153da9c1543a45413a3f5f281d8dd50384bb0fba864fe1bd42ba80d88da516
   crack (1.0.1) sha256=ff4a10390cd31d66440b7524eb1841874db86201d5b70032028553130b6d4c7e
   crass (1.0.8) sha256=7a0145c7a2c59f8e7923b3a69ce819c444823a00a5127d805298fea13be24efe
@@ -1198,7 +1197,7 @@ CHECKSUMS
   data_migrate (11.3.1) sha256=18b9b2189d15e482d5335f3fc2248b8b447204bd8257ded872dd077737168ffb
   database_cleaner-active_record (2.2.2) sha256=88296b9f3088c31f7c0d4fcec10f68e4b71c96698043916de59b04debec10388
   database_cleaner-core (2.0.1) sha256=8646574c32162e59ed7b5258a97a208d3c44551b854e510994f24683865d846c
-  date (3.5.1) sha256=750d06384d7b9c15d562c76291407d89e368dda4d4fff957eb94962d325a0dc0
+  date (3.6.0) sha256=18ac945c4e24ebd93534f8eab8c2fd8c5604b3e977105b3798d62a1e8d27b580
   devise (5.0.4) sha256=d605f2b85854e74e56ee789e2d398702bc2d06e6bcd894717a670a3199c74cc1
   devise_invitable (2.0.14) sha256=c092843761aa31702ff18809383956ebce4773317cdafc3891fd6112f4f2a745
   devise_zxcvbn (6.0.0) sha256=92b45f0b50657f17d9472dfb72b4414482f59942a0cbdd8c4346e054d77ee3ee
@@ -1224,8 +1223,8 @@ CHECKSUMS
   faraday-multipart (1.2.0) sha256=7d89a949693714176f612323ca13746a2ded204031a6ba528adee788694ef757
   faraday-net_http (3.4.4) sha256=0e78af151747ed1b00f33e25973b4bc220d7f16c00c39676817c8b12331eb588
   fasp_client (0.6.0) sha256=c1fba106ec3608bc9e9d83b9384645e5339ad637169b696d28a1823164352775
-  fedipub (0.10.0) sha256=02fc8c648e72498a101df03998099f3ecbee6c3eda25ab9994dda4d8d4a89c90
-  fedipub-moderation (0.5.0) sha256=5a335468af81ad4e2e0917efe2b38e8bb97b289da5e8cdebdbe70088b07854fd
+  fedipub (0.11.2) sha256=57c7560f8cdc86b22cf31843a9d524f61b48d6b52817510cb66840d81237a9f2
+  fedipub-moderation (0.6.0) sha256=7c7890549b362c1c500fb3ba448a5367012d900e3fdf941aed8265e51eb4bcd0
   ffi (1.17.4) sha256=bcd1642e06f0d16fc9e09ac6d49c3a7298b9789bcb58127302f934e437d60acf
   ffi (1.17.4-aarch64-linux-gnu) sha256=b208f06f91ffd8f5e1193da3cae3d2ccfc27fc36fba577baf698d26d91c080df
   ffi (1.17.4-aarch64-linux-musl) sha256=9286b7a615f2676245283aef0a0a3b475ae3aae2bb5448baace630bb77b91f39
@@ -1255,26 +1254,26 @@ CHECKSUMS
   graphlient (0.9.0) sha256=ee054585511c2f8fdd6276b6f4a8790ecebc36618beb9da7b262a03ab49fe595
   graphql (2.6.11) sha256=9a9cde910e805c4c08fdf8d22bf129e935affc9ca8b4f9b2ec26b4b63666b15d
   graphql-client (0.26.0) sha256=190b122707e0aa4937089229799ed4a6980092ef4cb9d8dc6042d07a85459cf1
-  guard (2.20.2) sha256=2d0574d35619669f2f71739a0313290810b9cf66b2263f5d97e815fcce598d4d
+  guard (2.21.0) sha256=60d815d294753d16a07fd70e57eb21f884a4aada51ddde05dbce9c2b71d246cd
   guard-compat (1.2.1) sha256=3ad21ab0070107f92edfd82610b5cdc2fb8e368851e72362ada9703443d646fe
   guard-rspec (4.7.3) sha256=a47ba03cbd1e3c71e6ae8645cea97e203098a248aede507461a43e906e2f75ca
-  hashdiff (1.2.1) sha256=9c079dbc513dfc8833ab59c0c2d8f230fa28499cc5efb4b8dd276cf931457cd1
-  hashie (5.2.0) sha256=357a22635195c2e3911fbbc3de9a7d528843d1f42ab0aae02171048f16332d72
+  hashdiff (1.3.0) sha256=0b6724b8f3fef3961acc09489b175698ce0b7fd22c9cc5aa559d280cc6b65649
+  hashie (6.0.0) sha256=0896391e9fc7a259bfe02abbb1a026b3e142e2f464e10255261d50a0eda18e3e
   highline (3.1.2) sha256=67cbd34d19f6ef11a7ee1d82ffab5d36dfd5b3be861f450fc1716c7125f4bb4a
   htmlentities (4.4.2) sha256=bbafbdf69f2eca9262be4efef7e43e6a1de54c95eb600f26984f71d2fe96c5c3
   http (6.0.4) sha256=3768f902489ea8309424f1881c668af8d3ca73675648a755dfe2cb0030d42d26
   http-cookie (1.1.6) sha256=ba4b82be64de61dc281243dac70e3c382c45142f20268ed9276a3670c93feaa9
   i18n (1.15.2) sha256=00f9eb62412fe593b2a65a97daa75300d37abb8f7202ec748e94b6d46a9dd1b5
   i18n-js (4.2.4) sha256=61390d372f8fa68c495c5907d577657e8cc3a7031f4945db1e91f935e1391355
-  i18n-tasks (1.1.2) sha256=4dcfba49e52a623f30661cb316cb80d84fbba5cb8c6d88ef5e02545fffa3637a
+  i18n-tasks (1.2.1) sha256=509b0061ecceeedbc0a28d1d9c0faecaf373982f5e087d2bc05d554fd3e26a07
   i18n_data (1.1.0) sha256=fb7ae43bd03ec4dc2e6e62e726aac05aa868c170ba1444c056e2ab0d872bb2ed
   image_processing (2.2.0) sha256=e0cb9892a4395ac2b7bb2fac5c6f5bc63361f2f18ed08773e21fce5b111c6974
-  io-console (0.9.4) sha256=a403304f32928ee85e56d457b4612ca43f2703b561a3258844992bd24085fbb1
-  irb (1.18.0) sha256=de9454a0703a54704b9811a5ef31a60c86949fbf4013fcf244fabc7c775248e3
+  io-console (0.9.5) sha256=83dd9bbf4c4680416629245b39cd4212eb5f4d9a4ea91804870c1f6b846414d5
+  irb (1.19.0) sha256=55ee56acbdd6c9fe06a2e6909f46a24e5c41f45f16906bab04e8049cf46f1d27
   jbuilder (2.15.1) sha256=2430bec28fb0cebacb5875b1009cf9d8bc3c303ccb810c4c8b062a4b51457637
   jmespath (1.6.2) sha256=238d774a58723d6c090494c8879b5e9918c19485f7e840f2c1c7532cf84ebcb1
-  job-iteration (1.17.0) sha256=e34c84dbe836cda6aecbd79a8ac72930f57df03afab10ee2feaec1c6e8ef796b
-  json (3.1.0) sha256=3ce7ccf8fde58960177a3a756c31f292a4c1e1dedee884547096a5b0604e3bd8
+  job-iteration (1.18.1) sha256=59094c6043cf145df4894a4f81065f5bbdc004a9edc102e9953d43bd03ef006c
+  json (2.21.2) sha256=1f1d3b7cf2b3ba1a69beca0bb6db13d5438b80bff3cd54cdaaa620b9b07c1c6a
   json-canonicalization (1.0.0) sha256=d4848a8cca7534455c6721f2d9fc9e5e9adca49486864a898810024f67d59446
   json-jwt (1.17.0) sha256=6ff99026b4c54281a9431179f76ceb81faa14772d710ef6169785199caadc4cc
   json-ld (3.3.2) sha256=b9531893bf5bdc01db428e96953845a23adb1097125ce918ae0f97c4a6e1ab27
@@ -1284,7 +1283,7 @@ CHECKSUMS
   kaminari-actionview (1.2.2) sha256=1330f6fc8b59a4a4ef6a549ff8a224797289ebf7a3a503e8c1652535287cc909
   kaminari-activerecord (1.2.2) sha256=0dd3a67bab356a356f36b3b7236bcb81cef313095365befe8e98057dd2472430
   kaminari-core (1.2.2) sha256=3bd26fec7370645af40ca73b9426a448d09b8a8ba7afa9ba3c3e0d39cdbb83ff
-  kramdown (2.5.2) sha256=1ba542204c66b6f9111ff00dcc26075b95b220b07f2905d8261740c82f7f02fa
+  kramdown (2.6.1) sha256=fbef3479b69c875aacb118dde77a40d6cc3a91e2c1d505a4c3f3f9e92d142641
   kramdown-parser-gfm (1.1.0) sha256=fb39745516427d2988543bf01fc4cf0ab1149476382393e0e9c48592f6581729
   language_server-protocol (3.17.0.6) sha256=5ef2c0c138f8267e1bc631d3328347d354f96724b0af22f2c79516120443b7f0
   launchy (3.1.1) sha256=72b847b5cc961589dde2c395af0108c86ff0119f42d4648d25b5440ebb10059e
@@ -1296,9 +1295,9 @@ CHECKSUMS
   llhttp (0.6.2) sha256=3c3c59aafb1e1594ab2f45293478f697458f5a91eb0f0db4b27f61a064024982
   locale (2.1.4) sha256=522f9973ef3eee64aac9bca06d21db2fba675fa3d2cf61d21f42d1ca18a9f780
   logger (1.7.0) sha256=196edec7cc44b66cfb40f9755ce11b392f21f7967696af15d274dde7edff0203
-  lograge (0.15.1) sha256=b8a6b3d45f15855f3b038ce01019317e783fa9ddf774eb20818c751438c5c761
+  lograge (0.16.0) sha256=32d5ed2352a356a765243cf37125a2f924f4c5b6363ee4e808a9ec0f84d06a91
   logstash-event (1.2.02) sha256=89a7dc60fac67070a5f60ba07409e541b09cb58906c391e90cb74b9f217467ae
-  loofah (2.25.2) sha256=2007f746959ac65552456e04b433e83deb22759ab38c838b4445c70e43425918
+  loofah (2.25.3) sha256=545f14eef0cc2a7de80df560530d593232b7c07e515c5c4e37532d9cb5b0185c
   lumberjack (1.4.2) sha256=40de5ae46321380c835031bcc1370f13bba304d29f2b5f5bb152061a5a191b95
   mail (2.9.1) sha256=06574eca475253d6c18145dd70af80d0eb970182d55053497c5f4d797ea160e8
   marcel (1.2.1) sha256=1678e9360e32f9eafa917c80029e2f6d10b2715c66a4b87b6d0da9b9cd1f859f
@@ -1308,42 +1307,41 @@ CHECKSUMS
   mini_magick (5.4.0) sha256=f120af581d9ed4ec52c57f35a67a605d112bb1d8f582d1415b147fda42d11d78
   mini_mime (1.1.5) sha256=8681b7e2e4215f2a159f9400b5816d85e9d8c6c6b491e96a12797e798f8bccef
   mini_portile2 (2.8.9) sha256=0cd7c7f824e010c072e33f68bc02d85a00aeb6fce05bb4819c03dfd3c140c289
-  minitest (6.0.6) sha256=153ea36d1d987a62942382b61075745042a2b3123b1cd48f4c3675af9cc7d6f1
+  minitest (6.1.0) sha256=ff373595aa8888631e8a5463986a76b3845346ae6d7fa46e139c1633d418076e
   mittsu (0.5.0) sha256=03855f4aa4dc35c6bd33e3df28ecad7b51c254ab5e9d4b4d862fb66543eb8c5f
-  mittsu-3mf (0.1.0) sha256=cdcfdef4172447ebae039f7b6bd95fd5cee20ad14bc6c9e7a4799a0b7ead6c48
   mittsu-mesh_analysis (0.1.0) sha256=13550c35e56bcd10cbe8284fe1b3cf3a43f7bb7133f47995e0c8a8b5d2a9cd50
-  msgpack (1.8.6) sha256=a148c24e7d9026a88baf78918f6b1c297569bb6cc0f87953f444f3069950d4e5
+  msgpack (1.8.7) sha256=dfefec761b5f9047e6e8d95d2c7f8af4b3725d984a01942adc533aa819a2df33
   multi_json (1.21.2) sha256=245531eaf54bdba57aba515ff08b4503505c5e09911daa89c5a561e2f85bea8e
   multipart-post (2.4.1) sha256=9872d03a8e552020ca096adadbf5e3cb1cd1cdd6acd3c161136b8a5737cdb4a8
   mutex_m (0.3.0) sha256=cfcb04ac16b69c4813777022fdceda24e9f798e48092a2b817eb4c0a782b0751
   mysql2 (0.5.6) sha256=70f447d45d6b3cc16b00f7dd30366f708a81b4093a35d026ff7135d778d8da33
   nanoid (2.0.1) sha256=7cef1d987da891b4ca3289c24799140fa519ce31f1663fad2fc7a91e814cb376
-  naturally (2.3.0) sha256=459923cf76c2e6613048301742363200c3c7e4904c324097d54a67401e179e01
+  naturally (2.4.0) sha256=1efb89b861a39dd8cf625c1ecfee739a201fdaf2b203bf7ce275205aa918924d
   nenv (0.3.0) sha256=d9de6d8fb7072228463bf61843159419c969edb34b3cef51832b516ae7972765
   net-http (0.9.1) sha256=25ba0b67c63e89df626ed8fac771d0ad24ad151a858af2cc8e6a716ca4336996
-  net-imap (0.6.7) sha256=b5c9573be975d856de252ee851871724da66aa2d449b2482d5690bd12bc23660
+  net-imap (0.6.8) sha256=eb30bb62227b64a3af6b518b04b2375113d69f68f15de59b0193b07d98acf6d9
   net-pop (0.1.2) sha256=848b4e982013c15b2f0382792268763b748cce91c9e91e36b0f27ed26420dff3
   net-protocol (0.4.0) sha256=f9f90c8c6f64794a45160bf422177a336db12809de3beeeaa26b88fcd2e8c853
   net-smtp (0.5.2) sha256=35103cc04d6b2d94632f9928ede07483c24b70b9c0db1f231fea43909b678f3c
   nio4r (2.7.5) sha256=6c90168e48fb5f8e768419c93abb94ba2b892a1d0602cb06eef16d8b7df1dca1
-  nokogiri (1.19.4) sha256=50c951611c92bca05c51411aef45f1cbc50f2821c4802758c5c6d34696533ab5
-  nokogiri (1.19.4-aarch64-linux-gnu) sha256=1269fb644a6de405057a53dd5c762b1209b43ca7424f839454d3dbc677c31a8f
-  nokogiri (1.19.4-aarch64-linux-musl) sha256=35c65b9ce72b3bb03207bdbe7067915019dc18c1b9b59139684bd6690fdd01af
-  nokogiri (1.19.4-arm64-darwin) sha256=a46db9853286e6597b36ebc6953817d15acf3a299583eb3f89fdc6f91dd63527
-  nokogiri (1.19.4-x64-mingw-ucrt) sha256=051da97b8eccfdb5444fed40246a35e10d7298b9efe759b4cd25455ea04c587e
-  nokogiri (1.19.4-x86_64-darwin) sha256=7fd17057d3e1f00e9954a74b3cd76595d3d4a5ef233b7ed9599047c204f70551
-  nokogiri (1.19.4-x86_64-linux-gnu) sha256=379fae440b28915e3f19d752ce2dcf8465ed2b2fbefd2a7ca0dd497bc981a06a
-  nokogiri (1.19.4-x86_64-linux-musl) sha256=17dfb7c1fa194ae02fbf7c51a7afc8d278045ab3fdacfd86f91d02d7b274470b
-  noticed (3.1.0) sha256=59ab222dc4b589a7da1d5583bb8f2022e905372e9ded211ddf889811c9693f2e
+  nokogiri (1.19.7) sha256=abe94507c54cb18f872777b16bdca4aad32b1abdc4c52fe843f1c80fbdf992b8
+  nokogiri (1.19.7-aarch64-linux-gnu) sha256=8f5e15d299602456406e1f03a9f3456cceb33a0722811e818d2ee2214eb4c84a
+  nokogiri (1.19.7-aarch64-linux-musl) sha256=efe0c3602e6e54521bc21c681930ce5568e2d11203de17400710b2b3ca2e4cb4
+  nokogiri (1.19.7-arm64-darwin) sha256=f27d7f25f4873fbc3aa35a2cc2fb680c98555fec1925348da439d0869d541142
+  nokogiri (1.19.7-x64-mingw-ucrt) sha256=9ab6ea96ab479a5ff391196de73b5abf660926ea7e4c57cb1f35adf754f1d066
+  nokogiri (1.19.7-x86_64-darwin) sha256=508e81e8c5f84aaa240dce981bf1c43faae60808726f0ce7024ee92effc5cafe
+  nokogiri (1.19.7-x86_64-linux-gnu) sha256=25865ccb462f714e712fdf8906fde07849cb6704a808e3d629d75baa5af5dd3b
+  nokogiri (1.19.7-x86_64-linux-musl) sha256=464d1f3dfb0d53cf54c0c6a7e23e8e91cf68ec3cafc2b27dc4a7682f2d9bf546
+  noticed (3.1.1) sha256=da82247aa890d1098f46da6e76a725e6210024b1cb7a6eef7b9aa8999a301123
   notiffany (0.1.3) sha256=d37669605b7f8dcb04e004e6373e2a780b98c776f8eb503ac9578557d7808738
-  omniauth (2.3.1) sha256=bb47bfcd5614b00cd89de4b45b0687123d09143dfeb5dbaf1bb57ff190bc2d2e
+  omniauth (2.4.2) sha256=c2c94fa578de19a4eb90150c96cd80c316ceb6e067d4fd1c7921048dcc882a65
   omniauth_openid_connect (0.8.0) sha256=1f2f3890386e2a742221cee0d2e903b78d874e6fab9ea3bfa31c1462f4793d25
   openid_connect (2.3.0) sha256=0dbb9cefeb11e0a65e706349266355bbbb060382ae138fc9e199ab1aa622744c
   orm_adapter (0.5.0) sha256=aa5d0be5d540cbb46d3a93e88061f4ece6a25f6e97d6a47122beb84fe595e9b9
   ostruct (0.6.3) sha256=95a2ed4a4bd1d190784e666b47b2d3f078e4a9efda2fccf18f84ddc6538ed912
-  pagy (43.8.1) sha256=8f136a4bded93b04c87bc385e8be24c8b5adbaab1c0fac1c4c0c63eddae9c2ff
+  pagy (43.8.5) sha256=ac428e2345af0456170c78a384be3208926f1bee2ebe667eaa3f15047eb94fe7
   parallel (2.3.0) sha256=f75a3e904101ce6a1ccb6b8dc800cbafd42166d83330192438dcf29395167a6f
-  parser (3.3.13.0) sha256=e02f9b63c2fe05b0c68f692ba4df89b3cb113b663964f75d988fbebfd6c3deca
+  parser (3.3.14.0) sha256=62f8f76af7b919425ee2d811880e9dcb8011ab40bfd59970dfb583141697e58f
   pg (1.7.0) sha256=f7b536501284e883d4c9ef86dbde0313063e4aaafc23575b0017b0d572a26afb
   pg (1.7.0-aarch64-linux) sha256=101dd3a261000eb64b03ff41a5890674b735b626dbdce88652969b59fb0b1157
   pg (1.7.0-aarch64-linux-musl) sha256=5ca4d4619a1a39fb22de47350130956ece69cf0512858ee68dca926e46f65e4a
@@ -1354,36 +1352,37 @@ CHECKSUMS
   pg (1.7.0-x86_64-linux-musl) sha256=0c9bc93b6e0aca2a5b07daef00b7ec4f9882bfe21ef3872b4371f8ecffe1f1e1
   pg_query (6.2.5) sha256=2117d4228c3c1359afca62fddba6ce5d8c56bf5e0eff148e2f2bf5292bcd676d
   pghero (4.1.0) sha256=e8000515afa825171c27648a1deae267864e054348efe2720d9186c2d2dac3de
-  phlex (2.4.1) sha256=e596717fbfe38b5271840266758779ebe75092e02629f0c170287e6290a70b12
+  phlex (2.4.2) sha256=383b7082a84a0cb88efb672c53985567535237a35f1e047ccab564b3b8e8e206
   phlex-rails (2.4.0) sha256=2bcddbd488681acb25753bab1887d3ac150e644244ff8ba307f2171a4d0195f5
   polyglot (0.3.5) sha256=59d66ef5e3c166431c39cb8b7c1d02af419051352f27912f6a43981b3def16af
   pp (0.6.4) sha256=dfcb0fce700c41456265922884f9fe195d7fbb0674a3578e6c0f69588e82b570
-  prettyprint (0.2.0) sha256=2bc9e15581a94742064a3cc8b0fb9d45aae3d03a1baa6ef80922627a0766f193
+  prettyprint (0.2.1) sha256=d555d57ea6d7cf001d4774b693546a6bd88bec1e778ddffb5c60b68ceec4b7d4
   prime (0.1.4) sha256=4d755ebf7c2994a6f3a3fee0d072063be3fff2d4042ebff6cd5eebd4747a225e
   prism (1.9.0) sha256=7b530c6a9f92c24300014919c9dcbc055bf4cdf51ec30aed099b06cd6674ef85
-  pry (0.16.0) sha256=d76c69065698ed1f85e717bd33d7942c38a50868f6b0673c636192b3d1b6054e
+  private_address_check (0.8.0) sha256=bca6c3e66286955576f69f3e0a12c66dbd1b030d09ef8ee386c4636af6e3b436
+  pry (0.16.1) sha256=d92d82c86e7f2dc34beec6d2892d5cf5ea517eea22eed3ceabb38ee62a98accc
   public_suffix (7.0.5) sha256=1a8bb08f1bbea19228d3bed6e5ed908d1cb4f7c2726d18bd9cadf60bc676f623
-  puma (8.0.2) sha256=c8ed871dfbbe66448ea9ffd46692342d9804d4071522b52b5331b7b6e7b686fb
+  puma (8.1.2) sha256=3a6d9a34c9a4d0175eabd11b703939b5d43ebe08bc2534ac7dfd4df33a6ceedc
   pundit (2.5.2) sha256=e374152baa24f90b630428293faf4b4c5468fc3cc010165f7d8fcb44ce108bbd
   raabro (1.4.0) sha256=d4fa9ff5172391edb92b242eed8be802d1934b1464061ae5e70d80962c5da882
   racc (1.8.1) sha256=4a7f6929691dbec8b5209a0b373bc2614882b55fc5d2e447a21aaa691303d62f
-  rack (3.2.7) sha256=93e13e1c24f93556671d85d2d79fa228c3485815c50d7e2f265b5330c6528fb7
+  rack (3.2.9) sha256=8235c1d08f0c461bedcff4413bbeba888173e5b09e1332ae951c98f0ee460dcc
   rack-contrib (2.5.0) sha256=51bd2ce82b8a3270f9173130c4cdaea72aab8b03dce8cd6af1c4344d84a32d02
   rack-cors (3.0.0) sha256=7b95be61db39606906b61b83bd7203fa802b0ceaaad8fcb2fef39e097bf53f68
   rack-oauth2 (2.2.1) sha256=c73aa87c508043e2258f02b4fb110cacba9b37d2ccf884e22487d014a120d1a5
-  rack-protection (4.2.1) sha256=cf6e2842df8c55f5e4d1a4be015e603e19e9bc3a7178bae58949ccbb58558bac
+  rack-protection (4.2.2) sha256=0e75764dae462c4041544452ce568bb1f1ced556b791cd32ac479d0781065a99
   rack-proxy (0.8.3) sha256=1e446a37be6d9c59647e710d2df7d23e3b0b4e1b982dab4f188a0354aa1fff0b
   rack-session (2.1.2) sha256=595434f8c0c3473ae7d7ac56ecda6cc6dfd9d37c0b2b5255330aa1576967ffe8
-  rack-test (2.2.0) sha256=005a36692c306ac0b4a9350355ee080fd09ddef1148a5f8b2ac636c720f5c463
+  rack-test (2.3.0) sha256=b118d177cc002c572fc1b6fd8d19c9ed5881a36e8d6f689f9e618f9f861241e8
   rackup (2.3.1) sha256=6c79c26753778e90983761d677a48937ee3192b3ffef6bc963c0950f94688868
-  rails (8.1.4) sha256=5f3ecdf9a2a3b79b2e31b8fee3b64a00f7284d76e5631f87d0e58e665911a33b
+  rails (8.1.4.1) sha256=365c3a0ad2713bd6e60628e5e826622d4ca8dee60b5a7e560e9b20844e9650bc
   rails-controller-testing (1.0.5) sha256=741448db59366073e86fc965ba403f881c636b79a2c39a48d0486f2607182e94
   rails-dom-testing (2.3.0) sha256=8acc7953a7b911ca44588bf08737bc16719f431a1cc3091a292bca7317925c1d
-  rails-html-sanitizer (1.7.1) sha256=e797a7c9b01e567307e317c576b49ab4168017e63eea4dba9ce3cb587e2f22c2
+  rails-html-sanitizer (1.7.2) sha256=a21ef45b7a6639fc8e2282473c547514cb86ae271616162a946bf89148fa2424
   rails-i18n (8.0.1) sha256=15303195450bdac9a80636cf14c7e5ada2f43907cc60fcd19bbb3f81ab45be0d
   rails-settings-cached (2.10.0) sha256=22fcf0b0d645f20139f55fb07410e621370208c0c8f51de992566f3700301793
   rails_performance (1.6.0) sha256=712029a95c051ba98da362da98307a855bbf37f458e3cf186425bfea1ee37c48
-  railties (8.1.4) sha256=b5e7a8e8984e33114d68af62227971960aae1e6c02bd7c9d826ffad97fff583c
+  railties (8.1.4.1) sha256=ff2ef4b5a62cbc89811f88be11c776e2ed71b14dd012eae6a494d37994aa9782
   rainbow (3.1.1) sha256=039491aa3a89f42efa1d6dec2fc4e62ede96eb6acd95e52f1ad581182b79bc6a
   rake (13.4.2) sha256=cb825b2bd5f1f8e91ca37bddb4b9aaf345551b4731da62949be002fa89283701
   rb-fsevent (0.11.2) sha256=43900b972e7301d6570f64b850a5aa67833ee7d87b458ee92805d56b7318aefe
@@ -1397,27 +1396,27 @@ CHECKSUMS
   redis-namespace (1.11.0) sha256=e91a1aa2b2d888b6dea1d4ab8d39e1ae6fac3426161feb9d91dd5cca598a2239
   redlock (2.0.6) sha256=de262f7d7c78112435b6b356766b7733e05c452f25cf66c23b0eec1dc2893dde
   refract (1.1.0) sha256=ee3b9627e39f7692831101e2fedd73e0d09a592ff5d5c05f171d14211fc7a9c7
-  regexp_parser (2.13.1) sha256=5aedb6b7c35688f51e86eef17a15374dfd287c83f4ca644b2c5f3ec50a33b44b
+  regexp_parser (2.13.3) sha256=c9833eb62afc9706ebdc61b2b41226c0ae3b45a2783f80174cffcf126453db27
   reline (0.7.0) sha256=5b012d8e55dbf9d450f12bde2cf7d15ff546ae80b3f8f3b30e570d431815583d
   request_store (1.7.0) sha256=e1b75d5346a315f452242a68c937ef8e48b215b9453a77a6c0acdca2934c88cb
   responders (3.2.1) sha256=c2772970cbda654c0e772d852e5a851e82cd8e96f5fa958650861ba75b8ffa84
-  reverse_markdown (3.0.2) sha256=818ebb92ce39dbb1a291690dd1ec9a6d62530d4725296b17e9c8f668f9a5b8af
+  reverse_markdown (3.1.0) sha256=7fc569f3708a90ca3d6661e419d9d1233d57eef5a5b59eb1347c24e6a6b988a4
   rexml (3.4.4) sha256=19e0a2c3425dfbf2d4fc1189747bdb2f849b6c5e74180401b15734bc97b5d142
   roda (3.107.0) sha256=bf40c7a0f1fcd037ec10589a1dc98fc52ced1aece803670194ec7af0f0c77c06
   rolify (6.0.1) sha256=fe45fbf70c4033ccada6f9ccc02b946eeaad044ea5d3e38546ae408d3adeb5b6
   rouge (5.1.0) sha256=b77c632842ab7f5147940212f0345808cccfbce864fd5b631d7d12a35ac85452
   rspec (3.13.2) sha256=206284a08ad798e61f86d7ca3e376718d52c0bc944626b2349266f239f820587
-  rspec-core (3.13.6) sha256=a8823c6411667b60a8bca135364351dda34cd55e44ff94c4be4633b37d828b2d
-  rspec-expectations (3.13.5) sha256=33a4d3a1d95060aea4c94e9f237030a8f9eae5615e9bd85718fe3a09e4b58836
-  rspec-mocks (3.13.8) sha256=086ad3d3d17533f4237643de0b5c42f04b66348c28bf6b9c2d3f4a3b01af1d47
-  rspec-rails (8.0.4) sha256=06235692fc0892683d3d34977e081db867434b3a24ae0dd0c6f3516bad4e22df
-  rspec-support (3.13.7) sha256=0640e5570872aafefd79867901deeeeb40b0c9875a36b983d85f54fb7381c47c
+  rspec-core (3.13.7) sha256=c64ff16d9788119805cbc6a3f4b6d87cc22417c2d25976a3330de136896b5469
+  rspec-expectations (3.13.6) sha256=bf538ca6d367ff5b0d85a87fdb5c0c6038f2cd1308a0eeba07476caa02d22f35
+  rspec-mocks (3.13.9) sha256=ea5c7ff3054a6098ca6039aacef80aec69d5a8a3ef80be8fc88337359b672a30
+  rspec-rails (8.1.0) sha256=5e6c6a4e7f7d644b56e412d410824f6480c1e5a9c61b8448998236b4a4dbf3be
+  rspec-support (3.13.8) sha256=e4160030309b7e3e9d9863dfe720a35dfcc577162f5402cd68fc8c5258a0ffd6
   rswag (2.17.0) sha256=aba267bd205f0f4f8db53277182897f125890338731971641add050f7911414c
   rswag-api (2.17.0) sha256=728b336b65168ab8ab6024b0e5d267b485c22ccdeb9dfbfb6ec3bac423545a13
   rswag-specs (2.17.0) sha256=a3b2bdf6df89f8741fe4a4ee47ceb1e77dc13e1c96bbe07352117d6e61afa9e3
   rswag-ui (2.17.0) sha256=5f707b9b5e8171ddf9f519f6e401e79e419bd1d07387508603e76124f2443212
   rubocop (1.91.0) sha256=9c82b7bf391c5d7e3798c5b9996e22a1fe3bd7468e351dfdeb96140c058296d0
-  rubocop-ast (1.50.0) sha256=b9ca88300da0803ee222ad20cdb30494c0a784eed06fdc35d254b06d662788db
+  rubocop-ast (1.51.0) sha256=0ec311e36b191b3872d909078a35274e962ae97dbce64be6812d145ca59acfcb
   rubocop-capybara (3.1.0) sha256=1712900b04178272b643f7bffa385f7b1d157c4f83a0ad502ae10690e18f5096
   rubocop-factory_bot (2.28.0) sha256=4b17fc02124444173317e131759d195b0d762844a71a29fe8139c1105d92f0cb
   rubocop-i18n (3.3.0) sha256=6cd5977aeac9eb9e34962c0d2bd8e0225a4b43117d21b7e315dc56500c38a96b
@@ -1426,13 +1425,13 @@ CHECKSUMS
   rubocop-rails (2.34.3) sha256=10d37989024865ecda8199f311f3faca990143fbac967de943f88aca11eb9ad2
   rubocop-rspec (3.10.2) sha256=0b3e2ecc592cd10ecbf0095bb58d1e357905276e069643523cc19eb7495f65e2
   rubocop-rspec_rails (2.33.0) sha256=669e0a7a9a5fca6d6ccaf853ac65b5b8bdfde3519f604616f2c5278cbf565689
-  rubocop-yard (1.3.0) sha256=29bc44274e0b10d7db60655e84089328c0aceadd246d24f8e963c67949a60269
+  rubocop-yard (1.4.0) sha256=0573bc6b007b3b96db3685f3fed7602ca1c8331c1ac5b784e6b086b97b4564ef
   ruby-progressbar (1.13.0) sha256=80fc9c47a9b640d6834e0dc7b3c94c9df37f08cb072b7761e4a71e22cff29b33
-  rubyzip (2.4.1) sha256=8577c88edc1fde8935eb91064c5cb1aef9ad5494b940cf19c775ee833e075615
+  rubyzip (3.7.0) sha256=65c19294da75297a939006f3516deacc33185fbd721ff1954f7a231db6d3e121
   scoped_search (5.0.0) sha256=eb797af7bb9e51d1e6256b5d2b88214fb4ec9277b298939831697352dc12aeb2
-  scout_apm (6.3.2) sha256=9896811266128e07e63657a814179b9a5663111bc784528961a07485965a3656
+  scout_apm (6.4.0) sha256=dcdeb057bca2a64fcf5534296859368276655e089d8a7850a98995b00a31d7bc
   securerandom (0.4.1) sha256=cc5193d414a4341b6e225f0cb4446aceca8e50d5e1888743fac16987638ea0b1
-  selenium-webdriver (4.52.0) sha256=5d45ba100ea8b57f5a8c25979a636d48b4c60c39973478930d78e884bdeecd2d
+  selenium-webdriver (4.53.0) sha256=211aa56ca366de20abf2af22f8f7742c5389ab834ab0d97de5e2bcb5f44f418d
   shellany (0.0.1) sha256=0e127a9132698766d7e752e82cdac8250b6adbd09e6c0a7fbbb6f61964fedee7
   shrine (3.10.2) sha256=c41f392ee55609575e0fd4634fdb6a144aa37b29db6c6cd90e9bf92ae117e6aa
   shrine-tus (3.0.0) sha256=932344c54569eb260d9533edeb0cbb72cdfd5955d0ec861ea08dda024c6f486d
@@ -1494,7 +1493,7 @@ CHECKSUMS
   warning (1.6.0) sha256=a49cdfae19fb77d19afff2efbe45f8ab759e9cd25b4e4ce2c79dbaf46bdb6c9e
   web-console (4.3.0) sha256=e13b71301cdfc2093f155b5aa3a622db80b4672d1f2f713119cc7ec7ac6a6da4
   webfinger (2.1.3) sha256=567a52bde77fb38ca6b67e55db755f988766ec4651c1d24916a65aa70540695c
-  webmock (3.34.0) sha256=72eed29dc8c00148d592acaedaaa6b869e2e397de57dfc8602b84aa834f46b33
+  webmock (3.36.0) sha256=1b9a5704f23ca67e6eab34edb1a019447a1a02c9a8401f473702ea19c5752000
   websocket (1.2.11) sha256=b7e7a74e2410b5e85c25858b26b3322f29161e300935f70a0e0d3c35e0462737
   websocket-driver (0.8.2) sha256=97c556b019bf3410b4961002ac501621e9322d3f8a7bc02161a09301cc4c4146
   websocket-extensions (0.1.5) sha256=1c6ba63092cda343eb53fc657110c71c754c56484aad42578495227d717a8241
@@ -1511,7 +1510,7 @@ CHECKSUMS
   zxcvbn (0.1.10) sha256=46e49a7cadcaab543b0073715341607ed99ffcacfc96d6f883bf1bfefaf0aaa5
 
 RUBY VERSION
-   ruby 3.4.12
+   ruby 3.4.13
 
 BUNDLED WITH
    2.7.2
diff --git a/pkgs/by-name/ma/manyfold/gemset.nix b/pkgs/by-name/ma/manyfold/gemset.nix
index a9eb27e8210c..0a9df3cf959b 100644
--- a/pkgs/by-name/ma/manyfold/gemset.nix
+++ b/pkgs/by-name/ma/manyfold/gemset.nix
@@ -22,10 +22,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "04bzm9z05dllly0yy6jpgkmd0vmdqpc2lxvdr76irq31r3w75kfg";
+      sha256 = "1z67s63cwr400z6rcrlxdq5scyjac9b2mwz9154fjwvr57vp0xh0";
       type = "gem";
     };
-    version = "8.1.4";
+    version = "8.1.4.1";
   };
   actionmailbox = {
     dependencies = [
@@ -40,10 +40,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1sq679wp7f18bc88svhfdbjn8kv3ia5sfglgap773dpbfzjjaicw";
+      sha256 = "0y4g3bp6dk416j4kq9lbzhlc2j0yq8bpk2z3p0qkwfmz8bc3vd0q";
       type = "gem";
     };
-    version = "8.1.4";
+    version = "8.1.4.1";
   };
   actionmailer = {
     dependencies = [
@@ -58,10 +58,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14zhp9s8cmb7scmhxmanir7syrljcdik6792iyinxr1afvb9abgq";
+      sha256 = "0rnhk9r93jyc5lrsrkpfgcprmkpd6h33b5qyfpb8vr24yznivdx7";
       type = "gem";
     };
-    version = "8.1.4";
+    version = "8.1.4.1";
   };
   actionpack = {
     dependencies = [
@@ -84,10 +84,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "190fwdv8rx9ixr9y020szwr5nzpsh141iz768mv5l6dya7696m14";
+      sha256 = "0jybf0v6vw571dpybzva6r72cbiyxchgzqdx742yylr6pmy2wvwc";
       type = "gem";
     };
-    version = "8.1.4";
+    version = "8.1.4.1";
   };
   actiontext = {
     dependencies = [
@@ -103,10 +103,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0i7nvd06ydm5x4h0pch1m9ifrqd82dqb363xzh8zjsnslyz9kvik";
+      sha256 = "1niq5kk32ks2fn8kzvrm3r5xdkg6zan96ry6rsznnavfq4fn2ngv";
       type = "gem";
     };
-    version = "8.1.4";
+    version = "8.1.4.1";
   };
   actionview = {
     dependencies = [
@@ -125,10 +125,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xk0487vhlkklcfcj973nnxgsryb7d12ncl8sax9m5jdgk8fzwgg";
+      sha256 = "0azicca8i0l1rflz25vwzmaflvxyzkrjr2zyzigikh6hz2f4snyj";
       type = "gem";
     };
-    version = "8.1.4";
+    version = "8.1.4.1";
   };
   activejob = {
     dependencies = [
@@ -139,10 +139,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16a0h9wc6nmf7k3wiq7fhi42l83g6kwgxv4vy3swiiacipnv5maf";
+      sha256 = "0ab2yd79h5xac0zmyzr3lvawl9v5kdghqjhkgxgns0d13qqwki42";
       type = "gem";
     };
-    version = "8.1.4";
+    version = "8.1.4.1";
   };
   activejob-status = {
     dependencies = [
@@ -184,10 +184,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1s50ww57lm2qysr2vryfvj1xll7pp09dnmv1y2jql4dx4z0hc2cs";
+      sha256 = "019806vxvjp20h7k7ngp8g0cafp67pi4p7kq5n5wkyvjac8ayg06";
       type = "gem";
     };
-    version = "8.1.4";
+    version = "8.1.4.1";
   };
   activerecord = {
     dependencies = [
@@ -205,10 +205,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0kxh03zk69y5nrvpky5a068kmh7a2a9r1akzplqr4v14gzm5fj9v";
+      sha256 = "11vywsy6rgih4w1annn784bjg7gnmz3l4pc3gy9i1lmml2f5jrdx";
       type = "gem";
     };
-    version = "8.1.4";
+    version = "8.1.4.1";
   };
   activerecord-nulldb-adapter = {
     dependencies = [ "activerecord" ];
@@ -233,10 +233,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1a67hni2l39ig4i91k7laqmzh9xngj3prd9jnghfaqzfr4z6z5gl";
+      sha256 = "0rjwy1wfs9ifg34qbhxjl1jyfw31rjm8kh52h0x7511m9w8jykhg";
       type = "gem";
     };
-    version = "8.1.4";
+    version = "8.1.4.1";
   };
   activesupport = {
     dependencies = [
@@ -264,10 +264,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1pw09rmd9f9x0i0ai11ajcf6c7xvi48pn8sbjf8q7z648gzd67c9";
+      sha256 = "1mvy0408pvfs4wx9qvsa7jgaw6l9d0zwg2nvzjhqap563hs4zb0n";
       type = "gem";
     };
-    version = "8.1.4";
+    version = "8.1.4.1";
   };
   acts-as-taggable-on = {
     dependencies = [
@@ -304,10 +304,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1by7h2lwziiblizpd5yx87jsq8ppdhzvwf08ga34wzqgcv1nmpvz";
+      sha256 = "0qnyv445xndwiks86azzq22pih1b3nlx5q6nbbb1vw5d070bj4sy";
       type = "gem";
     };
-    version = "2.9.0";
+    version = "2.10.0";
   };
   aes_key_wrap = {
     groups = [ "default" ];
@@ -393,10 +393,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0929cs11gfnwc4h2bwr749imk6pzjvk5z7vbdqrdfxg8zyj8gk73";
+      sha256 = "14vgg9hbmsqqsvxvhq8lzsam0pzfwhgbyay0wwbl661z9nq8npfy";
       type = "gem";
     };
-    version = "1.1300.0";
+    version = "1.1311.0";
   };
   aws-sdk-core = {
     dependencies = [
@@ -413,10 +413,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bc9r01v8whydy1vpqakad40qnw7l6zvs3v4n0cvmrdkv1p3jvcv";
+      sha256 = "03arjw4za7fpixsdcxibxkc2hipggip95mdkddss0pl6hmiipk6y";
       type = "gem";
     };
-    version = "3.263.0";
+    version = "3.272.0";
   };
   aws-sdk-kms = {
     dependencies = [
@@ -427,10 +427,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0zdkx25kzpspjrihvvijkdb73bfq0kmz4wk07lrs3yk2p58dmd5k";
+      sha256 = "0lw8ypfa5jh0pdqb6hgxnraybfp81ky6h2s8s25s5y9llky8dgnx";
       type = "gem";
     };
-    version = "1.138.0";
+    version = "1.145.0";
   };
   aws-sdk-s3 = {
     dependencies = [
@@ -442,10 +442,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "148iw6l23nc0b5nmnwj637d57pynl40bv5zkhmpxc90i86jrd2hy";
+      sha256 = "0fpqv9g3xjpgi2zx35nm8p1s7jc5hr6a8qraya5wxcpzmxwcws7n";
       type = "gem";
     };
-    version = "1.237.0";
+    version = "1.245.1";
   };
   aws-sigv4 = {
     dependencies = [ "aws-eventstream" ];
@@ -573,10 +573,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qk4l833mslv3bnazhj8mi1yf9gawbxnzmf14y337shkiw7xjnsv";
+      sha256 = "1drb6a74qfzdilyjfx6vhcmps4mj15h14zmw4k9y7xbbvbf4kmzh";
       type = "gem";
     };
-    version = "1.26.1";
+    version = "1.26.2";
   };
   brakeman = {
     dependencies = [ "racc" ];
@@ -584,10 +584,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "01vyq7yn1g5psz4fm67y4l25sv3yi97scjf89cpq89a99qhybafg";
+      sha256 = "12j19z6yq4acga7g1qn4ih2bbx8zw5aj6b92f40r3ghiz5gd4f50";
       type = "gem";
     };
-    version = "8.1.0";
+    version = "8.1.1";
   };
   browser = {
     groups = [
@@ -811,10 +811,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "02ifws3c4x7b54fv17sm4cca18d2pfw1saxpdji2lbd1f6xgbzrk";
+      sha256 = "0pnbi727fxfsaxzyjafzyx08w0pgw3fs5s067rsrd4q3w0zfxy70";
       type = "gem";
     };
-    version = "3.0.2";
+    version = "3.0.3";
   };
   content_disposition = {
     groups = [ "default" ];
@@ -932,10 +932,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1h0db8r2v5llxdbzkzyllkfniqw9gm092qn7cbaib73v9lw0c3bm";
+      sha256 = "105m4y6iwannk0vmn43px6rh8mlczp1bispq6hsxksr49rf99b0q";
       type = "gem";
     };
-    version = "3.5.1";
+    version = "3.6.0";
   };
   devise = {
     dependencies = [
@@ -1272,6 +1272,7 @@
       "faraday"
       "faraday-follow_redirects"
       "jbuilder"
+      "json"
       "json-ld"
       "json-ld-preloaded"
       "kaminari"
@@ -1284,10 +1285,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "144wm3adi96xjjcsn9fs7rnfxjrykw4rhfgh3l88ljbjirj8rz02";
+      sha256 = "1wm96w9dhh38nq6525r8npb4h6zn4kasjhqqycnb51nwih7mdisp";
       type = "gem";
     };
-    version = "0.10.0";
+    version = "0.11.2";
   };
   fedipub-moderation = {
     dependencies = [
@@ -1299,10 +1300,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zalg2q8h077vgmwvs55kll7pfcbisry5vqp14p4xbc1mxl58css";
+      sha256 = "1l5wnhgfarc2xld99prz1s82s0b7af549fmk1x81qb1nkda90y3w";
       type = "gem";
     };
-    version = "0.5.0";
+    version = "0.6.0";
   };
   ffi = {
     groups = [
@@ -1535,10 +1536,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0kcdb77gq5g8jxfky9mjcv7vj408549h76kkf4pryrhrav9p819d";
+      sha256 = "1ka6s9qjp76fvc2xxpaivama917q47mmf3npgyh1cgbmjk91bn30";
       type = "gem";
     };
-    version = "2.20.2";
+    version = "2.21.0";
   };
   guard-compat = {
     groups = [
@@ -1580,10 +1581,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lbw8lqzjv17vnwb9vy5ki4jiyihybcc5h2rmcrqiz1xa6y9s1ww";
+      sha256 = "0jannv30qa4xanmcb71cs9zhpklqaqbrnj09rhd9dwzyyfw28rqb";
       type = "gem";
     };
-    version = "1.2.1";
+    version = "1.3.0";
   };
   hashie = {
     dependencies = [ "logger" ];
@@ -1591,10 +1592,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0wid6cb8y13i47hamc1ayk8l722jgnddxhxv3y8y7hlma5ij4yim";
+      sha256 = "0glfl7ns0l0x4rah5qb4yki45qdk4shb3fraw2zmk8n7kwg3k5h8";
       type = "gem";
     };
-    version = "5.2.0";
+    version = "6.0.0";
   };
   highline = {
     dependencies = [ "reline" ];
@@ -1699,10 +1700,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0yk3lgzmym02bvpqhvccrfjvnkyqh35idcqwcqq3yqiawm4vmksd";
+      sha256 = "01vawb9lymaxq0mps22y5yc77wyamq7rq7cdlb0dpvnfxihh16sh";
       type = "gem";
     };
-    version = "1.1.2";
+    version = "1.2.1";
   };
   i18n_data = {
     dependencies = [ "simple_po_parser" ];
@@ -1742,10 +1743,10 @@
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cgvhm0d4awr8j42b8v1nl1jfgx45ihv8mylargfi3lj697k00x4";
+      sha256 = "1m8lcj26n7qchw21iaafk96mzsqj8b6kjnr455k430269jzrppc3";
       type = "gem";
     };
-    version = "0.9.4";
+    version = "0.9.5";
   };
   irb = {
     dependencies = [
@@ -1763,10 +1764,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qs8a9vprg7s8krgq4s0pygr91hclqqyz98ik15p0m1sf2h5956y";
+      sha256 = "09qxdzs9q1780jmnp40nbzs42p2fl939z476l83gxjfnpnn5dvjm";
       type = "gem";
     };
-    version = "1.18.0";
+    version = "1.19.0";
   };
   jbuilder = {
     dependencies = [
@@ -1798,10 +1799,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0svrxzlcdhdfzvi0xcgs7bq7vx9h573qm6nprfpadk9nx3dq8k73";
+      sha256 = "0v00xw1vshrxjplh5hgdm42c1gavbw382ksai7s5s56g8dh4q2ar";
       type = "gem";
     };
-    version = "1.17.0";
+    version = "1.18.1";
   };
   json = {
     groups = [
@@ -1815,10 +1816,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1n1v9rhb19cnf1a89s6yvvhw394jy8qnqx9sg8bn12g5zpwcrrrw";
+      sha256 = "0shwgjqbj856mb6m9kgkpy08nhym2gdvc2yaprlimfmky9y3n78z";
       type = "gem";
     };
-    version = "3.1.0";
+    version = "2.21.2";
   };
   json-canonicalization = {
     groups = [ "default" ];
@@ -1955,10 +1956,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yh2gwpwhh0p4vc0aabzn0hb55av0wkcq3gh3w8zkdk69hh4598v";
+      sha256 = "0h962hnykygkqfj0bmf1wa8kmk6n81xfgp8qn6n5m1wwnrwk9vzv";
       type = "gem";
     };
-    version = "2.5.2";
+    version = "2.6.1";
   };
   kramdown-parser-gfm = {
     dependencies = [ "kramdown" ];
@@ -2126,10 +2127,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qf7qlw18xcch4hfnx7pvnlkyy3y64ci1q4c0cxmz18mbzab79mq";
+      sha256 = "14bas220zv5913lf8ginnv2z897rl8jp3wrw4ijsfmm3a8iyvm9j";
       type = "gem";
     };
-    version = "0.15.1";
+    version = "0.16.0";
   };
   logstash-event = {
     groups = [ "default" ];
@@ -2155,10 +2156,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "062r891hxis58j5q735kk9sj5srxx0rv813f8m95bilsjm3gf1r0";
+      sha256 = "0p0qn2srqbak6x75qp2igv0bfcijb46m6q7m1pl7sancy3p18psl";
       type = "gem";
     };
-    version = "2.25.2";
+    version = "2.25.3";
   };
   lumberjack = {
     groups = [
@@ -2296,10 +2297,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wfnqyfayx9n9j7x871v2ars4hjhfisi1dl24fa64ylq3mns6ghm";
+      sha256 = "0vh733a365lw2dpa8zvdmr35715kfrm9hqsli8g67248maakadzz";
       type = "gem";
     };
-    version = "6.0.6";
+    version = "6.1.0";
   };
   mittsu = {
     dependencies = [ "chunky_png" ];
@@ -2312,21 +2313,6 @@
     };
     version = "0.5.0";
   };
-  mittsu-3mf = {
-    dependencies = [
-      "builder"
-      "mittsu"
-      "rubyzip"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0j3cmmz0p6krlkkwkijbs45f5knmbzcnnywz0fpfnir42zsdxkyd";
-      type = "gem";
-    };
-    version = "0.1.0";
-  };
   mittsu-mesh_analysis = {
     dependencies = [ "mittsu" ];
     groups = [ "default" ];
@@ -2343,10 +2329,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rfla2chdws4yi9pky60djxnjx993imqz4bqmy5sh9lhgm7c4j51";
+      sha256 = "0cyzl8cshfjkvhm980aak1fp5czli9zjqpfrx3k4g42z3dvfrvyz";
       type = "gem";
     };
-    version = "1.8.6";
+    version = "1.8.7";
   };
   multi_json = {
     groups = [ "default" ];
@@ -2403,10 +2389,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "00cy2wg40rsasnbl0cjcj3jcghq068v445rh90q63rn2fv7j76a5";
+      sha256 = "0kcj32lml83mw9yby0xjybd1y84sfgpcy7jwcb7xi7d3c6w8kyqy";
       type = "gem";
     };
-    version = "2.3.0";
+    version = "2.4.0";
   };
   nenv = {
     groups = [
@@ -2442,10 +2428,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0q1nq8mx22v9sn1296s45nm6dni42y3m3s1f4pg5dn3mx4xmgjdm";
+      sha256 = "1ngnmjc7vc4k06dyapgid2gxc4si6yr092sidfps6r3v49ibnc7b";
       type = "gem";
     };
-    version = "0.6.7";
+    version = "0.6.8";
   };
   net-pop = {
     dependencies = [ "net-protocol" ];
@@ -2504,10 +2490,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1d9safb4dly6qmc2g06444l0zifby52yy6j1a5fa1g4j3ihm3jah";
+      sha256 = "1f4jz6yhzj7i8gl2zif4pld2plxalkf6pcbp4y3qzcacql3lbsdb";
       type = "gem";
     };
-    version = "1.19.4";
+    version = "1.19.7";
   };
   noticed = {
     dependencies = [ "rails" ];
@@ -2515,10 +2501,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bizd74i3648vwfj3vcx5qvhbs92427vp0sm3pdag2dmqhnj5asr";
+      sha256 = "08qi62d9ka4sggpnwynbn4j008g64nkpcvns8s7hklchm1x290ns";
       type = "gem";
     };
-    version = "3.1.0";
+    version = "3.1.1";
   };
   notiffany = {
     dependencies = [
@@ -2549,10 +2535,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bidpj8g2zxm3fpxpdgy7la0jg8jhw35pd74kpc0rc0lav6vyixv";
+      sha256 = "0r9ai368s111g4fgvm37w2vcw5n3h36rc30mj3ms86fyg2jlzjf2";
       type = "gem";
     };
-    version = "2.3.1";
+    version = "2.4.2";
   };
   omniauth_openid_connect = {
     dependencies = [
@@ -2622,10 +2608,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zy2x7dfsqqc9hfaq3qwmfxavdf84jzfi1f3gg408fyrvr5nl4wg";
+      sha256 = "1rsgp5z0859zm9z6dgifxqdnz4h86az898vq1hbmc15g8liqwhmc";
       type = "gem";
     };
-    version = "43.8.1";
+    version = "43.8.5";
   };
   parallel = {
     groups = [
@@ -2654,10 +2640,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jnyqgbbzglgk1fzfr1rcqxi3jxki7gs8av9iz3b01gyq9irnbz0";
+      sha256 = "13z5jwb190xmvxq9kmdz82mi306bkl78h4fqw9g446dryxmggy32";
       type = "gem";
     };
-    version = "3.3.13.0";
+    version = "3.3.14.0";
   };
   pg = {
     groups = [ "postgres" ];
@@ -2700,10 +2686,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "04hbly864zi8f30z0a96w2951rzbg63parh2hiqm52z3pxzp35p5";
+      sha256 = "01p2x2wb6r5mr9y087jzlcvm4lv7anc56b37zf7bh32am2170frq";
       type = "gem";
     };
-    version = "2.4.1";
+    version = "2.4.2";
   };
   phlex-rails = {
     dependencies = [
@@ -2756,10 +2742,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14zicq3plqi217w6xahv7b8f7aj5kpxv1j1w98344ix9h5ay3j9b";
+      sha256 = "1m5pqkp8rdk0bkxxz3bp3vn8pn3bd9a97dkl8wfh1kyplrzdamfm";
       type = "gem";
     };
-    version = "0.2.0";
+    version = "0.2.1";
   };
   prime = {
     dependencies = [
@@ -2795,6 +2781,16 @@
     };
     version = "1.9.0";
   };
+  private_address_check = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0dmlwgv6lqy4hviqxvq91l1ipgbdqq90lglzyrv5b5c6cbkc79mw";
+      type = "gem";
+    };
+    version = "0.8.0";
+  };
   pry = {
     dependencies = [
       "coderay"
@@ -2809,10 +2805,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0kh5nv8v74k1ccy6gc7nd04aaf1cjkbk7g8pwy2izvcqaq36jv6p";
+      sha256 = "1k5ck0mfd3mkmg7d7vi2x9z53spmbhnqkln6xr5w6bbzdv484bfr";
       type = "gem";
     };
-    version = "0.16.0";
+    version = "0.16.1";
   };
   public_suffix = {
     groups = [
@@ -2834,10 +2830,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yw6nvkvddriacmva8hm0za0961d6j96dm7zm6748rmyzcfqgvf8";
+      sha256 = "1p7fdhxg6kgxgnn389dw12z3xm5m74wp06yimdg1gl54r4s9lv9s";
       type = "gem";
     };
-    version = "8.0.2";
+    version = "8.1.2";
   };
   pundit = {
     dependencies = [ "activesupport" ];
@@ -2885,10 +2881,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dwgab330lsv4qppw3f52mc4ihr8lagxgll53mkmcdgr4hf3xqck";
+      sha256 = "1k0d8vpg160wjnp344wyn3jp70c8paz3nhglrzninihciz8c2dc2";
       type = "gem";
     };
-    version = "3.2.7";
+    version = "3.2.9";
   };
   rack-contrib = {
     dependencies = [ "rack" ];
@@ -2943,10 +2939,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b4bamcbpk29i7jvly3i7ayfj69yc1g03gm4s7jgamccvx12hvng";
+      sha256 = "16as0s0hg7a7mhrcv4dpavawxwdiidbcwlj4ai0l0b26mr6pcx8f";
       type = "gem";
     };
-    version = "4.2.1";
+    version = "4.2.2";
   };
   rack-proxy = {
     dependencies = [ "rack" ];
@@ -2989,10 +2985,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qy4ylhcfdn65a5mz2hly7g9vl0g13p5a0rmm6sc0sih5ilkcnh0";
+      sha256 = "1s212a39z3v1ksgnhvwddsiq2n7dr4cqvzdnq4pmfb00rivx265i";
       type = "gem";
     };
-    version = "2.2.0";
+    version = "2.3.0";
   };
   rackup = {
     dependencies = [ "rack" ];
@@ -3029,10 +3025,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fx325cnd3p5s23iyqz5fr6jixq09avf7zmq64p9pdx3lbwwsgjz";
+      sha256 = "1g2hjr78884v1rb7wnhbwvgahk1dc8kfir980vkdcfvis853lp1n";
       type = "gem";
     };
-    version = "8.1.4";
+    version = "8.1.4.1";
   };
   rails-controller-testing = {
     dependencies = [
@@ -3083,10 +3079,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hi25xz5ijz3kjx4vsiywqbq05mlkas7di8pwc3p6mhyn34sg5z7";
+      sha256 = "0914z9493y3bjhm1c5hn4yp8djqlfma3qiw24a7gqfb6g9dz87m2";
       type = "gem";
     };
-    version = "1.7.1";
+    version = "1.7.2";
   };
   rails-i18n = {
     dependencies = [
@@ -3158,10 +3154,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0g2qzxzxkykghafprg82dhgaw2lnf5wj4qmgd16i2csfk3lairxm";
+      sha256 = "10lpmaa7klwllkkfl4nh9nqp3vg2fv3i3gl83y0qkg1clssz8bpz";
       type = "gem";
     };
-    version = "8.1.4";
+    version = "8.1.4.1";
   };
   rainbow = {
     groups = [
@@ -3370,10 +3366,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jxl6c5cagjz5i5n9jplhdy2izad6wapmwgfhqggb22nqfvvdvas";
+      sha256 = "09yvadj15kzz9hbq0gvql92kpbn04q9b9ck1vkmhd5zw5av3x0y9";
       type = "gem";
     };
-    version = "2.13.1";
+    version = "2.13.3";
   };
   reline = {
     dependencies = [ "io-console" ];
@@ -3429,10 +3425,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bxqlpwnixn8x4bnna958w6m6qkdkbnd23b9j6ib3nrrrs9bp3l1";
+      sha256 = "1948p6kfc93w6jqrxdd5ypp5fg93s7cikr31cqywm44af3rnkibz";
       type = "gem";
     };
-    version = "3.0.2";
+    version = "3.1.0";
   };
   rexml = {
     groups = [
@@ -3509,10 +3505,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bcbh9yv6cs6pv299zs4bvalr8yxa51kcdd1pjl60yv625j3r0m8";
+      sha256 = "0saldf4kdq8d6fipcnfjq8bj9hkwv2vg98y6rc2rh4c8jxnz2ky6";
       type = "gem";
     };
-    version = "3.13.6";
+    version = "3.13.7";
   };
   rspec-expectations = {
     dependencies = [
@@ -3527,10 +3523,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dl8npj0jfpy31bxi6syc7jymyd861q277sfr6jawq2hv6hx791k";
+      sha256 = "0d9gs81alv270yxfx8082g6z4f301ifdnzx8hl6mpzv7sfk8qlxz";
       type = "gem";
     };
-    version = "3.13.5";
+    version = "3.13.6";
   };
   rspec-mocks = {
     dependencies = [
@@ -3545,10 +3541,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0iqxmw0knjiz5nf6pgr8ihs6cjzh89f0ppj3fqiz8cvms79x6sh8";
+      sha256 = "0c1acydkadw3r27vx07glfldasgc1bwcxairc359hq2a0prpyp7a";
       type = "gem";
     };
-    version = "3.13.8";
+    version = "3.13.9";
   };
   rspec-rails = {
     dependencies = [
@@ -3567,10 +3563,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1pr29snnnlgkqv80vbi4795l6rxq3l47x5rl7lyni4h8zj95c8q6";
+      sha256 = "1gpkvfjb8dl2k54886y6m7jw30349y111m0jwib4nr3xgx76lv2y";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.0";
   };
   rspec-support = {
     groups = [
@@ -3581,10 +3577,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0z64h5rznm2zv21vjdjshz4v0h7bxvg02yc6g7yzxakj11byah06";
+      sha256 = "1mpzl1c5537wd36h4m1g2rvwbz2xlchfgpv3k2fkwzlv60q005p4";
       type = "gem";
     };
-    version = "3.13.7";
+    version = "3.13.8";
   };
   rswag = {
     dependencies = [
@@ -3684,10 +3680,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nw84xk6vc2ls8sxqvyhxs2agh4l0jrws85d4bi3x0501lq8ijmr";
+      sha256 = "1jygkajmq51dh7k4prmwgpljm5jf4wsql1q9v5r3h6qrdgii3hqf";
       type = "gem";
     };
-    version = "1.50.0";
+    version = "1.51.0";
   };
   rubocop-capybara = {
     dependencies = [
@@ -3843,10 +3839,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0s82lr4pkik3x7w28v94vpmarh18jc488pk5c3dxf40b9qkl9g19";
+      sha256 = "1vv48mxvk1mhws2bgi8s3hrwi89cc3bzxww56vdrcfvv01mvqwq5";
       type = "gem";
     };
-    version = "1.3.0";
+    version = "1.4.0";
   };
   ruby-progressbar = {
     groups = [
@@ -3870,10 +3866,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05an0wz87vkmqwcwyh5rjiaavydfn5f4q1lixcsqkphzvj7chxw5";
+      sha256 = "08g1sfv1s8vs9yaz27vjpmgihcycx9nm3wq6j29plabmvaa95hb5";
       type = "gem";
     };
-    version = "2.4.1";
+    version = "3.7.0";
   };
   scoped_search = {
     dependencies = [ "activerecord" ];
@@ -3892,10 +3888,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0minbab8ax50c64m51673c8n6mlskcbi9a2p6vk0g3hjcq9835lq";
+      sha256 = "1g6p645b15c9m587i2lx11g6axl26rcnha9lap7lz9m2pibv1pnw";
       type = "gem";
     };
-    version = "6.3.2";
+    version = "6.4.0";
   };
   securerandom = {
     groups = [
@@ -3928,10 +3924,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0bfdxsyq9s3q1n9phd4p746cdd28dmirm5r5iid7zdd81q8bliax";
+      sha256 = "13a19zsbbg72wmyxkc2ahfmqjlrcfkvzh8mgyamj1pk6ldnaa6i1";
       type = "gem";
     };
-    version = "4.52.0";
+    version = "4.53.0";
   };
   shellany = {
     groups = [
@@ -4668,10 +4664,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cvbyhsahjmq0a3gqzg5glwjx7l6dfmdmbmcjbalh0f0r2fx5vkj";
+      sha256 = "0010fp2iksh26x3iyh58r411lyj436hb3v9lmdp7x9iwy825g6hv";
       type = "gem";
     };
-    version = "3.34.0";
+    version = "3.36.0";
   };
   websocket = {
     groups = [
diff --git a/pkgs/by-name/ma/manyfold/missing-hashes.json b/pkgs/by-name/ma/manyfold/missing-hashes.json
index 278a82d9a043..42fbb5e29e88 100644
--- a/pkgs/by-name/ma/manyfold/missing-hashes.json
+++ b/pkgs/by-name/ma/manyfold/missing-hashes.json
@@ -1,85 +1,85 @@
 {
-  "@napi-rs/lzma-linux-x64-gnu@npm:1.5.1": "8f3dc72a11d1e5d014a132c3f736161afff7703a382d9c6a8ce516cfc10bd455a669fe59b7e2e4696e1b7c4dbd046635db7f2644d981093c12f5e6f4dcb262bc",
-  "@parcel/watcher-android-arm64@npm:2.6.0": "9a5383568388b71213a2102ae53b985d34f190d780670bac414be19e97024f7795630f141925360ec8adf69850ed67fe03bf687a2e218bd846b2b8ee3a53859c",
-  "@parcel/watcher-darwin-arm64@npm:2.6.0": "c1cdf2a90b295b2eb1f3467b890d73bc06c10de07c6d6205474528bbfcce0aa5524eac80b9a1591f328b1dd205c652f8b62c705fd55f1a80c1ae1883b70eac4e",
-  "@parcel/watcher-darwin-x64@npm:2.6.0": "6edf81fee10e8d6c8b32dc3fda1b42754f872c96fbb888c27d56e6f9ac7158dc42b6c21760b3e3a3c611e479d6a321de12e24fb2a97b1cdde27c8b0df124e875",
-  "@parcel/watcher-freebsd-x64@npm:2.6.0": "7f979e66f0746f814afd6be131d8be4144e333dfb02cff4b17eab895e4dc5c611117bdce77d7535479f7ea1a64c9abb6068a38f6d5482d02e4c8052d07d8caf0",
-  "@parcel/watcher-linux-arm-glibc@npm:2.6.0": "2a88c4b06c121c4b381383cab2f924cb80aaada97659a398b3f0fd407de2411e28ed67e03f24aabf9d8dd9ea6a6c9fbc0a59f39e89990fcaa09d1cac16a244d8",
-  "@parcel/watcher-linux-arm-musl@npm:2.6.0": "f2844f68f0d7909fde1a0664ffd275654aa8b415dac7e885b98f6753a5d13d048d6b042d31652ae0485fcec674a4acbb0747f51b174422b0e4db08221b5c3e3f",
-  "@parcel/watcher-linux-arm64-glibc@npm:2.6.0": "9f3dbed1a3d0ded03205c9103ccacec3584a49f96c36274b3881e4da1cb241b34fec367d08309a50e0f7dda8753eb3c6c9609652d9f25454ce600ab959dfff4c",
-  "@parcel/watcher-linux-arm64-musl@npm:2.6.0": "27e35028a9a594adc3aca55e63f4404825ff7bb6bcf5aa8fad78c35c2c53906ed85b8527053ea6132c1ddbc9188f614910eac9729be54478d9d3b68e430cf530",
-  "@parcel/watcher-linux-x64-glibc@npm:2.6.0": "93ad82b164173c9c6ebe1975e20276cbade2150970d4ab0957aafb20af9b8a6f38dd5109be49cb0b8b5a20e07190d1c7bfd695ed429fed0f3bb481d457389bf1",
-  "@parcel/watcher-linux-x64-musl@npm:2.6.0": "bfd0068ab8dbcbcc7ee574350572031c9f892c21609f0ae44e9d1226ffa825f3ab366051987ee926f08e9bdffa83ea0bc9f4daa81b513a8b7041e074f26819ef",
-  "@parcel/watcher-win32-arm64@npm:2.6.0": "09be5a06a53f4a806ef885b3c0dd16748a17fe27a160a7e409fb45bd7492bedf83dc2b39f75d778f953e5462a77af13ac22fd7dc5007e99ff5a1ffb6d1a446ea",
-  "@parcel/watcher-win32-x64@npm:2.6.0": "cd7947b2bdb2fbf6d2f00a843a3cd1cf4529440a432ccb54498472870cc346b141ccdbf10ad47891ca6d679d3b0ed14e2fe630c9620cc9faac5466be290da131",
-  "@rolldown/binding-android-arm-eabi@npm:1.2.16": "e7ca6e9a15813cb868f6324d051388d6c4f4bbbaeb4d86d1d66f3f2438dc93a40e5b3f40407ded8143345227031919a4fbf3c0123fe90c2ecd37b243359237ab",
-  "@rolldown/binding-android-arm64@npm:1.2.16": "80a67cf4a730b9b480853f7a4d1240e740e18ea00a534223c2667fd92683d30a24da5a1bc7f048529dd4aa84edee3d32e82a5ff548720b8f0d654ce0a1edbb13",
-  "@rolldown/binding-darwin-arm64@npm:1.2.16": "18611273099d9ff13b182e5e572b2733c698eb45040e137225e915ff515ecde9790cae7bc28ab6a493bd96ab198240864689b7231a20127ab4a8e60a126b22a6",
-  "@rolldown/binding-darwin-x64@npm:1.2.16": "ff765ddcb342596071dd97759ef1acb107ad4045aa0321bef1176a2a596d59496820c540cb1b8c80391c238ed471669f02cf40b038fdd5c405804ba621d0a654",
-  "@rolldown/binding-freebsd-x64@npm:1.2.16": "aad3e4a36aa10c2c5831734991674dae4a8bfb4600b1f641a328c27fddef7adba686ce0b6f2ac2c4a639e0b66f70eba2ae82da53eb0d32afda366235a7a20b9b",
-  "@rolldown/binding-linux-arm-gnueabihf@npm:1.2.16": "35b44e0e92ddd146cce8276f5bad0d05d1d2b8befcb1f7fe1927d822a6a83b9d098f76a4c5c86be1272bd3e625266fa0dddf31eb5ff6bb347b94de0e0fa53a7e",
-  "@rolldown/binding-linux-arm64-gnu@npm:1.2.16": "aa4e0ad08c0778e212dfdcef7effcd71319feed95986eed0c185ecdd3e9b261a51c092e35d9b482cd587de9bf742c63bbc12406743de01ef3171d6074ed7701c",
-  "@rolldown/binding-linux-arm64-musl@npm:1.2.16": "f7bffd684b5f772f72f6eb0ddae5470842b89d06313705369ad839a90bc3ce26af427e538529947b25440353004c9e129a5f19bb7773f88b68518f68eed972d8",
-  "@rolldown/binding-linux-ppc64-gnu@npm:1.2.16": "3262c81771a6bde2db58b224c7e4db97da439d8ca1cb457b684d1dbfe6c29c47845221cb4a905ac15a5948985118c58b0704e93fb582a06e1d89987172dc863c",
-  "@rolldown/binding-linux-s390x-gnu@npm:1.2.16": "4688ddfa0da799c72b5db0cae3af41519a7096f59d525dc158146432434a46673c729fc6e791603769a2eddec765e99fababe6bbda566e105dc124a81c0989d2",
-  "@rolldown/binding-linux-x64-gnu@npm:1.2.16": "126a8197f34b470325ab3df3dffb99ac1c557092da65c5d314a85104643153b282494cb7eaa99b39580e9b2fc302041a9767a478e1bba954dbcfc658c445857e",
-  "@rolldown/binding-linux-x64-musl@npm:1.2.16": "f56b0af2b9bac1606aba496b3cb503236b3b371d460ce9c1f7cfbbc25c01d3ae83646ac7922e78d28631539b45a6b8266437b9dae82df264f37b087eb58d634d",
-  "@rolldown/binding-openharmony-arm64@npm:1.2.16": "a8fd9fd5aff10af810e615791e8f1a8d25312505b68d88121682c0ad88e09ffb12e175e473caefabb85ad504812088993e2e89a5afae526ca874c33adf5cce99",
-  "@rolldown/binding-win32-arm64-msvc@npm:1.2.16": "8d55e0673061e393d7da5d5a43e055e11436a89f7e3aab3f7b80d339c37d5a6ad4e746f143c426c960f15984d923b11b86524c79019f2db1efc818f2c6845fbb",
-  "@rolldown/binding-win32-x64-msvc@npm:1.2.16": "7bf7424b9ef9d0162d5f4c228501bbd471d69a21782b0e41d32366d601c10f0538ca61aab991fe312eed5ce06bc59583be3233451f9f80180b1584fedcecb867",
-  "@rollup/rollup-android-arm-eabi@npm:4.67.4": "ab0115589d453e4f133d327db9561ad1aa2eb67f16e0ed5a9cefc7f9efc286daf12ef89bdc1ca6228b776cd0b00fd11a4eab7079c0e63feb6e4dbf5a3621d5f7",
-  "@rollup/rollup-android-arm64@npm:4.67.4": "c970a5561c6c59ab1e1c798a66c8ddc3d9e14a67dd7b2072f03d807b9f849ddb0105045e0921e93d191680a2d6ed90394c9d82df2c6b615a0defd798286a2dd7",
-  "@rollup/rollup-android-x64@npm:4.67.4": "544d029293d98dd8b56402d9ddd834cf7db47ec9cf3df27fac46e2139a4669a540dc9fe4ec2ecd5534cc870d65e635b8d1af7a21f8c11da163d0bf8bd622818d",
-  "@rollup/rollup-darwin-arm64@npm:4.67.4": "45aafced6744e39b86615ec5fb70d44214106e5359c76919b09a0c2dbe6568c695466291f3609d1817821c415551905d1de32d2c3cea960b2e8741f05ebb9ab1",
-  "@rollup/rollup-darwin-x64@npm:4.67.4": "3cabcfce5d8eb337f815ff155f38e3d8bb8d08e64325398225ddfcc50884337f25ff77d2109097ff38b94c7cecbd836bdad8b47206f3ae5e02c8a59f03d662d9",
-  "@rollup/rollup-freebsd-arm64@npm:4.67.4": "20e0f640a64137b0f57af0610a7360a9b0c7f140dedf1c22a9d3f4c8fea58ca0d40bd547a1d0c280823e6caf98f1d751e0c00cb48abc1ec16ca5727f92b3b971",
-  "@rollup/rollup-freebsd-x64@npm:4.67.4": "44ee6e523cebdcfabc7a10fd1f01158c402fd8181b30735683b609cc0fced22d273079b8c2b0f6ba32616f07efde9509a7904bdfcfe5463a159f7303ce7a8e8a",
-  "@rollup/rollup-linux-arm-gnueabihf@npm:4.67.4": "1edb918f3f3862590faffb65e7fba3b9e3417c3dc19b548dc9b126d2af5c72ce1b45bc6cc54068c5fd1dfd313cd5d6e3379744da15a45b1b33ac3fbb4e85f4be",
-  "@rollup/rollup-linux-arm-musleabihf@npm:4.67.4": "420364ec9a8235fa94cee4388d2ab3376f18de5f3e56e76fe7a21fda66bb3e6177342c1a395b553019000fdfa19aad0d754810d65c6a37c5d0e64e93dc1a0439",
-  "@rollup/rollup-linux-arm64-gnu@npm:4.67.4": "8b5a0417bc4ba0acaec9f994beec9d3e01c6d78a2b4b4b4e4a4d3fd32f703c104ee82a6dfcddbae98ec8e68b6dd77f108751ce121e6b78aa83f885ebe41245fb",
-  "@rollup/rollup-linux-arm64-musl@npm:4.67.4": "20eaac57f061e6475b178f8990ce537c9bed34522ae58c47d286e901bdb1020b2cf274f9e427cec8d8e83ef8b861532d3312fab238736fbf1326836fcea4d733",
-  "@rollup/rollup-linux-loong64-gnu@npm:4.67.4": "c64ba18801ecf12a97c0370e4f96e5096a9c59c80ff1ea684c8fc05e2e63313f70dfe5fbdac6fdd7b16ae420ee707c8315e9933d5b4e9d8d13016a644749ab6f",
-  "@rollup/rollup-linux-loong64-musl@npm:4.67.4": "00a664e31226d5453195a6eee866c038affd0c9061673da01a2e2c01f1f883f8e28dd0c3abc3af10812d046868c1ceb6304820724d5c8a6d698fba7a8c49639f",
-  "@rollup/rollup-linux-ppc64-gnu@npm:4.67.4": "77c832f9ce24315a09047715be67c0acd725bc44e9995708c5420f902628c967c1fd5422fecae39513244d7e697322849668f1b1a46eeefce24d8c646c554eff",
-  "@rollup/rollup-linux-ppc64-musl@npm:4.67.4": "87d1f936c983cf0d5ff21848205eec8ad7c0cc33d05ee1b741cf42884619e192f9f7bd76ee9a27d42c0613f45183347c70670627da5144d42b064b4056aad383",
-  "@rollup/rollup-linux-riscv64-gnu@npm:4.67.4": "adf20ad37df0165e4eefe351fcb5870fd498183317404c2dbaa97c03c11fd23edab65dd8352289f1bf25941a3b869a3128b5baa92fdfdc50f76d933f01754fec",
-  "@rollup/rollup-linux-riscv64-musl@npm:4.67.4": "407765d80e6adc549288bdb4df2c4e6cd7f4bed4a195730a810a666d8ebf04d8141e91217e20eefd2171b0fe78f30c90385b2eea2bfdc1bd9ea404859d8fe86d",
-  "@rollup/rollup-linux-s390x-gnu@npm:4.67.4": "50a1d34514c021ed6c29019006521fb7bb1bcd2694192f255dcaa70566e270f6840ebfa16652941fce0baf426bf64407cc08d92d8ccb8c386c61d82860dba959",
-  "@rollup/rollup-linux-x64-gnu@npm:4.67.4": "c31c121f7764223f6472534ca0efcb63cbfeb43cfad6222f253cfdb8bf994f7388dd7f46eaf786c7068849e21c7cc1ab2382d8b40d842915d6474f4740fa5be6",
-  "@rollup/rollup-linux-x64-musl@npm:4.67.4": "6a2878ca0bce56cd81641a5e2d22da633b988ae8172c411502eab9774e25c88a28c4090ce880d63ec26417a93a06166cea272b9cff24b7935bb73f3f2e637e56",
-  "@rollup/rollup-openbsd-x64@npm:4.67.4": "ab174b2f01a07881f95403d6c965367b885c7cf614b87915abcdcde69c0508e061b4f39bd5e76b2b53c18fde288584e4e7242fb82225a1081b103d6ed72eec10",
-  "@rollup/rollup-openharmony-arm64@npm:4.67.4": "2c12e92f9903bc5f8529887ada448ad870cc27394bde13df0f9acf34e56fc96c4f41044a20c3fd3da402ea4fd1c3ba6292549775ab12c8fd0b3f411ad80c7dd4",
-  "@rollup/rollup-win32-arm64-msvc@npm:4.67.4": "15275df32d9ad6d439eff4ead48170a15a237026a78e895edab4b30798d55a1efe13b732557f09701584dead5958ed1e78d0b420243ae752f74b48370e265a66",
-  "@rollup/rollup-win32-ia32-msvc@npm:4.67.4": "987bc5abf0afea5db93ed533b1c9d0238cd09d88cb21aa01aaf9eacd5b7e395386a7788dd87fa8de74c4d5b8cbe3fb3e8dfc171d08e796bd50775ebee3de2431",
-  "@rollup/rollup-win32-x64-gnu@npm:4.67.4": "7603310f8bad8bb1b7216aa8751b684a8a59705182162e5fc8fa9fa0ebc537797e7edcb00d0ccb8e3bf36a7542d8bb9d4a15a9477b0b7c4ea8db90002f9a4c23",
-  "@rollup/rollup-win32-x64-msvc@npm:4.67.4": "75519303d0c29090f52d62cbcbd37a3b59e77ef25f48603d11855c85286effc22140b6a07837d25b96636bd754bc0732282383e1e9fc578d07a5a4601ac681e8",
-  "lightningcss-android-arm64@npm:1.33.0": "7e3de895d23a0471f47a72c23ac39037d90490b509760752081293be20eeea47d1dce682b2d830ea9f2699ed6cb791f74e8b67d3bf4e1451c99324596b7e54af",
-  "lightningcss-darwin-arm64@npm:1.33.0": "48a3985b9f0610e92a4c947b7f812c3472a72c6302c59cb78ae76478e734f649c19bec588f5dca8f3ab00546eb6c35d30106d3ee6c6a92084582fb2d1ab05f0a",
-  "lightningcss-darwin-x64@npm:1.33.0": "e71207ce1b31fafa53604fe46d05466a14a1008753c1f06f07abe321889ba331963451bded1de91046c6e4fce38e6ce5e0967bfc42cee718ffe9e5b78000187f",
-  "lightningcss-freebsd-x64@npm:1.33.0": "e73dc9729716e2221cee25548810a078a72a754a7738ba64a5e1b49443871fb1918a52ca0965c39ad7456e4262c259dab5912b5f9ef81c73e889cba22b11eab2",
-  "lightningcss-linux-arm-gnueabihf@npm:1.33.0": "2fc79f26430b5ab6273b76a7f4aac5845058c24e9674584c89ec0bbc7eecd19a8d66c82202c4362b3f75fd6a25a889b54fee93ba902351d8a0f810fec7dc53fc",
-  "lightningcss-linux-arm64-gnu@npm:1.33.0": "c156e0724a271ba3e9e52ab84b57bd5cec8f1566dd4f4150ee79cef169722d18eb0a83923d7c0a678f3d9b4a5dd0a7851be97b089fe7c65b38193236680f42ac",
-  "lightningcss-linux-arm64-musl@npm:1.33.0": "4d1208977d703e75ec37cfcaf5c9e0d100bffa4157b19441e8468beb797be99e16c239bf9004594a00ca61c0ea211a2927cb19c5a2c1abdf800d7adbb4bd64b5",
-  "lightningcss-linux-x64-gnu@npm:1.33.0": "5605e84f3ea315e3d10cfa080c43163da35f4ee98193754ce9b1b74ba676959777d4ebe9ad911fb1705773436f1c73dbaed50d07cf88251d3790993b2a4a7478",
-  "lightningcss-linux-x64-musl@npm:1.33.0": "bf47bd9bb67d5ea98c994ab59f5aeb4de484139879ae789e50f37409406b5cc60317eb83069dbf7f9fa382f4b4e5b328a4c1976c9fd0742fdc7eb7dff77c4ccc",
-  "lightningcss-win32-arm64-msvc@npm:1.33.0": "4add08b09b0af1bbc512d0c51de7a60f5b29ee64594cbf10667b9ffe6d4f13d9d6aa232e3036ff678054cf6d1a7f77a7696a177672ad18e27a736588b7973a5d",
-  "lightningcss-win32-x64-msvc@npm:1.33.0": "89c27fc1120415a86758bb7c88a7b563cb088d63157f9d522910f272d72dcb9316b9a1db2e0caeead0314d094fb48b5b08f081fe8f7005224b65866b7c4506cd",
-  "sass-embedded-all-unknown@npm:1.107.1": "85eeb440c0f737e473dbf48010f38f7486828a8735efaaf1054e03d186890437badd71e83fe867a02a57e7f086852e9f8a0aa12cf8f36472dc04621fa87f5925",
-  "sass-embedded-android-arm64@npm:1.107.1": "4d5045bfc911552b58d624a27af6f85f9ecb9f2dbe4004cb3285b790824bc3f10627c720962f4e3d1f3b7696dacbaadca21f7294dad9cb5af9ee61ec69461748",
-  "sass-embedded-android-arm@npm:1.107.1": "aa4c80e9a02e66b48b43565c06fec91b077d071cb9072d70f10141308ab194333620774f6c73835621ed6463c7e985ea4d9defce23d7f8734a95bb5b124a14cf",
-  "sass-embedded-android-riscv64@npm:1.107.1": "069bd0d2044fe5c1e1d9e5214e29549c8af8274ec549a69a5026ac73f321a6ffd9274d234ca78783c9da623779727cd3282bf7ac772aab8f985a83dd3462d079",
-  "sass-embedded-android-x64@npm:1.107.1": "ce0fd791a1bd8dfdb4b29a51f333fa3b365a5e6c9762fa34341ead408b0411c5ca4dc7e3363b0e926565c7934684665e637196a1dd0504507c130a0a94115c02",
-  "sass-embedded-darwin-arm64@npm:1.107.1": "e1a4824aaeb8f5f12e9f418e025944ce1e4e5e399b99d6aae86539a833baf0e970d8944c1df5d9d297cda99ac248555c8a55bb7c5b4387540f8d867c58575745",
-  "sass-embedded-darwin-x64@npm:1.107.1": "e3b2d4cc293d5dabab37ad90b9eff91e339956e0638688498e8f37be5c989abcf3295191b1040ce65f8d075aac00fd111c93a2bac04f32c0ca0f9ac486566a38",
-  "sass-embedded-linux-arm64@npm:1.107.1": "e3d1cec28cc567576ca47b46fac27dbb1cfc939d6b67649c31b9e455a0ea7bc175b2ca661c2e8f0d273edf66bf017544d75b9b45fd0ab1eb78bb098d26342bec",
-  "sass-embedded-linux-arm@npm:1.107.1": "4adf9c6ada05a72da0710eb6bae32f25930e5419009fc5435b81f1ee5f3a3bf0f4b9fe0b42d096cf9564da585055e7c254420ac0f10d74c00b80d78e1e5ad5df",
-  "sass-embedded-linux-musl-arm64@npm:1.107.1": "eda79e37308a4f64761e926bae93fed0c339ca4c7883fdaaa2e79790a41c6f547b0fa9585d2b6b1b001fbe919961e8ebb46c92e339c64f5ca875ed591c35dae6",
-  "sass-embedded-linux-musl-arm@npm:1.107.1": "eedb514da209b703db49ce2821ffcf647fd5b100490b5d7e231f69018ecb92beffd8598584cb79415b04d0f8548f51b87a7b68a5472515b59cd8bb9339aea6e8",
-  "sass-embedded-linux-musl-riscv64@npm:1.107.1": "4bc0b6df996f134183d4a135bdcb47c9357964c217ac967abd95b412ed4d3516ca21dfdf23d3a575c66440d3f0733ec096c6815f011d673e2c479ba910b87a5e",
-  "sass-embedded-linux-musl-x64@npm:1.107.1": "d12acc8516a720a7f4487f13f3f425d4b4475e4f993c87e8f9af0d050bbed38ad4d5990d221a6336e04da745112d0a60f94cd60918212722410e6f525a252a0c",
-  "sass-embedded-linux-riscv64@npm:1.107.1": "4941d47f9206c0560cffef9e5b78268ea22e138945ff6015afeb8f031bb8bcc4380dfced07cc86c1bd77217e90a72956df286ae5d96d0bdedb2bf8d613b5f098",
-  "sass-embedded-linux-x64@npm:1.107.1": "2b5fd5fd027c3b87e4708295b8c77febf292a28440ce04d1ed906f7961d731f93baa5bc6167e7ed5d2d9a931f0f4e92aa615f5ced2011366a0aaf1da2f4e3dcc",
-  "sass-embedded-unknown-all@npm:1.107.1": "d15e4c1261c209dbe6f61e7f55337ceb9fadc116c429419588467d0d1dbaadf5566139cd7ffa98754e0b735212850ad51b2fd23a28d618845713af3f61e342ba",
-  "sass-embedded-win32-arm64@npm:1.107.1": "e5cccb0703fe1d32ae9b77fdf68f93b2fb7d2600c7d65b3eaa5463a26c18a8ff732911433d1bca1b1a7ea5788613fa7904c9b3425cea28cb69cf6ad9e3af11be",
-  "sass-embedded-win32-x64@npm:1.107.1": "a18550ebc47d679923b1608641ba71839d68ed6525b4eb821b250185ab6ff6c22fa402acc83cc95d0852f9a94184e6f5999019e7c6b604c40d3cc3b40ae1f858"
+  "@parcel/watcher-android-arm64@npm:2.6.0": "b9c93cc6ae44d6c2fee66e52cde78ce8507550832f415a09c456eb5f18040d5ef80dad54aabbadc7f7810dbe464b66988011e649978a4c5fa4c20bf1fbb164c6",
+  "@parcel/watcher-darwin-arm64@npm:2.6.0": "bc4c9928397ba52383f7a600aa53127ef7b475c76718dcca54d58081982b9988d00296c473c5bd33cedc2031d2da40650088fa2943c259047cf22bb0f8574717",
+  "@parcel/watcher-darwin-x64@npm:2.6.0": "18f3e6993588a4fa6141ce6a353df1454a7be484346dd1306691ab65ddb23cc8c529f92a9560011567080348acebfd7c3210b7bedd0d3bdd0683e1aaaad4b8b8",
+  "@parcel/watcher-freebsd-x64@npm:2.6.0": "2494c7831aadee05b001e4ddbb0e7685a2be4eedb20dcbcd82e1f968322288bbaa138bd269ef86cf249b34ab0045db0429eeb5fe7daea7bfcda573ab33540266",
+  "@parcel/watcher-linux-arm-glibc@npm:2.6.0": "99957e35f9d6bf9e94cec5ea2a563f77017a85ca52a866a912533a782a27b1fa649346486c632e9228d806c3bbd87b83f0bbd3dfdaf446f8a1daa037467b06cc",
+  "@parcel/watcher-linux-arm-musl@npm:2.6.0": "f5a7136dd7a20c71ae43982a7a6e4e212f599e06e1d2a5fb9c0e1518fc3bf254aa114adfc244fa492f28c48d028abe926081ac20345b73ba6decbdbcbc3b4f25",
+  "@parcel/watcher-linux-arm64-glibc@npm:2.6.0": "d60c9245f4defadd8ab5fa11edfe59b6a9a660b9818abe9181482997955af8d6a0e42523cd4fb4f865ee711f12d056c51997aec313ae0b2437c1734a4b1d98ba",
+  "@parcel/watcher-linux-arm64-musl@npm:2.6.0": "bf5f938d8b0e221e7347d43394e34c085fa7c203a2d8305e3b77df0a723b79995cabbc29a59cb412905878a7d347077473509d6972af544ad4e9451ba62e064a",
+  "@parcel/watcher-linux-x64-glibc@npm:2.6.0": "d8a5a7f46f953a57b96cbba421311ba1c9e7c20781fe018e47e08c5f2bd7eafa784356e997f106166e07861c3105d5b416a00336cac110761607600e3e2ceca6",
+  "@parcel/watcher-linux-x64-musl@npm:2.6.0": "8c344da4b53a7e9f7fcbddcef659a02c82f6b2c84faf1de9d0c44c3c1d58a9897d034ef9947cdff4b55218a4124ab2a422ad84e7619a423d8ce9bf823c057594",
+  "@parcel/watcher-win32-arm64@npm:2.6.0": "9e40cba16bb25969f26c1a256fc5358df114bb697fcf5e5fba0298bd4ae490850ff51b5ff3ea19486762d2889c495244dee516fbde654f3775fbf07ab169e771",
+  "@parcel/watcher-win32-x64@npm:2.6.0": "46d8db14bbb689b10621c1f4ab60d184610a432364fcd82f216bc99254f62d8dbb742e715730488c623bd42ad397e4b8553df53255ec9c9165b657fb6a44c11d",
+  "@rolldown/binding-android-arm-eabi@npm:1.2.19": "4cc4704103f87e71ec306388217ef4660f59dbda8797ec82b55b9513833e34bd26577319e09c063d8a9cfa33c8d14af323c15d7cfefa2dac8085b48ab54da107",
+  "@rolldown/binding-android-arm64@npm:1.2.19": "29025efaab05a12ede8c58fae2bc5536766a88a8d73ea4d597e692ba83d117de8969dc29650554873cfc9b7abb6d2116907c79cc490ba48aece6edf5dadc50df",
+  "@rolldown/binding-darwin-arm64@npm:1.2.19": "aa370f4c031be0821ed16ca6c39911d5e5e7aad5a48d18d4d6e000ce5a0188ba75b2ab660b4171000bb84563c141a2ae1c1906a62ac00397a7e2b8193e0e825b",
+  "@rolldown/binding-darwin-x64@npm:1.2.19": "e62c091080cb823bfa4773fafbf0283f2d03f6094e2843b5c4a8a595eac5fe7a2de5e4bf85c9763caa7b689a3e1401915c6bcc30df49ed017bfbfa051c51b215",
+  "@rolldown/binding-freebsd-x64@npm:1.2.19": "4d423394a8b50a746d157879a7aa0a8f3cfba1b0b0ec079a6b29bcb0d83af48472c476d473a4da8848ae11728cb48d7e91bab8f3a105195af72e417f1f3154bf",
+  "@rolldown/binding-linux-arm-gnueabihf@npm:1.2.19": "b9781fe2a9f7c52cf7daf7432a04bc8d5e3823fcb7dd94a9cc42fa6cee311f29d4eb5f33e3d7915231e4894b6b270bf8d7cb45a55e053ffafea3692763b8b6f9",
+  "@rolldown/binding-linux-arm64-gnu@npm:1.2.19": "043667b054eae99e0b7c91bcacfe2117d04daba592809fccb4fa12fa7f83507478e555532df6ba6587d6ec93a2989cb06b6f38ed8214e10775fe24f8395e5907",
+  "@rolldown/binding-linux-arm64-musl@npm:1.2.19": "4deda72e8eca8ef7fd5a7a0eb3dce853141baef5cec287175e8b46a2e7ba48624b0711c2f30ca7cbf57f884732f34e8706e8158d716a267c71a8b88e72e09259",
+  "@rolldown/binding-linux-ppc64-gnu@npm:1.2.19": "601a91fd1055759fc835ce8b9db0942ca78e5c2a64140ea986625002d163de2d0cc5eeef798bbb960de642ad83b0d65688e10d59b799ecfaa25ae3b1056b1b53",
+  "@rolldown/binding-linux-s390x-gnu@npm:1.2.19": "fbbc4a93fb7455f55c9590148a3b96f9a4d7358d899c9030889654558c8d10b8cf47efe98132b770c2cc656ec87730113d61357d0317d0c0f6644e55ec08b9bb",
+  "@rolldown/binding-linux-x64-gnu@npm:1.2.19": "ced28f36b07f9d6d45a81124cb0ca9848605f077f6fd370a8f24ce915c77a91f840d88cf322a7de2971a2cd28d9fad3e559d15cdaef9aeba4a6957bb54c04b43",
+  "@rolldown/binding-linux-x64-musl@npm:1.2.19": "e8bc269cd95e6d3f7b9dbbb833232e1381f75c61ace8d242e066772d9fc9b74647b044cb3b14b88798d04e74dabf9022d2a5303ea1b144d65dc6a021c752b09e",
+  "@rolldown/binding-openharmony-arm64@npm:1.2.19": "071992f92a85cb092e155071bd7247d63a94be69b53c1b923b0c0ac3b2e6c1a43da2bf4d8c618183dac34fe8c252db785d599b7504c28500c10ae45f42a08962",
+  "@rolldown/binding-wasm32-wasi@npm:1.2.19": "5aea476b6ff0639ed4552f8e1818b2e13cb608a8c399fc11a1a1e24a0e5912d5024bcb09f3936cda525a913215338f04caed17187e509587f4629dab4f1a0000",
+  "@rolldown/binding-win32-arm64-msvc@npm:1.2.19": "f744af5db55152ee0bdc47dca11d84a2cc341aaa814a448d71d76e14a906964c1227ee83d9db282c70b8a202af87b2f3d39063a4e3d3ea6d52a5d7946a497f62",
+  "@rolldown/binding-win32-x64-msvc@npm:1.2.19": "f3353fc2fea2239ade0daf0d37a0da5f8bdaf09d69d6d6a213a89dd1e33004a505f345ec4f68fd6bf7fbce58cf8ded0024ed35119006c209e7e79898b57543d0",
+  "@rollup/rollup-android-arm-eabi@npm:4.68.8": "4822c49c3b290211c59451e3d2341f8516901ddcf6e14ff939e4ba91abcf7dc04d586ab83b44f84d3b2f7d7f7176343a8b62ad376f728adab42eceedaa2499c4",
+  "@rollup/rollup-android-arm64@npm:4.68.8": "6535d02b05f3a17841654d5714c3a5bc8ffa689faf76dfff240ce8d5b4de758c0fc7d3f1482d89eafeb14d9871f670cd134370a6562d367bec56f49645ea1747",
+  "@rollup/rollup-android-x64@npm:4.68.8": "6eb8cb3f0b7a29af86972e08a09c925adc9d75f304f1b4d1f80504468219fdcffe060936b5a9ee2540f08acf3ad7ae543188dd358f6cedda1612bd18cbcea209",
+  "@rollup/rollup-darwin-arm64@npm:4.68.8": "1fd026bcce9367c0cf5aeacaada7219e2f0ff9a25f6ae3e2e4570a005d4b1eb4fdad19640af6e5e1c4ddc106028e48cac9fabb7904b52b6a3c46b06c22bf1178",
+  "@rollup/rollup-darwin-x64@npm:4.68.8": "d244082716dacb329b6a6831acd744d47bb41731f0ac534a28af2ffc84fcbad388182d3d356e0daaf71ecfab651ed6002681ce4ad3427c691bdfdac151f0b628",
+  "@rollup/rollup-freebsd-arm64@npm:4.68.8": "94de59c0e8c176ed9b44f87bd47a9e70c1fc86e0fa9b1054951096c3df09e1070a8a22beee627ffeaf5245c397da874cb93ba5621dcfccd3086da6fd9b6c0779",
+  "@rollup/rollup-freebsd-x64@npm:4.68.8": "e9254dcd23435fe4f3915122a4bcff36a8dc8bcd806a5a8be3f5bfd4ecc515e2315754336876d7244b08d078b701272ca4518bd9ea9c470fa35d63d175fbddb3",
+  "@rollup/rollup-linux-arm-gnueabihf@npm:4.68.8": "a00502c02a28b6687def47b4197329dde1a1fe6baa6471ebc73dda602ea279de4612887952af423ea3a1661213465311764727cc05de1808ad9ee8bd652c8118",
+  "@rollup/rollup-linux-arm-musleabihf@npm:4.68.8": "c282a66a477fbfd54672f25fef84b338fa651ed97f527d9960aac4ec70e6e7ffb911b0998c7492dfb9086f44d6593ebd86ff42b6625b611d8e6a5eb8d2fc70fe",
+  "@rollup/rollup-linux-arm64-gnu@npm:4.68.8": "f2171d08d1dca46ec37b08a3e36f64da74576ca72d45974f57146c917cbd79f893e27b50bb069e8324515992f316ebf9523759729a8623ff53cba4d2eedf52a2",
+  "@rollup/rollup-linux-arm64-musl@npm:4.68.8": "84fbc3dc3687ca74c886f18803dca563e33c9e47ed9936cfe9e8d204e59e5d0a56985fca53ac6c7dd71f8e2b488a164d3df8806782ab54b72e7fa4bf532e5054",
+  "@rollup/rollup-linux-loong64-gnu@npm:4.68.8": "0a140ee36d4851f9afc40b1f3f6dcabf8d64f5c02d840694355c4ba33dab48f7d625a2b068bb9b1fb53a6bccfff342d3004aff44a455e44d13ca6510d36a4f7a",
+  "@rollup/rollup-linux-loong64-musl@npm:4.68.8": "8c5bea2ce5a0911b130ab50419eb355af3918698479d734f05dfcc4c391a1c4a2256bf9bf7ec5cffc66ed99b01c9a68e1bb9da7d480d9741a9a6d6018b614126",
+  "@rollup/rollup-linux-ppc64-gnu@npm:4.68.8": "d749f761c667bf3717b43085dd97d48d7f16bdd750097b9b11810d7fd873559b5ccfc65ac318b151cc0c49444792be6b87714cd89dce204320396535a1dd886b",
+  "@rollup/rollup-linux-ppc64-musl@npm:4.68.8": "c311aa659efe430893de87c76572c3a1bc027f443f819f917bd33a31329ef38ea4c5bbf82d40c51c17963bcd9458ed4cd6b8c9942428d147729a95e75f67d770",
+  "@rollup/rollup-linux-riscv64-gnu@npm:4.68.8": "64d7c86e42245970e21009c519da7f28d70ddd913559fa663afd3ec7a0a01374e12c86045640aba8e37314195a4b8afb4b7899fc0cec30b2292d2008de83ea7c",
+  "@rollup/rollup-linux-riscv64-musl@npm:4.68.8": "22b2212cff1f646d11c2c286f7533cfab73a7547ffd5ead81f0a26df4fa28ae45c96e45f34c57d913f42a2334f19dc23c6cca47f9f5b5a8f62d5c7957d722639",
+  "@rollup/rollup-linux-s390x-gnu@npm:4.68.8": "f67a361431a12c2d09c4d8f42db09f25eeb3e4d17c229ad4759630e242a0ebcbf95e43b02ae28cfe749fcd368543acb480547ae0301a01a3c613ade805728761",
+  "@rollup/rollup-linux-x64-gnu@npm:4.68.8": "95d86ea75d72690a237b2d2d151607247753d6d8dd0152ddd24885efa479400216a60217069468895fdb9d0ba8c1964d347c411a74c9bab7e621d4214f75de2d",
+  "@rollup/rollup-linux-x64-musl@npm:4.68.8": "ef5beba482cec396ce21bdc8c43ce0f2f3d772c8ac48a46f4c5225bb123bb709c9debcd180be33874c46dc521cfc246838435d762b1f9ae1de85e112500ae7eb",
+  "@rollup/rollup-openbsd-x64@npm:4.68.8": "cd3ebb01fd7d9d04f93d9b54c7d988d642c51d86d11f5910e23e9386eab511706e9d48a22c8d38ea7b9c82cece0e1e39b9236d7e954b0bd4ed1b87c176fc95c6",
+  "@rollup/rollup-openharmony-arm64@npm:4.68.8": "542946e19a56dc3145c1591525bdc8d2fc30439b14f7d1d6338ae184ce89be72a7883da23b3ab0e8031f0b18950d7feeb001a83d16ea42d4fe4e7213dbe41cdd",
+  "@rollup/rollup-win32-arm64-msvc@npm:4.68.8": "d607d1a600af3ed492eda30e523b5719911cfba2a1e3356d2eac92a6f7c7809d7fb5eab625eec7005c9c5b55c767a108d12da12f6e50a25d749443185c2ec963",
+  "@rollup/rollup-win32-ia32-msvc@npm:4.68.8": "6827f68bc74dbc255ea42c66f393048dfd52679f4dba2e2e4a7ab5b6b6037400b16b192bd2fcef116ce11fbde9fbe67026f280375c1fbb092af7bf5a75b93888",
+  "@rollup/rollup-win32-x64-gnu@npm:4.68.8": "528418b05e31516300dd2fc7def5414d4548b1c1afa95b796c1e15f076aae2bcdeb2a0e22234b38b4d9c762460849ccee22f2c17334d568660145bb532a6c237",
+  "@rollup/rollup-win32-x64-msvc@npm:4.68.8": "3e027c533733d0ac7fa72535540c274d3c139296e07b891d6b2ec4265c0dd1657b97a00c3a48f09c09e099606d7ecc057e92b89d68ed4cc73d02e1c0485d2e39",
+  "lightningcss-android-arm64@npm:1.33.0": "7baae810ecdacd21d342a7d9d19092642105393bc6eb900c765abfa30b6748633b95ff946a87c4a0da9b930f984361270cf6b4fa31bfcaa1642601fe98d00180",
+  "lightningcss-darwin-arm64@npm:1.33.0": "ebb96f2a2bfcb9ced6d0540f1311db375380b7ef6cff58168fff1ed2dbf82037e3bc3f3cb7b726c7f2e0b7ca24ad18ee3fac13f9184ba6b9fcfb4a394f6375d6",
+  "lightningcss-darwin-x64@npm:1.33.0": "824c7c6c56b0566b3f0b7629d0979f8e8d436ca6c6ce60072015901c28cdcd7edb6e2b59ab1806f3331c2874c1d5bc8919a81076bff80ba9676fb58b03b394fe",
+  "lightningcss-freebsd-x64@npm:1.33.0": "02363f991590d07587c4acb95982d16ffbaeadd09850eeab0383fc3a821f0173a0d241aebb44a84ad09e904b573e7dfe34d570ac8685cb1f9e8e91f854762212",
+  "lightningcss-linux-arm-gnueabihf@npm:1.33.0": "e0e193654a4b566a25c71a2c676003ad3572cbf418bbac3aa5969a6044823957818447844fec5f3d6d220ab19e450de01937234966fdd36dc49111d6b0f5490a",
+  "lightningcss-linux-arm64-gnu@npm:1.33.0": "e4a90b97ed1230b0a7782d8bb88c0f0fbd76f0083256d34347929ee84dbd49e7c672cd136a484a2ccf723efe8fd9c7b3e7a480f92a15c3810fb77dd26ea6a961",
+  "lightningcss-linux-arm64-musl@npm:1.33.0": "178d6a5c850a1d189f54846bae5ca2e5bfc65327088fed3a2710926d6605290a4d292d3a8a824633a1da010cd0b081ed97a4c9444ff59463794944070e969f48",
+  "lightningcss-linux-x64-gnu@npm:1.33.0": "f9388c8dda4b4ecbded0c7cf9db522d8d5c4b6b1a3c401648ca2353e302e8718e184f1989ec1fd4115a2d34649c4ab7dc1fbed4d6eff39669f16d1c3502ba514",
+  "lightningcss-linux-x64-musl@npm:1.33.0": "cf6d319780572dbeaaf4b20e91f03646da4f02aa685a608ef64947dfd484ff1e725d47b09d19276bd656a49f772a65cd1ac7b51be4ba138cf7d8945a9f65963c",
+  "lightningcss-win32-arm64-msvc@npm:1.33.0": "7b4b79ffdade793398df490683ae952293d332ab732cb778afa24a3bef1a44c4e71bc240c69da3fe5cf9a7d66dce1940358374a3677ad8656f30d89f2dd76349",
+  "lightningcss-win32-x64-msvc@npm:1.33.0": "8210ae52c54a72c2df4f7a4046d5db940a4424befb9de620a42732288f7b42c3873c5347427e814bf3826b9369d9d45fe2225ad42d9aea880f17432f723922d8",
+  "sass-embedded-all-unknown@npm:1.108.2": "27b8e8c619fd075b1755463e3de99cd479522acb97a1a5c0e8c0491a53ddeae019c98dfd2688709d72b1b1c83f58830b323e8168a9cc525d08c0f861cba0815c",
+  "sass-embedded-android-arm64@npm:1.108.2": "f12373fdc80e72f6527f802e46eaa127088392c9b77aef1c54a97a48031e6a4cab92861b4ffc4690faf11ba04bd3f5dd786be40588112dc279c51f7c23148c8b",
+  "sass-embedded-android-arm@npm:1.108.2": "b4cee04e054d0e8652441a810247db9698b8630a573b03f4f8981ee805e8dccdfadb4262ca84e1ec63606f8a39e2396bbaaf05b15ae5b1d6a27524c61250504a",
+  "sass-embedded-android-riscv64@npm:1.108.2": "a7250732a39db071cb83cd356131b0e80034c77836a674e50509e20308972ad08b8579e9b55960f5ce8be88a548c5905a074911a5a7847919450d0ce5f77b7b2",
+  "sass-embedded-android-x64@npm:1.108.2": "5c76d9c5a9c55c22b42f08416c5f9d75be86e77f3975d2e9f0b5f687576faecab203519a053c2d0dac31795f55d48c9f768734bafcedf6165acd3021a32e1400",
+  "sass-embedded-darwin-arm64@npm:1.108.2": "4fd673322a0643c343662e0eccff0aea548bf742dfaf565612605089f39d94b5d105e47c90be153c18c0c2e32292da4038680f7ef5ec80228cae5de2b45bcb14",
+  "sass-embedded-darwin-x64@npm:1.108.2": "7b7a978fa31627ce3fb1d4cb83caa631e901c9d29d7ac3bb96fcdd6a889193fc26cb1dc9231aa93c5933f7a15ce493c136cfb3791ca8e603f95c962bb6dcf178",
+  "sass-embedded-linux-arm64@npm:1.108.2": "c8eb83c4caf86c78ba567f1380a7990700bfbd1c0896be9c717fd746fc925c38196dbadeca2df0d56b93f2b29a6b6668132600adaf7544c18c383413973812a3",
+  "sass-embedded-linux-arm@npm:1.108.2": "cd403090859e67dfe6889728e7b4d0da37f4ae81c8d7471a4f5ba13300d57e9197d65d115b65b8003f99955723fd7be31665e8c488df920e3c43500080cff93a",
+  "sass-embedded-linux-musl-arm64@npm:1.108.2": "d77a99bb6ff2cd53718f0a5ea8c69e3e0f76e3ea673e27924dd8db4de2e8e2caa4dc8f24595b6bc5382674c8c09eb912229ae8a518c2284a858b79b18e0841c1",
+  "sass-embedded-linux-musl-arm@npm:1.108.2": "9d352d59341ad1a6a4ec4e920c1b23d8e87f07458981215ef9bab908c1d5b0b2cb77f1fafe76553cd9e2f843c721b301bb5e77f40d98e1d18885e73a8e42954c",
+  "sass-embedded-linux-musl-riscv64@npm:1.108.2": "e36a559a3a6b3b9dbf86f8929a33c18dfe1773470057c1a5af3d4d1a94a3d74154ad0c4d0b1555f72be82d60af516df8cddeff0815ea94450bf2eba31ddc4df7",
+  "sass-embedded-linux-musl-x64@npm:1.108.2": "c152b5b003ad7d28203ecf9b7952636900d9b5d20c3ed55872b48b22fe54d3de065231c351eae7897435c554a7c7a6d970cfb7c5803d956840e014e086e92337",
+  "sass-embedded-linux-riscv64@npm:1.108.2": "f863ed3fa13b8f20779b707ed164831ecba669725998890e7f94a0002646f404a18eae68be54807089403faee399a3f6ffc8419d05092f0c667e971ec3735946",
+  "sass-embedded-linux-x64@npm:1.108.2": "c5d089bf3fb12f4d4a8ba25adcb7a88b91aae217be3a4a281fb1c4fd868cac4f93ada5f60eab0bf600bb6e6e668b2d398db3ed8022021d5a6da1933ac5a2f093",
+  "sass-embedded-unknown-all@npm:1.108.2": "9137dd3adad26b41c06da75c253528979397400f912a9d37b09edbac1a08782ad83e96827b93298613945c045a355377d3908cb5f13d310983a0f9cb0b199e24",
+  "sass-embedded-win32-arm64@npm:1.108.2": "6b2d14d6fd739f77530c779758ceb069d9a04a91a615303b106941821ba0e19ed63613c22cce408f3c3867414bd8ef64e203c0328a17f85c096d99535b3799a6",
+  "sass-embedded-win32-x64@npm:1.108.2": "d15668ab4791354ef407ae8e9a7f1b56e5cf284bcb9fed54b82d498c7c50217b71f7f76e17e1fc20e25c71b3ee5d24776a3cc504b119f4cbc3ec2547c86a279e"
 }
diff --git a/pkgs/by-name/ma/manyfold/package.nix b/pkgs/by-name/ma/manyfold/package.nix
index 3758db04d82d..e6c0dbcefee6 100644
--- a/pkgs/by-name/ma/manyfold/package.nix
+++ b/pkgs/by-name/ma/manyfold/package.nix
@@ -12,11 +12,11 @@
   runCommand,
   stdenvNoCC,
   writeTextDir,
-  yarn-berry_3,
+  yarn-berry_4,
   nixosTests,
 }:
 let
-  yarn-berry = yarn-berry_3;
+  yarn-berry = yarn-berry_4;
   ruby = ruby_3_4;
   lockfile = runCommand "Gemfile.lock" { } ''
     sed -E 's/ruby [0-9]+\.[0-9]+\.[0-9]+/ruby ${ruby.version}/' ${./Gemfile.lock} > $out
@@ -45,7 +45,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "manyfold";
-  version = "0.154.1";
+  version = "0.154.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -54,7 +54,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "manyfold3d";
     repo = "manyfold";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IXa8GZ72VoZjgPPbr2IBG/M90kaGSO1VxwltWJ+AjbM=";
+    hash = "sha256-ib8hDDrGoE/+8BtOK0IlBA5TaT2LbtlIw7MKsGLw6OQ=";
   };
 
   prePatch = ''
@@ -84,7 +84,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-je/ZAdkrWmAONl4Jp/R5Xx6ecMRS2ITX1cXY3YoS7rE=";
+    hash = "sha256-17qjVhgZnJCugtXOC26XuR1NGdRdAZKMMbdoVo32XCE=";
   };
 
   # dynamically loaded by ruby gems
diff --git a/pkgs/by-name/ma/manyfold/update.sh b/pkgs/by-name/ma/manyfold/update.sh
index 7c0f8d4d2b21..967d5ce1da92 100755
--- a/pkgs/by-name/ma/manyfold/update.sh
+++ b/pkgs/by-name/ma/manyfold/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-update bundix bundler pkgs.nixfmt yarn-berry_3.yarn-berry-fetcher nix-prefetch-git ruby_3_4
+#!nix-shell -i bash -p nix-update bundix bundler pkgs.nixfmt yarn-berry_4.yarn-berry-fetcher nix-prefetch-git ruby_3_4
 
 set -eux
 
