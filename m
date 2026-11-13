From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] manyfold: 0.134.0 -> 0.153.0
Date: Fri, 13 Nov 2026 13:08:40 +0000
Message-ID: <587670.patch.7d3602463002@nixpkgs.nixlore.dev>
In-Reply-To: <587670@nixpkgs.nixlore.dev>
References: <587670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587670/commits/7d3602463002947af92d59d6e141571242939b9c
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manyfold/Gemfile             |  119 +-
 pkgs/by-name/ma/manyfold/Gemfile.lock        | 1076 +++++++++--------
 pkgs/by-name/ma/manyfold/gemset.nix          | 1130 +++++++++---------
 pkgs/by-name/ma/manyfold/missing-hashes.json |  140 ++-
 pkgs/by-name/ma/manyfold/package.nix         |   31 +-
 pkgs/by-name/ma/manyfold/update.sh           |    5 +-
 6 files changed, 1336 insertions(+), 1165 deletions(-)

diff --git a/pkgs/by-name/ma/manyfold/Gemfile b/pkgs/by-name/ma/manyfold/Gemfile
index 320d5f880d66..fa9deaed23c7 100644
--- a/pkgs/by-name/ma/manyfold/Gemfile
+++ b/pkgs/by-name/ma/manyfold/Gemfile
@@ -4,16 +4,13 @@ git_source(:github) { |repo| "https://github.com/#{repo}.git" }
 ruby file: ".ruby-version"
 
 # Bundle edge Rails instead: gem 'rails', github: 'rails/rails'
-gem "rails", "~> 8.0.4"
+gem "rails", "8.1.4"
 # Use Puma as the app server
-gem "puma", "~> 7.2"
-# Deliver assets with Propshaft
-gem "propshaft", "~> 1.3"
-# Bundle and transpile JavaScript [https://github.com/rails/jsbundling-rails]
-gem "jsbundling-rails"
-gem "cssbundling-rails", "~> 1.4"
+gem "puma", "~> 8.0"
+# Bundle and deliver assets
+gem "vite_rails", "~> 3.11"
 # Build JSON APIs with ease. Read more: https://github.com/rails/jbuilder
-gem "jbuilder", "~> 2.14"
+gem "jbuilder", "~> 2.15"
 # Use Redis adapter to run Action Cable in production
 gem "redis", "~> 5.4"
 # Use Active Model has_secure_password
@@ -28,22 +25,31 @@ gem "acts-as-taggable-on", "~> 13.0"
 gem "ffi-libarchive", "~> 1.1"
 
 # Reduces boot times through caching; required in config/boot.rb
-gem "bootsnap", "~> 1.23", require: false
+gem "bootsnap", "~> 1.26", require: false
 
 # Database adapters
-gem "activerecord-enhancedsqlite3-adapter", "~> 0.8"
-group :production do
+# All are installed by default, but you can exclude ones you don't want with bundler.
+# e.g. `bundle install --without="postgres mysql"` or `bundle config set without "postgres mysql"`
+group :sqlite3 do
+  gem "sqlite3", "~> 2.9"
+  gem "sqlite3_ar_regexp", "~> 3.0"
+end
+group :mysql do
   gem "mysql2", "~> 0.5"
-  gem "pg", "~> 1.6"
+end
+group :postgres do
+  gem "pg", "~> 1.7"
+  gem "pghero", "~> 4.0"
+  gem "pg_query", "~> 6.2"
 end
 
 group :development, :test do
   # Call 'byebug' anywhere in the code to stop execution and get a debugger console
-  gem "byebug", platforms: [:mri, :mingw, :x64_mingw]
+  gem "byebug", platforms: [:mri, :windows]
   gem "rspec-rails"
-  gem "standard", "~> 1.54"
+  gem "standard", "~> 1.57"
   gem "factory_bot"
-  gem "faker", "~> 3.6"
+  gem "faker", "~> 3.8"
   gem "guard", "~> 2.20"
   gem "guard-rspec", "~> 4.7"
   gem "database_cleaner-active_record", "~> 2.2"
@@ -57,15 +63,21 @@ group :development, :test do
   gem "rubocop-pundit", github: "manyfold3d/rubocop-pundit", require: false
   gem "rubyzip", "~> 2.4"
   gem "i18n-tasks", "~> 1.1"
-  gem "simplecov", "~> 0.22", require: false
+  gem "simplecov", "~> 1.3", require: false
   gem "simplecov-cobertura", require: false
-  gem "with_model", "~> 2.2"
+  gem "with_model", "~> 2.5"
   gem "vcr", "~> 6.4"
 
   # system tests and custom screenshots
   gem "capybara"
   gem "capybara-screenshot", github: "el-cms/capybara-screenshot", branch: "custom-prefixes"
   gem "selenium-webdriver"
+
+  # Documentation
+  gem "yard-activerecord", "~> 0.0.17"
+  gem "yard-activesupport-concern", "~> 0.0.1"
+  gem "yard-lint", "~> 1.12"
+  gem "rubocop-yard", "~> 1.3"
 end
 
 group :development do
@@ -78,31 +90,29 @@ group :development do
 end
 
 # Windows does not include zoneinfo files, so bundle the tzinfo-data gem
-gem "tzinfo-data", platforms: [:mingw, :mswin, :x64_mingw, :jruby]
+gem "tzinfo-data", platforms: [:windows, :jruby]
 
 gem "cocooned", "~> 3.0"
 
-gem "public_suffix", "~> 6.0"
+gem "public_suffix", "~> 7.0"
 
 gem "activerecord-nulldb-adapter", "~> 1.2"
 
-gem "memoist", "~> 0.16"
+gem "memo_wise", "~> 1.13"
 gem "stopwords-filter2", require: "stopwords"
 
 gem "devise", "~> 5.0"
 
 gem "data_migrate", "~> 11.3"
 
-gem "rails-settings-cached", "~> 2.9"
+gem "rails-settings-cached", "~> 2.10"
 
-gem "kaminari", "~> 1.2"
+gem "pagy", "~> 43.8"
 
-gem "lograge", "~> 0.14"
+gem "lograge", "~> 0.15"
 
 gem "acts_as_favoritor", "~> 6.0"
 
-gem "sqlite3_ar_regexp", "~> 3.0"
-
 gem "mittsu", "~> 0.5"
 gem "mittsu-mesh_analysis"
 gem "mittsu-3mf"
@@ -128,33 +138,34 @@ gem "rolify", "~> 6.0"
 
 gem "letter_opener", "~> 1.10", group: :development
 
-gem "sidekiq", "~> 8.0"
+gem "sidekiq", "~> 8.1"
+gem "gitlab-sidekiq-fetcher", require: "sidekiq-reliable-fetch", git: "https://github.com/DocSpring/sidekiq-reliable-fetch.git"
 
 # gem "sidekiq-failures", "~> 1.0"
 gem "activejob-status", "~> 1.0"
 
-gem "brakeman", "~> 8.0"
+gem "brakeman", "~> 8.1"
 
 gem "i18n_data", "~> 1.1"
-gem "bullet", "~> 8.1", group: :development
+gem "bullet", "~> 8.3", group: :development
 
 gem "logstash-event", "~> 1.2"
 
 gem "climate_control", "~> 1.2", group: :test
 
-gem "sys-filesystem", "~> 1.5"
-gem "shrine", "~> 3.6"
+gem "sys-filesystem", "~> 1.6"
+gem "shrine", "~> 3.10"
 gem "tus-server", "~> 2.3"
-gem "shrine-tus", "~> 2.1"
+gem "shrine-tus", "~> 3.0"
 
-gem "aws-sdk-s3", "< 1.216"
+gem "aws-sdk-s3", "< 1.234"
 
 gem "better_content_security_policy", "~> 0.1"
 
 gem "devise_zxcvbn", "~> 6.0"
 
-gem "federails", git: "https://gitlab.com/experimentslabs/federails.git", branch: "main"
-gem "federails-moderation", "~> 0.3"
+gem "fedipub", "~> 0.10"
+gem "fedipub-moderation", "~> 0.5"
 gem "caber", github: "manyfold3d/caber"
 gem "fasp_client", "~> 0.6"
 
@@ -165,25 +176,22 @@ gem "kramdown", "~> 2.5"
 gem "omniauth", "~> 2.1"
 gem "omniauth_openid_connect", "~> 0.8"
 
-gem "sidekiq-cron", "~> 2.3"
+gem "sidekiq-cron", "~> 2.4"
 
 group :development, :production do
-  gem "sys-cpu", "~> 1.2"
+  gem "sys-cpu", "~> 1.3"
   gem "get_process_mem", "~> 1.0"
   gem "rails_performance", "~> 1.6"
   gem "redis-namespace"
 end
 
-gem "pghero", "~> 3.7"
-gem "pg_query", "~> 6.2"
-
 gem "to_regexp", "~> 0.2"
 
-gem "activejob-uniqueness", "~> 0.4", require: "active_job/uniqueness/sidekiq_patch"
+gem "activejob-unique", "~> 0.5"
 
-gem "job-iteration", "~> 1.12"
+gem "job-iteration", "~> 1.15"
 gem "rswag", "~> 2.17"
-gem "warning", "~> 1.5"
+gem "warning", "~> 1.6"
 
 gem "rack-cors", "~> 3.0"
 
@@ -199,35 +207,40 @@ gem "turbo-rails", "~> 2.0.23"
 
 gem "stimulus-rails", "~> 1.3.4"
 
-gem "scoped_search", "~> 4.3"
+gem "scoped_search", "~> 5.0"
 
-gem "altcha-rails", "~> 0.0.6"
+gem "altcha-rails", "~> 0.1.0"
 
 gem "reverse_markdown", "~> 3.0"
 
-gem "graphlient", "~> 0.8.0"
+gem "graphlient", "~> 0.9.0"
 
-gem "webmock", "~> 3.26", group: :test
+gem "webmock", "~> 3.34", group: :test
 
 gem "image_processing"
+gem "mini_magick"
 
 gem "csv", "~> 3.3"
 
-gem "arel_extensions", "~> 2.4"
+gem "arel_extensions", "~> 2.5"
 
 gem "assimp-ffi", git: "https://github.com/Kerilk/assimp-ruby.git"
 
-gem "yard-lint", "~> 1.4", group: :development
-
-gem "zaru", "~> 1.0"
+gem "zaru", "~> 1.1"
 
 # v3 causes us problems
-gem "connection_pool", ">= 2.2.5", "< 3.0"
+gem "connection_pool", ">= 2.2.5", "< 4.0"
 
-gem "noticed", "~> 3.0"
+gem "noticed", "~> 3.1"
 
 gem "devise_invitable", "~> 2.0"
 
 gem "user_agent_parser", "~> 2.21"
 
-gem "marcel", "~> 1.1"
+gem "marcel", "~> 1.2"
+
+gem "naturally", "~> 2.3"
+
+gem "rouge", "~> 5.1"
+
+gem "faraday-multipart", "~> 1.2"
diff --git a/pkgs/by-name/ma/manyfold/Gemfile.lock b/pkgs/by-name/ma/manyfold/Gemfile.lock
index c1eb934b2aaf..74a2a19f23f4 100644
--- a/pkgs/by-name/ma/manyfold/Gemfile.lock
+++ b/pkgs/by-name/ma/manyfold/Gemfile.lock
@@ -1,3 +1,11 @@
+GIT
+  remote: https://github.com/DocSpring/sidekiq-reliable-fetch.git
+  revision: c83c089b3e18ff14322b92b7c0fba0cf3bc8e538
+  specs:
+    gitlab-sidekiq-fetcher (0.9.0)
+      json (>= 2.5)
+      sidekiq (>= 6.1)
+
 GIT
   remote: https://github.com/Kerilk/assimp-ruby.git
   revision: a36639b60556dcd9982e6305089fe32e6d716d6a
@@ -28,47 +36,34 @@ GIT
     rubocop-pundit (0.1.0)
       rubocop
 
-GIT
-  remote: https://gitlab.com/experimentslabs/federails.git
-  revision: 43d68af7e3c3577d705a87ec586dde7913fa57c7
-  branch: main
-  specs:
-    federails (0.7.0)
-      faraday
-      faraday-follow_redirects
-      jbuilder (~> 2.7)
-      json-ld (>= 3.2.0)
-      json-ld-preloaded (>= 3.2.0)
-      kaminari (>= 1.2.0)
-      pundit (>= 2.3.0)
-      rails (>= 7.0.4)
-
 GEM
   remote: https://rubygems.org/
   specs:
-    actioncable (8.0.4)
-      actionpack (= 8.0.4)
-      activesupport (= 8.0.4)
+    action_text-trix (2.1.19)
+      railties
+    actioncable (8.1.4)
+      actionpack (= 8.1.4)
+      activesupport (= 8.1.4)
       nio4r (~> 2.0)
       websocket-driver (>= 0.6.1)
       zeitwerk (~> 2.6)
-    actionmailbox (8.0.4)
-      actionpack (= 8.0.4)
-      activejob (= 8.0.4)
-      activerecord (= 8.0.4)
-      activestorage (= 8.0.4)
-      activesupport (= 8.0.4)
+    actionmailbox (8.1.4)
+      actionpack (= 8.1.4)
+      activejob (= 8.1.4)
+      activerecord (= 8.1.4)
+      activestorage (= 8.1.4)
+      activesupport (= 8.1.4)
       mail (>= 2.8.0)
-    actionmailer (8.0.4)
-      actionpack (= 8.0.4)
-      actionview (= 8.0.4)
-      activejob (= 8.0.4)
-      activesupport (= 8.0.4)
+    actionmailer (8.1.4)
+      actionpack (= 8.1.4)
+      actionview (= 8.1.4)
+      activejob (= 8.1.4)
+      activesupport (= 8.1.4)
       mail (>= 2.8.0)
       rails-dom-testing (~> 2.2)
-    actionpack (8.0.4)
-      actionview (= 8.0.4)
-      activesupport (= 8.0.4)
+    actionpack (8.1.4)
+      actionview (= 8.1.4)
+      activesupport (= 8.1.4)
       nokogiri (>= 1.8.5)
       rack (>= 2.2.4)
       rack-session (>= 1.0.1)
@@ -76,53 +71,51 @@ GEM
       rails-dom-testing (~> 2.2)
       rails-html-sanitizer (~> 1.6)
       useragent (~> 0.16)
-    actiontext (8.0.4)
-      actionpack (= 8.0.4)
-      activerecord (= 8.0.4)
-      activestorage (= 8.0.4)
-      activesupport (= 8.0.4)
+    actiontext (8.1.4)
+      action_text-trix (~> 2.1.15)
+      actionpack (= 8.1.4)
+      activerecord (= 8.1.4)
+      activestorage (= 8.1.4)
+      activesupport (= 8.1.4)
       globalid (>= 0.6.0)
       nokogiri (>= 1.8.5)
-    actionview (8.0.4)
-      activesupport (= 8.0.4)
+    actionview (8.1.4)
+      activesupport (= 8.1.4)
       builder (~> 3.1)
       erubi (~> 1.11)
       rails-dom-testing (~> 2.2)
       rails-html-sanitizer (~> 1.6)
-    activejob (8.0.4)
-      activesupport (= 8.0.4)
+    activejob (8.1.4)
+      activesupport (= 8.1.4)
       globalid (>= 0.3.6)
     activejob-status (1.0.2)
       activejob (>= 6.0)
       activesupport (>= 6.0)
-    activejob-uniqueness (0.4.0)
-      activejob (>= 4.2, < 8.1)
+    activejob-unique (0.5.1)
+      activejob (>= 7.1, < 8.2)
       redlock (>= 2.0, < 3)
-    activemodel (8.0.4)
-      activesupport (= 8.0.4)
-    activerecord (8.0.4)
-      activemodel (= 8.0.4)
-      activesupport (= 8.0.4)
+    activemodel (8.1.4)
+      activesupport (= 8.1.4)
+    activerecord (8.1.4)
+      activemodel (= 8.1.4)
+      activesupport (= 8.1.4)
       timeout (>= 0.4.0)
-    activerecord-enhancedsqlite3-adapter (0.8.0)
-      activerecord (>= 7.1)
-      sqlite3 (>= 1.6)
     activerecord-nulldb-adapter (1.2.2)
       activerecord (>= 6.1, < 8.2)
-    activestorage (8.0.4)
-      actionpack (= 8.0.4)
-      activejob (= 8.0.4)
-      activerecord (= 8.0.4)
-      activesupport (= 8.0.4)
+    activestorage (8.1.4)
+      actionpack (= 8.1.4)
+      activejob (= 8.1.4)
+      activerecord (= 8.1.4)
+      activesupport (= 8.1.4)
       marcel (~> 1.0)
-    activesupport (8.0.4)
+    activesupport (8.1.4)
       base64
-      benchmark (>= 0.3)
       bigdecimal
       concurrent-ruby (~> 1.0, >= 1.3.1)
       connection_pool (>= 2.2.5)
       drb
       i18n (>= 1.6, < 2)
+      json
       logger (>= 1.4.2)
       minitest (>= 5.1)
       securerandom (>= 0.3)
@@ -133,17 +126,18 @@ GEM
       zeitwerk (>= 2.4, < 3.0)
     acts_as_favoritor (6.0.2)
       activerecord (>= 5.0)
-    addressable (2.8.8)
+    addressable (2.9.0)
       public_suffix (>= 2.0.2, < 8.0)
     aes_key_wrap (1.1.0)
-    altcha-rails (0.0.6)
-    arel_extensions (2.4.0)
+    altcha-rails (0.1.0)
+      base64 (~> 0.2)
+    arel_extensions (2.5.0)
       activerecord (>= 6.0)
     ast (2.4.3)
     attr_required (1.0.2)
     aws-eventstream (1.4.0)
-    aws-partitions (1.1222.0)
-    aws-sdk-core (3.243.0)
+    aws-partitions (1.1294.0)
+    aws-sdk-core (3.257.0)
       aws-eventstream (~> 1, >= 1.3.0)
       aws-partitions (~> 1, >= 1.992.0)
       aws-sigv4 (~> 1.9)
@@ -151,19 +145,19 @@ GEM
       bigdecimal
       jmespath (~> 1, >= 1.6.1)
       logger
-    aws-sdk-kms (1.122.0)
-      aws-sdk-core (~> 3, >= 3.241.4)
+      rexml (~> 3.4, >= 3.4.2)
+    aws-sdk-kms (1.132.0)
+      aws-sdk-core (~> 3, >= 3.256.0)
       aws-sigv4 (~> 1.5)
-    aws-sdk-s3 (1.215.0)
-      aws-sdk-core (~> 3, >= 3.243.0)
+    aws-sdk-s3 (1.233.2)
+      aws-sdk-core (~> 3, >= 3.256.0)
       aws-sdk-kms (~> 1)
       aws-sigv4 (~> 1.5)
     aws-sigv4 (1.12.1)
       aws-eventstream (~> 1, >= 1.0.2)
     base64 (0.3.0)
     bcp47_spec (0.2.1)
-    bcrypt (3.1.21)
-    benchmark (0.5.0)
+    bcrypt (3.1.22)
     better_content_security_policy (0.1.4)
       rails (>= 5.0.0)
     better_html (2.2.0)
@@ -176,13 +170,13 @@ GEM
     bigdecimal (3.3.1)
     bindata (2.5.1)
     bindex (0.8.1)
-    bootsnap (1.23.0)
-      msgpack (~> 1.2)
-    brakeman (8.0.4)
+    bootsnap (1.26.0)
+      msgpack (~> 1.5)
+    brakeman (8.1.0)
       racc
     browser (6.2.0)
     builder (3.3.0)
-    bullet (8.1.0)
+    bullet (8.3.0)
       activesupport (>= 3.0.0)
       uniform_notifier (~> 1.11)
     byebug (13.0.0)
@@ -196,27 +190,25 @@ GEM
       rack-test (>= 0.6.3)
       regexp_parser (>= 1.5, < 3.0)
       xpath (~> 3.2)
-    cgi (0.4.2)
+    cgi (0.5.2)
     childprocess (5.1.0)
       logger (~> 1.5)
     chunky_png (1.4.0)
     climate_control (1.2.0)
-    cocooned (3.0.0)
+    cocooned (3.0.1)
       rails (>= 7.2, < 8.2)
     coderay (1.1.3)
-    concurrent-ruby (1.3.6)
-    connection_pool (2.5.5)
+    concurrent-ruby (1.3.8)
+    connection_pool (3.0.2)
     content_disposition (1.0.0)
     crack (1.0.1)
       bigdecimal
       rexml
-    crass (1.0.6)
+    crass (1.0.7)
     cronex (0.15.0)
       tzinfo
       unicode (>= 0.4.4.5)
-    cssbundling-rails (1.4.3)
-      railties (>= 6.0.0)
-    csv (3.3.5)
+    csv (3.3.6)
     data_migrate (11.3.1)
       activerecord (>= 6.1)
       railties (>= 6.1)
@@ -225,36 +217,37 @@ GEM
       database_cleaner-core (~> 2.0)
     database_cleaner-core (2.0.1)
     date (3.5.1)
-    devise (5.0.2)
+    devise (5.0.4)
       bcrypt (~> 3.0)
       orm_adapter (~> 0.1)
       railties (>= 7.0)
       responders
       warden (~> 1.2.3)
-    devise_invitable (2.0.11)
+    devise_invitable (2.0.14)
       actionmailer (>= 5.0)
       devise (>= 4.6)
     devise_zxcvbn (6.0.0)
       devise
       zxcvbn (~> 0.1.7)
     diff-lcs (1.6.2)
-    docile (1.4.1)
     domain_name (0.6.20240107)
-    doorkeeper (5.9.0)
+    doorkeeper (5.9.9)
       railties (>= 5)
-    doorkeeper-i18n (5.2.8)
+    doorkeeper-i18n (5.2.9)
       doorkeeper (>= 5.2)
     dotenv (3.2.0)
     dotenv-rails (3.2.0)
       dotenv (= 3.2.0)
       railties (>= 6.1)
-    down (5.4.2)
+    down (5.6.0)
       addressable (~> 2.8)
+      base64 (~> 0.3)
     drb (2.2.3)
+    dry-cli (1.4.1)
     ed25519 (1.4.0)
     email_validator (2.2.4)
       activemodel
-    erb (6.0.2)
+    erb (6.0.7)
     erb_lint (0.9.0)
       activesupport
       better_html (>= 2.0.1)
@@ -265,39 +258,53 @@ GEM
     erubi (1.13.1)
     et-orbi (1.4.0)
       tzinfo
-    factory_bot (6.5.6)
+    factory_bot (6.6.0)
       activesupport (>= 6.1.0)
-    faker (3.6.1)
+    faker (3.8.0)
       i18n (>= 1.8.11, < 2)
-    faraday (2.14.1)
+    faraday (2.14.4)
       faraday-net_http (>= 2.0, < 3.5)
       json
       logger
-    faraday-follow_redirects (0.4.0)
+    faraday-follow_redirects (0.5.0)
       faraday (>= 1, < 3)
-    faraday-net_http (3.4.2)
+    faraday-multipart (1.2.0)
+      multipart-post (~> 2.0)
+    faraday-net_http (3.4.4)
       net-http (~> 0.5)
     fasp_client (0.6.0)
       ed25519 (~> 1.4)
       linzer (~> 0.7)
       rails (~> 8.0)
-    federails-moderation (0.3.0)
-      federails (~> 0.4)
-      public_suffix (~> 6.0)
+    fedipub (0.10.0)
+      faraday
+      faraday-follow_redirects
+      jbuilder (~> 2.7)
+      json-ld (>= 3.2.0)
+      json-ld-preloaded (>= 3.2.0)
+      kaminari (>= 1.2.0)
+      linzer (~> 0.8)
+      ostruct (>= 0.6.3)
+      pundit (>= 2.3.0)
+      rails (>= 7.2.0)
+    fedipub-moderation (0.5.0)
+      fedipub (~> 0.9)
+      public_suffix (>= 6, < 8)
       rails (>= 7.2.2)
-    ffi (1.17.3)
-    ffi (1.17.3-x64-mingw-ucrt)
-    ffi (1.17.3-x86_64-darwin)
-    ffi (1.17.3-x86_64-linux-gnu)
-    ffi-compiler (1.3.2)
-      ffi (>= 1.15.5)
-      rake
+    ffi (1.17.4)
+    ffi (1.17.4-aarch64-linux-gnu)
+    ffi (1.17.4-aarch64-linux-musl)
+    ffi (1.17.4-arm64-darwin)
+    ffi (1.17.4-x64-mingw-ucrt)
+    ffi (1.17.4-x86_64-darwin)
+    ffi (1.17.4-x86_64-linux-gnu)
+    ffi (1.17.4-x86_64-linux-musl)
     ffi-libarchive (1.1.14)
       ffi (~> 1.0)
     fiber-storage (1.0.1)
     formatador (1.2.3)
       reline
-    forwardable (1.3.3)
+    forwardable (1.4.0)
     fugit (1.12.1)
       et-orbi (~> 1.4)
       raabro (~> 1.4)
@@ -311,31 +318,43 @@ GEM
       racc
       text (>= 1.3.0)
     glob (0.4.1)
-    globalid (1.3.0)
+    globalid (1.4.0)
       activesupport (>= 6.1)
-    google-protobuf (4.33.4)
+    google-protobuf (4.36.2)
+      bigdecimal
+      rake (~> 13.3)
+    google-protobuf (4.36.2-aarch64-linux-gnu)
+      bigdecimal
+      rake (~> 13.3)
+    google-protobuf (4.36.2-aarch64-linux-musl)
       bigdecimal
-      rake (>= 13)
-    google-protobuf (4.33.4-x64-mingw-ucrt)
+      rake (~> 13.3)
+    google-protobuf (4.36.2-arm64-darwin)
       bigdecimal
-      rake (>= 13)
-    google-protobuf (4.33.4-x86_64-darwin)
+      rake (~> 13.3)
+    google-protobuf (4.36.2-x64-mingw-ucrt)
       bigdecimal
-      rake (>= 13)
-    google-protobuf (4.33.4-x86_64-linux-gnu)
+      rake (~> 13.3)
+    google-protobuf (4.36.2-x86_64-darwin)
       bigdecimal
-      rake (>= 13)
-    graphlient (0.8.0)
+      rake (~> 13.3)
+    google-protobuf (4.36.2-x86_64-linux-gnu)
+      bigdecimal
+      rake (~> 13.3)
+    google-protobuf (4.36.2-x86_64-linux-musl)
+      bigdecimal
+      rake (~> 13.3)
+    graphlient (0.9.0)
       faraday (~> 2.0)
       graphql-client
-    graphql (2.5.16)
+    graphql (2.6.11)
       base64
       fiber-storage
       logger
     graphql-client (0.26.0)
       activesupport (>= 3.0)
       graphql (>= 1.13.0)
-    guard (2.20.1)
+    guard (2.20.2)
       formatador (>= 0.2.4)
       listen (>= 2.7, < 4.0)
       logger (~> 1.6)
@@ -355,15 +374,12 @@ GEM
     highline (3.1.2)
       reline
     htmlentities (4.4.2)
-    http (5.3.1)
-      addressable (~> 2.8)
+    http (6.0.4)
       http-cookie (~> 1.0)
-      http-form_data (~> 2.2)
-      llhttp-ffi (~> 0.5.0)
-    http-cookie (1.1.0)
+      llhttp (~> 0.6.1)
+    http-cookie (1.1.6)
       domain_name (~> 0.5)
-    http-form_data (2.3.0)
-    i18n (1.14.8)
+    i18n (1.15.2)
       concurrent-ruby (~> 1.0)
     i18n-js (4.2.4)
       glob (>= 0.4.0)
@@ -382,24 +398,20 @@ GEM
       terminal-table (>= 1.5.1)
     i18n_data (1.1.0)
       simple_po_parser (~> 1.1)
-    image_processing (1.14.0)
-      mini_magick (>= 4.9.5, < 6)
-      ruby-vips (>= 2.0.17, < 3)
-    io-console (0.8.2)
-    irb (1.17.0)
+    image_processing (2.2.0)
+    io-console (0.9.4)
+    irb (1.18.0)
       pp (>= 0.6.0)
       prism (>= 1.3.0)
       rdoc (>= 4.0.0)
       reline (>= 0.4.2)
-    jbuilder (2.14.1)
+    jbuilder (2.15.1)
       actionview (>= 7.0.0)
       activesupport (>= 7.0.0)
     jmespath (1.6.2)
-    job-iteration (1.12.0)
-      activejob (>= 6.1)
-    jsbundling-rails (1.3.1)
-      railties (>= 6.0.0)
-    json (2.18.1)
+    job-iteration (1.15.1)
+      activejob (>= 7.1)
+    json (3.1.0)
     json-canonicalization (1.0.0)
     json-jwt (1.17.0)
       activesupport (>= 4.2)
@@ -438,7 +450,7 @@ GEM
       rexml (>= 3.4.4)
     kramdown-parser-gfm (1.1.0)
       kramdown (~> 2.0)
-    language_server-protocol (3.17.0.5)
+    language_server-protocol (3.17.0.6)
     launchy (3.1.1)
       addressable (~> 2.8)
       childprocess (~> 5.0)
@@ -447,51 +459,45 @@ GEM
       launchy (>= 2.2, < 4)
     link_header (0.0.8)
     lint_roller (1.1.0)
-    linzer (0.7.7)
-      cgi (~> 0.4.2)
+    linzer (0.8.1)
+      cgi (>= 0.4.2, < 0.6.0)
       forwardable (~> 1.3, >= 1.3.3)
-      logger (~> 1.7, >= 1.7.0)
-      net-http (~> 0.6.0)
-      openssl (~> 3.0, >= 3.0.0)
-      rack (>= 2.2, < 4.0)
+      net-http (>= 0.6, < 0.10)
       starry (~> 0.2)
-      stringio (~> 3.1, >= 3.1.2)
       uri (~> 1.0, >= 1.0.2)
-    listen (3.10.0)
+    listen (3.10.1)
       logger
       rb-fsevent (~> 0.10, >= 0.10.3)
       rb-inotify (~> 0.9, >= 0.9.10)
-    llhttp-ffi (0.5.1)
-      ffi-compiler (~> 1.0)
-      rake (~> 13.0)
+    llhttp (0.6.2)
     locale (2.1.4)
     logger (1.7.0)
-    lograge (0.14.0)
+    lograge (0.15.1)
       actionpack (>= 4)
       activesupport (>= 4)
+      logger
       railties (>= 4)
       request_store (~> 1.0)
     logstash-event (1.2.02)
-    loofah (2.25.0)
+    loofah (2.25.2)
       crass (~> 1.0.2)
       nokogiri (>= 1.12.0)
     lumberjack (1.4.2)
-    mail (2.9.0)
+    mail (2.9.1)
       logger
       mini_mime (>= 0.1.1)
       net-imap
       net-pop
       net-smtp
-    marcel (1.1.0)
+    marcel (1.2.1)
     matrix (0.4.3)
-    memoist (0.16.2)
+    memo_wise (1.13.0)
     method_source (1.1.0)
-    mini_magick (5.2.0)
-      benchmark
+    mini_magick (5.4.0)
       logger
     mini_mime (1.1.5)
     mini_portile2 (2.8.9)
-    minitest (6.0.2)
+    minitest (6.0.6)
       drb (~> 2.0)
       prism (~> 1.5)
     mittsu (0.5.0)
@@ -502,34 +508,45 @@ GEM
       rubyzip (~> 2.3)
     mittsu-mesh_analysis (0.1.0)
       mittsu (~> 0.4)
-    msgpack (1.8.0)
-    multi_json (1.18.0)
+    msgpack (1.8.4)
+    multi_json (1.21.2)
+    multipart-post (2.4.1)
+    mutex_m (0.3.0)
     mysql2 (0.5.6)
     nanoid (2.0.0)
+    naturally (2.3.0)
     nenv (0.3.0)
-    net-http (0.6.0)
-      uri
-    net-imap (0.6.2)
+    net-http (0.9.1)
+      uri (>= 0.11.1)
+    net-imap (0.6.7)
       date
       net-protocol
     net-pop (0.1.2)
       net-protocol
-    net-protocol (0.2.2)
+    net-protocol (0.4.0)
       timeout
-    net-smtp (0.5.1)
+    net-smtp (0.5.2)
       net-protocol
     nio4r (2.7.5)
-    nokogiri (1.19.1)
+    nokogiri (1.19.4)
       mini_portile2 (~> 2.8.2)
       racc (~> 1.4)
-    nokogiri (1.19.1-x64-mingw-ucrt)
+    nokogiri (1.19.4-aarch64-linux-gnu)
+      racc (~> 1.4)
+    nokogiri (1.19.4-aarch64-linux-musl)
       racc (~> 1.4)
-    nokogiri (1.19.1-x86_64-darwin)
+    nokogiri (1.19.4-arm64-darwin)
       racc (~> 1.4)
-    nokogiri (1.19.1-x86_64-linux-gnu)
+    nokogiri (1.19.4-x64-mingw-ucrt)
       racc (~> 1.4)
-    noticed (3.0.0)
-      rails (>= 6.1.0)
+    nokogiri (1.19.4-x86_64-darwin)
+      racc (~> 1.4)
+    nokogiri (1.19.4-x86_64-linux-gnu)
+      racc (~> 1.4)
+    nokogiri (1.19.4-x86_64-linux-musl)
+      racc (~> 1.4)
+    noticed (3.1.0)
+      rails (>= 7.1.0)
     notiffany (0.1.3)
       nenv (~> 0.1)
       shellany (~> 0.0)
@@ -554,21 +571,28 @@ GEM
       tzinfo
       validate_url
       webfinger (~> 2.0)
-    openssl (3.3.2)
     orm_adapter (0.5.0)
     ostruct (0.6.3)
-    parallel (1.27.0)
-    parser (3.3.10.2)
+    pagy (43.8.0)
+      json
+      uri
+      yaml
+    parallel (2.3.0)
+    parser (3.3.12.0)
       ast (~> 2.4.1)
       racc
-    pg (1.6.3)
-    pg (1.6.3-x64-mingw-ucrt)
-    pg (1.6.3-x86_64-darwin)
-    pg (1.6.3-x86_64-linux)
-    pg_query (6.2.2)
-      google-protobuf (>= 3.25.3)
-    pghero (3.7.0)
-      activerecord (>= 7.1)
+    pg (1.7.0)
+    pg (1.7.0-aarch64-linux)
+    pg (1.7.0-aarch64-linux-musl)
+    pg (1.7.0-arm64-darwin)
+    pg (1.7.0-x64-mingw-ucrt)
+    pg (1.7.0-x86_64-darwin)
+    pg (1.7.0-x86_64-linux)
+    pg (1.7.0-x86_64-linux-musl)
+    pg_query (6.2.5)
+      google-protobuf (>= 4.34.0)
+    pghero (4.0.1)
+      activerecord (>= 7.2)
     phlex (2.4.1)
       refract (~> 1.0)
       zeitwerk (~> 2.7)
@@ -577,32 +601,25 @@ GEM
       railties (>= 7.1, < 9)
       zeitwerk (~> 2.7)
     polyglot (0.3.5)
-    pp (0.6.3)
+    pp (0.6.4)
       prettyprint
     prettyprint (0.2.0)
     prime (0.1.4)
       forwardable
       singleton
     prism (1.9.0)
-    propshaft (1.3.1)
-      actionpack (>= 7.0.0)
-      activesupport (>= 7.0.0)
-      rack
     pry (0.16.0)
       coderay (~> 1.1)
       method_source (~> 1.0)
       reline (>= 0.6.0)
-    psych (5.3.1)
-      date
-      stringio
-    public_suffix (6.0.2)
-    puma (7.2.0)
+    public_suffix (7.0.5)
+    puma (8.0.2)
       nio4r (~> 2.0)
     pundit (2.5.2)
       activesupport (>= 3.0.0)
     raabro (1.4.0)
     racc (1.8.1)
-    rack (3.2.5)
+    rack (3.2.7)
     rack-contrib (2.5.0)
       rack (< 4)
     rack-cors (3.0.0)
@@ -619,27 +636,29 @@ GEM
       base64 (>= 0.1.0)
       logger (>= 1.6.0)
       rack (>= 3.0.0, < 4)
-    rack-session (2.1.1)
+    rack-proxy (0.8.3)
+      rack
+    rack-session (2.1.2)
       base64 (>= 0.1.0)
       rack (>= 3.0.0)
     rack-test (2.2.0)
       rack (>= 1.3)
     rackup (2.3.1)
       rack (>= 3)
-    rails (8.0.4)
-      actioncable (= 8.0.4)
-      actionmailbox (= 8.0.4)
-      actionmailer (= 8.0.4)
-      actionpack (= 8.0.4)
-      actiontext (= 8.0.4)
-      actionview (= 8.0.4)
-      activejob (= 8.0.4)
-      activemodel (= 8.0.4)
-      activerecord (= 8.0.4)
-      activestorage (= 8.0.4)
-      activesupport (= 8.0.4)
+    rails (8.1.4)
+      actioncable (= 8.1.4)
+      actionmailbox (= 8.1.4)
+      actionmailer (= 8.1.4)
+      actionpack (= 8.1.4)
+      actiontext (= 8.1.4)
+      actionview (= 8.1.4)
+      activejob (= 8.1.4)
+      activemodel (= 8.1.4)
+      activerecord (= 8.1.4)
+      activestorage (= 8.1.4)
+      activesupport (= 8.1.4)
       bundler (>= 1.15.0)
-      railties (= 8.0.4)
+      railties (= 8.1.4)
     rails-controller-testing (1.0.5)
       actionpack (>= 5.0.1.rc1)
       actionview (>= 5.0.1.rc1)
@@ -648,22 +667,22 @@ GEM
       activesupport (>= 5.0.0)
       minitest
       nokogiri (>= 1.6)
-    rails-html-sanitizer (1.7.0)
-      loofah (~> 2.25)
+    rails-html-sanitizer (1.7.1)
+      loofah (~> 2.25, >= 2.25.2)
       nokogiri (>= 1.15.7, != 1.16.7, != 1.16.6, != 1.16.5, != 1.16.4, != 1.16.3, != 1.16.2, != 1.16.1, != 1.16.0.rc1, != 1.16.0)
     rails-i18n (8.0.1)
       i18n (>= 0.7, < 2)
       railties (>= 8.0.0, < 9)
-    rails-settings-cached (2.9.6)
-      activerecord (>= 5.0.0)
-      railties (>= 5.0.0)
+    rails-settings-cached (2.10.0)
+      activerecord (>= 7.0.0)
+      railties (>= 7.0.0)
     rails_performance (1.6.0)
       browser
       railties
       redis
-    railties (8.0.4)
-      actionpack (= 8.0.4)
-      activesupport (= 8.0.4)
+    railties (8.1.4)
+      actionpack (= 8.1.4)
+      activesupport (= 8.1.4)
       irb (~> 1.13)
       rackup (>= 1.0.0)
       rake (>= 12.2)
@@ -671,10 +690,14 @@ GEM
       tsort (>= 0.2)
       zeitwerk (~> 2.6)
     rainbow (3.1.1)
-    rake (13.3.1)
+    rake (13.4.2)
     rb-fsevent (0.11.2)
     rb-inotify (0.11.1)
       ffi (~> 1.0)
+    rbs (4.2.0)
+      logger
+      prism (>= 1.6.0)
+      tsort
     rdf (3.3.4)
       bcp47_spec (~> 0.2)
       bigdecimal (~> 3.1, >= 3.1.5)
@@ -682,15 +705,16 @@ GEM
       logger (~> 1.5)
       ostruct (~> 0.6)
       readline (~> 0.0)
-    rdoc (7.2.0)
+    rdoc (8.1.0)
       erb
-      psych (>= 4.0.0)
+      prism (>= 1.6.0)
+      rbs (>= 4.0.0)
       tsort
     readline (0.0.4)
       reline
     redis (5.4.1)
       redis-client (>= 0.22.0)
-    redis-client (0.26.2)
+    redis-client (0.30.1)
       connection_pool
     redis-namespace (1.11.0)
       redis (>= 4)
@@ -699,20 +723,22 @@ GEM
     refract (1.1.0)
       prism
       zeitwerk
-    regexp_parser (2.11.3)
-    reline (0.6.3)
+    regexp_parser (2.13.1)
+    reline (0.7.0)
       io-console (~> 0.5)
     request_store (1.7.0)
       rack (>= 1.4)
-    responders (3.2.0)
+    responders (3.2.1)
       actionpack (>= 7.0)
       railties (>= 7.0)
     reverse_markdown (3.0.2)
       nokogiri
     rexml (3.4.4)
-    roda (3.98.0)
+    roda (3.107.0)
       rack
     rolify (6.0.1)
+    rouge (5.1.0)
+      strscan (~> 3.1)
     rspec (3.13.2)
       rspec-core (~> 3.13.0)
       rspec-expectations (~> 3.13.0)
@@ -722,17 +748,17 @@ GEM
     rspec-expectations (3.13.5)
       diff-lcs (>= 1.2.0, < 2.0)
       rspec-support (~> 3.13.0)
-    rspec-mocks (3.13.7)
+    rspec-mocks (3.13.8)
       diff-lcs (>= 1.2.0, < 2.0)
       rspec-support (~> 3.13.0)
-    rspec-rails (8.0.3)
+    rspec-rails (8.0.4)
       actionpack (>= 7.2)
       activesupport (>= 7.2)
       railties (>= 7.2)
-      rspec-core (~> 3.13)
-      rspec-expectations (~> 3.13)
-      rspec-mocks (~> 3.13)
-      rspec-support (~> 3.13)
+      rspec-core (>= 3.13.0, < 5.0.0)
+      rspec-expectations (>= 3.13.0, < 5.0.0)
+      rspec-mocks (>= 3.13.0, < 5.0.0)
+      rspec-support (>= 3.13.0, < 5.0.0)
     rspec-support (3.13.7)
     rswag (2.17.0)
       rswag-api (= 2.17.0)
@@ -749,27 +775,27 @@ GEM
     rswag-ui (2.17.0)
       actionpack (>= 5.2, < 8.2)
       railties (>= 5.2, < 8.2)
-    rubocop (1.84.2)
-      json (~> 2.3)
+    rubocop (1.91.0)
+      json (>= 2.3)
       language_server-protocol (~> 3.17.0.2)
       lint_roller (~> 1.1.0)
-      parallel (~> 1.10)
+      parallel (>= 1.10)
       parser (>= 3.3.0.2)
       rainbow (>= 2.2.2, < 4.0)
       regexp_parser (>= 2.9.3, < 3.0)
       rubocop-ast (>= 1.49.0, < 2.0)
       ruby-progressbar (~> 1.7)
       unicode-display_width (>= 2.4.0, < 4.0)
-    rubocop-ast (1.49.0)
+    rubocop-ast (1.50.0)
       parser (>= 3.3.7.2)
       prism (~> 1.7)
-    rubocop-capybara (2.22.1)
+    rubocop-capybara (3.1.0)
       lint_roller (~> 1.1)
-      rubocop (~> 1.72, >= 1.72.1)
+      rubocop (~> 1.89)
     rubocop-factory_bot (2.28.0)
       lint_roller (~> 1.1)
       rubocop (~> 1.72, >= 1.72.1)
-    rubocop-i18n (3.2.3)
+    rubocop-i18n (3.3.0)
       lint_roller (~> 1.1)
       rubocop (>= 1.72.1)
     rubocop-performance (1.26.1)
@@ -782,79 +808,78 @@ GEM
       rack (>= 1.1)
       rubocop (>= 1.75.0, < 2.0)
       rubocop-ast (>= 1.44.0, < 2.0)
-    rubocop-rspec (3.9.0)
+    rubocop-rspec (3.10.2)
       lint_roller (~> 1.1)
-      rubocop (~> 1.81)
-    rubocop-rspec_rails (2.32.0)
+      regexp_parser (>= 2.0)
+      rubocop (~> 1.86, >= 1.86.2)
+    rubocop-rspec_rails (2.33.0)
       lint_roller (~> 1.1)
-      rubocop (~> 1.72, >= 1.72.1)
+      rubocop (~> 1.89)
       rubocop-rspec (~> 3.5)
+    rubocop-yard (1.3.0)
+      lint_roller
+      rubocop (~> 1.72)
+      yard
     ruby-progressbar (1.13.0)
-    ruby-vips (2.3.0)
-      ffi (~> 1.12)
-      logger
     rubyzip (2.4.1)
-    scoped_search (4.3.1)
-      activerecord (>= 4.2.0)
-    scout_apm (6.1.1)
+    scoped_search (5.0.0)
+      activerecord (>= 6.0)
+    scout_apm (6.3.1)
       parser
     securerandom (0.4.1)
-    selenium-webdriver (4.41.0)
+    selenium-webdriver (4.51.0)
       base64 (~> 0.2)
       logger (~> 1.4)
-      rexml (~> 3.2, >= 3.2.5)
       rubyzip (>= 1.2.2, < 4.0)
       websocket (~> 1.0)
     shellany (0.0.1)
-    shrine (3.6.0)
+    shrine (3.10.2)
       content_disposition (~> 1.0)
       down (~> 5.1)
-    shrine-tus (2.1.1)
+    shrine-tus (3.0.0)
       shrine (~> 3.2)
       shrine-url (~> 2.4)
-      tus-server (~> 2.0)
-    shrine-url (2.4.1)
+    shrine-url (2.4.2)
       down (~> 5.0)
-      http (>= 3.2, < 6)
-      shrine (>= 3.0.0.rc, < 4)
-    sidekiq (8.0.10)
-      connection_pool (>= 2.5.0)
-      json (>= 2.9.0)
-      logger (>= 1.6.2)
-      rack (>= 3.1.0)
-      redis-client (>= 0.23.2)
-    sidekiq-cron (2.3.1)
+      http (>= 3.2)
+      shrine (~> 3.0)
+    sidekiq (8.1.7)
+      connection_pool (>= 3.0.0)
+      json (>= 2.16.0)
+      logger (>= 1.7.0)
+      rack (>= 3.2.0)
+      redis-client (>= 0.29.0)
+    sidekiq-cron (2.4.0)
       cronex (>= 0.13.0)
       fugit (~> 1.8, >= 1.11.1)
       globalid (>= 1.0.1)
       sidekiq (>= 6.5.0)
     simple_po_parser (1.1.6)
-    simplecov (0.22.0)
-      docile (~> 1.1)
-      simplecov-html (~> 0.11)
-      simplecov_json_formatter (~> 0.1)
-    simplecov-cobertura (3.1.0)
+    simplecov (1.3.2)
+    simplecov-cobertura (4.0.0)
       rexml
-      simplecov (~> 0.19)
-    simplecov-html (0.13.2)
-    simplecov_json_formatter (0.1.4)
+      simplecov (~> 1.0)
     singleton (0.3.0)
     smart_properties (1.17.0)
     spdx (4.1.5)
       treetop (~> 1.6)
-    spring (4.4.2)
-    sqlite3 (2.8.1)
+    spring (4.7.0)
+    sqlite3 (2.10.0)
       mini_portile2 (~> 2.8.0)
-    sqlite3 (2.8.1-x64-mingw-ucrt)
-    sqlite3 (2.8.1-x86_64-darwin)
-    sqlite3 (2.8.1-x86_64-linux-gnu)
+    sqlite3 (2.10.0-aarch64-linux-gnu)
+    sqlite3 (2.10.0-aarch64-linux-musl)
+    sqlite3 (2.10.0-arm64-darwin)
+    sqlite3 (2.10.0-x64-mingw-ucrt)
+    sqlite3 (2.10.0-x86_64-darwin)
+    sqlite3 (2.10.0-x86_64-linux-gnu)
+    sqlite3 (2.10.0-x86_64-linux-musl)
     sqlite3_ar_regexp (3.0.0)
       activerecord (>= 6.0)
       sqlite3 (>= 1.4)
-    standard (1.54.0)
+    standard (1.57.0)
       language_server-protocol (~> 3.17.0.2)
       lint_roller (~> 1.0)
-      rubocop (~> 1.84.0)
+      rubocop (~> 1.91.0)
       standard-custom (~> 1.0.0)
       standard-performance (~> 1.8)
     standard-custom (1.0.2)
@@ -869,21 +894,24 @@ GEM
       railties (>= 6.0.0)
     stopwords-filter2 (0.1.0)
     string-similarity (2.1.0)
-    stringio (3.2.0)
+    strscan (3.1.8)
     swd (2.0.3)
       activesupport (>= 3)
       attr_required (>= 0.0.5)
       faraday (~> 2.0)
       faraday-follow_redirects
-    sys-cpu (1.2.0)
+    sys-cpu (1.3.0)
       ffi (~> 1.1)
-    sys-filesystem (1.5.5)
+    sys-cpu (1.3.0-universal-mingw32)
+      ffi (~> 1.1)
+      win32ole
+    sys-filesystem (1.6.0)
       ffi (~> 1.1)
     terminal-table (4.0.0)
       unicode-display_width (>= 1.1.1, < 4)
     text (1.3.1)
     thor (1.5.0)
-    timeout (0.6.0)
+    timeout (0.6.1)
     to_regexp (0.2.1)
     translation (1.41)
       gettext (~> 3.2, >= 3.2.5, <= 3.4.9)
@@ -901,20 +929,29 @@ GEM
     tzinfo-data (1.2025.2)
       tzinfo (>= 1.0.0)
     unicode (0.4.4.5)
-    unicode-display_width (3.2.0)
-      unicode-emoji (~> 4.1)
-    unicode-emoji (4.2.0)
-    uniform_notifier (1.18.0)
-    uri (1.1.1)
+    unicode-display_width (3.3.0)
+      unicode-emoji (~> 4.3)
+    unicode-emoji (4.3.0)
+    uniform_notifier (1.18.1)
+    uri (1.1.2)
     user_agent_parser (2.21.0)
     useragent (0.16.11)
     validate_url (1.0.15)
       activemodel (>= 3.0.0)
       public_suffix
     vcr (6.4.0)
+    vite_rails (3.11.1)
+      railties (>= 5.1, < 9)
+      vite_ruby (~> 3.0, >= 3.2.2)
+    vite_ruby (3.10.2)
+      dry-cli (>= 0.7, < 2)
+      logger (~> 1.6)
+      mutex_m
+      rack-proxy (~> 0.6, >= 0.6.1)
+      zeitwerk (~> 2.2)
     warden (1.2.9)
       rack (>= 2.0.9)
-    warning (1.5.0)
+    warning (1.6.0)
     web-console (4.3.0)
       actionview (>= 8.0.0)
       bindex (>= 0.4.0)
@@ -923,56 +960,65 @@ GEM
       activesupport
       faraday (~> 2.0)
       faraday-follow_redirects
-    webmock (3.26.1)
+    webmock (3.34.0)
       addressable (>= 2.8.0)
       crack (>= 0.3.2)
       hashdiff (>= 0.4.0, < 2.0.0)
     websocket (1.2.11)
-    websocket-driver (0.8.0)
+    websocket-driver (0.8.2)
       base64
       websocket-extensions (>= 0.1.0)
     websocket-extensions (0.1.5)
-    with_model (2.2.0)
-      activerecord (>= 7.0)
+    win32ole (1.9.3)
+    with_model (2.5.0)
+      activerecord (>= 8.0)
     xpath (3.2.0)
       nokogiri (~> 1.8)
-    yard (0.9.38)
-    yard-lint (1.4.0)
+    yaml (0.4.0)
+    yard (0.9.45)
+    yard-activerecord (0.0.17)
+      activesupport
+      yard (>= 0.8.3)
+    yard-activesupport-concern (0.0.1)
+      yard (>= 0.8)
+    yard-lint (1.12.0)
       yard (~> 0.9)
       zeitwerk (~> 2.6)
-    zaru (1.0.1)
-    zeitwerk (2.7.5)
+    zaru (1.1)
+    zeitwerk (2.8.3)
     zxcvbn (0.1.10)
 
 PLATFORMS
+  aarch64-linux
+  aarch64-linux-musl
+  arm64-darwin
   ruby
   x64-mingw-ucrt
-  x86_64-darwin-22
+  x86_64-darwin
   x86_64-linux
+  x86_64-linux-musl
 
 DEPENDENCIES
   activejob-status (~> 1.0)
-  activejob-uniqueness (~> 0.4)
-  activerecord-enhancedsqlite3-adapter (~> 0.8)
+  activejob-unique (~> 0.5)
   activerecord-nulldb-adapter (~> 1.2)
   acts-as-taggable-on (~> 13.0)
   acts_as_favoritor (~> 6.0)
-  altcha-rails (~> 0.0.6)
-  arel_extensions (~> 2.4)
+  altcha-rails (~> 0.1.0)
+  arel_extensions (~> 2.5)
   assimp-ffi!
-  aws-sdk-s3 (< 1.216)
+  aws-sdk-s3 (< 1.234)
   better_content_security_policy (~> 0.1)
-  bootsnap (~> 1.23)
-  brakeman (~> 8.0)
-  bullet (~> 8.1)
+  bootsnap (~> 1.26)
+  brakeman (~> 8.1)
+  bullet (~> 8.3)
   byebug
   caber!
   capybara
   capybara-screenshot!
   climate_control (~> 1.2)
   cocooned (~> 3.0)
-  connection_pool (>= 2.2.5, < 3.0)
-  cssbundling-rails (~> 1.4)
+  connection_pool (>= 2.2.5, < 4.0)
   csv (~> 3.3)
   data_migrate (~> 11.3)
   database_cleaner-active_record (~> 2.2)
@@ -984,58 +1030,61 @@ DEPENDENCIES
   dotenv-rails (~> 3.2)
   erb_lint (~> 0.9)
   factory_bot
-  faker (~> 3.6)
+  faker (~> 3.8)
+  faraday-multipart (~> 1.2)
   fasp_client (~> 0.6)
-  federails!
-  federails-moderation (~> 0.3)
+  fedipub (~> 0.10)
+  fedipub-moderation (~> 0.5)
   ffi-libarchive (~> 1.1)
   get_process_mem (~> 1.0)
-  graphlient (~> 0.8.0)
+  gitlab-sidekiq-fetcher!
+  graphlient (~> 0.9.0)
   guard (~> 2.20)
   guard-rspec (~> 4.7)
   i18n-js (~> 4.2)
   i18n-tasks (~> 1.1)
   i18n_data (~> 1.1)
   image_processing
-  jbuilder (~> 2.14)
-  job-iteration (~> 1.12)
-  jsbundling-rails
-  kaminari (~> 1.2)
+  jbuilder (~> 2.15)
+  job-iteration (~> 1.15)
   kramdown (~> 2.5)
   kramdown-parser-gfm (~> 1.1)
   letter_opener (~> 1.10)
   listen (~> 3.10)
-  lograge (~> 0.14)
+  lograge (~> 0.15)
   logstash-event (~> 1.2)
-  marcel (~> 1.1)
-  memoist (~> 0.16)
+  marcel (~> 1.2)
+  memo_wise (~> 1.13)
+  mini_magick
   mittsu (~> 0.5)
   mittsu-3mf
   mittsu-mesh_analysis
   mysql2 (~> 0.5)
   nanoid (~> 2.0)
-  noticed (~> 3.0)
+  naturally (~> 2.3)
+  noticed (~> 3.1)
   omniauth (~> 2.1)
   omniauth_openid_connect (~> 0.8)
-  pg (~> 1.6)
+  pagy (~> 43.8)
+  pg (~> 1.7)
   pg_query (~> 6.2)
-  pghero (~> 3.7)
+  pghero (~> 4.0)
   phlex-rails (~> 2.4)
-  propshaft (~> 1.3)
-  public_suffix (~> 6.0)
-  puma (~> 7.2)
+  public_suffix (~> 7.0)
+  puma (~> 8.0)
   pundit (~> 2.5)
   rack-contrib (~> 2.5)
   rack-cors (~> 3.0)
-  rails (~> 8.0.4)
+  rails (= 8.1.4)
   rails-controller-testing (~> 1.0)
   rails-i18n (~> 8.0.0)
-  rails-settings-cached (~> 2.9)
+  rails-settings-cached (~> 2.10)
   rails_performance (~> 1.6)
   redis (~> 5.4)
   redis-namespace
   reverse_markdown (~> 3.0)
   rolify (~> 6.0)
+  rouge (~> 5.1)
   rspec-rails
   rswag (~> 2.17)
   rubocop-capybara
@@ -1046,25 +1095,27 @@ DEPENDENCIES
   rubocop-rails
   rubocop-rspec
   rubocop-rspec_rails
+  rubocop-yard (~> 1.3)
   rubyzip (~> 2.4)
-  scoped_search (~> 4.3)
+  scoped_search (~> 5.0)
   scout_apm
   selenium-webdriver
-  shrine (~> 3.6)
-  shrine-tus (~> 2.1)
-  sidekiq (~> 8.0)
-  sidekiq-cron (~> 2.3)
-  simplecov (~> 0.22)
+  shrine (~> 3.10)
+  shrine-tus (~> 3.0)
+  sidekiq (~> 8.1)
+  sidekiq-cron (~> 2.4)
+  simplecov (~> 1.3)
   simplecov-cobertura
   spdx (~> 4.1)
   spring
+  sqlite3 (~> 2.9)
   sqlite3_ar_regexp (~> 3.0)
-  standard (~> 1.54)
+  standard (~> 1.57)
   stimulus-rails (~> 1.3.4)
   stopwords-filter2
   string-similarity (~> 2.1)
-  sys-cpu (~> 1.2)
-  sys-filesystem (~> 1.5)
+  sys-cpu (~> 1.3)
+  sys-filesystem (~> 1.6)
   to_regexp (~> 0.2)
   translation (~> 1.41)
   turbo-rails (~> 2.0.23)
@@ -1072,149 +1123,157 @@ DEPENDENCIES
   tzinfo-data
   user_agent_parser (~> 2.21)
   vcr (~> 6.4)
-  warning (~> 1.5)
+  vite_rails (~> 3.11)
+  warning (~> 1.6)
   web-console (~> 4.3)
-  webmock (~> 3.26)
-  with_model (~> 2.2)
-  yard-lint (~> 1.4)
-  zaru (~> 1.0)
+  webmock (~> 3.34)
+  with_model (~> 2.5)
+  yard-activerecord (~> 0.0.17)
+  yard-activesupport-concern (~> 0.0.1)
+  yard-lint (~> 1.12)
+  zaru (~> 1.1)
 
 CHECKSUMS
-  actioncable (8.0.4) sha256=aadb2bf2977b666cfeaa7dee66fd50e147559f78a8d55f6169e913502475e09f
-  actionmailbox (8.0.4) sha256=ed0b634a502fb63d1ba01ae025772e9d0261b7ba12e66389c736fcf4635cd80f
-  actionmailer (8.0.4) sha256=3b9270d8e19f0afb534b11c52f439937dc30028adcbbae2b244f3383ce75de4b
-  actionpack (8.0.4) sha256=0364c7582f32c8f404725fa30d3f6853f834c5f4964afd4a072b848c8a23cddb
-  actiontext (8.0.4) sha256=40b3970268ac29b865685456b2586df5052d068fd0cb04acb2291e737cea2340
-  actionview (8.0.4) sha256=5bd3c41ee7a59e14cf062bb5e4ee53c9a253d12fc13c8754cae368012e1a1648
-  activejob (8.0.4) sha256=cbc8a85d0e168cb90a5629c8a36fe2d08ba840103d3aed3eee0c7beb784fccce
+  action_text-trix (2.1.19) sha256=7012f59421009cf284aa651294896414d653a61a2417c9b8714c8476d2f74009
+  actioncable (8.1.4) sha256=cfcd72f8c861e01ccdc96d772ad8c5ad6ed0ea7c571aef81a794b6027eaa7f11
+  actionmailbox (8.1.4) sha256=9c4525e577ebb671ce558f3ea78b8a634f64e56a0e6e8d105b28b873793a06eb
+  actionmailer (8.1.4) sha256=f82d95d6762ae46ea38f221d3363639266af4f8e56d50e2bd367558674baf093
+  actionpack (8.1.4) sha256=245493cc51be195a7645e6fc184880fa7e5b32ff1a08e053ee31f58c76e30ea4
+  actiontext (8.1.4) sha256=33ee99bea7da6af911fc7d98b17013a8e1ec62aa01b20b20e9a5366f40dbf644
+  actionview (8.1.4) sha256=eff1efd07c4d969abad288322b423bcb67fdbab5e324c91ca37352b80f226076
+  activejob (8.1.4) sha256=4ed5b2ed8d4cc5c8f5f09becfef8346f202a4884eee0c8c73cae5ac378824099
   activejob-status (1.0.2) sha256=e333a8d3335c8bf24ee0f1c308e6cef6fa9d344f11f71d3863c2a771e693d861
-  activejob-uniqueness (0.4.0) sha256=d39228f03a0bae895460a2a6d285071939a1fcc7f675d0c0c90651a8dd25828f
-  activemodel (8.0.4) sha256=8f4e4fac3cd104b1bf30419c3745206f6f724c0e2902a939b4113f4c90730dfd
-  activerecord (8.0.4) sha256=bda32c171799e5ca5460447d3b7272ed14447244e2497abf2107f87fc44cbf32
-  activerecord-enhancedsqlite3-adapter (0.8.0) sha256=5cf9a4a42104c4792f4a8808008c0ec8ad1b9a86b08ad7aa0107cb456256f329
+  activejob-unique (0.5.1) sha256=758271a050f0c9423fbc61c9b1fd4fedb71734b8ce254c9371c42219c15313e5
+  activemodel (8.1.4) sha256=9a0906c127bd118aa5f06157db12b8f750da83dccee72db2f658547a0ae7a0e8
+  activerecord (8.1.4) sha256=3b4957ea7f246c9231bd7faa909312eac03a9101aaf87977b6c52733ff00b04f
   activerecord-nulldb-adapter (1.2.2) sha256=01e0b2e49af11ad56a92e274a3d8c9fb3c50a12a5460218c4c4b45355d9ef968
-  activestorage (8.0.4) sha256=47f312962fc898c1669f20cf7448d19668a5547f4a5f64e59a837d9d3f64a043
-  activesupport (8.0.4) sha256=894a3a6c7733b5fae5a7df3acd76c4b563f38687df8a04fa3cbd25360f3fe95a
+  activestorage (8.1.4) sha256=f4956f3ec9ee63e5e0b332b57c877cb627f82b56f4cc902279310d2aa285c7a8
+  activesupport (8.1.4) sha256=891dd3fe43c4fc8391934b237b1189bb1f661c932a84a840043db9d46a4e80df
   acts-as-taggable-on (13.0.0) sha256=dca776c6ddebc458d175b57554ad692488e283f27047117e01ed871f1cba6135
   acts_as_favoritor (6.0.2) sha256=8aa14accb36232d350e9e11153ffbfae4d956917d0c8c9d86e3e405b3025f93e
-  addressable (2.8.8) sha256=7c13b8f9536cf6364c03b9d417c19986019e28f7c00ac8132da4eb0fe393b057
+  addressable (2.9.0) sha256=7fdf6ac3660f7f4e867a0838be3f6cf722ace541dd97767fa42bc6cfa980c7af
   aes_key_wrap (1.1.0) sha256=b935f4756b37375895db45669e79dfcdc0f7901e12d4e08974d5540c8e0776a5
-  altcha-rails (0.0.6) sha256=0da0f081439abae730a797ab2f6b86a46ad2b533017db2a872488785cc35fae4
-  arel_extensions (2.4.0) sha256=62d25fc118f600e56d9d735547986eb6640893401521669339b108a47565eb67
+  altcha-rails (0.1.0) sha256=e3362fa1a07f3d3951a118f9beffd42a4959a7b64fe396ad4d65aa5cc6f22ee4
+  arel_extensions (2.5.0) sha256=ce0f71ce1c2e955caf80b14fcb37138c7f30531d3b712d1a90ae6463ae2db450
   assimp-ffi (0.1.8)
   ast (2.4.3) sha256=954615157c1d6a382bc27d690d973195e79db7f55e9765ac7c481c60bdb4d383
   attr_required (1.0.2) sha256=f0ebfc56b35e874f4d0ae799066dbc1f81efefe2364ca3803dc9ea6a4de6cb99
   aws-eventstream (1.4.0) sha256=116bf85c436200d1060811e6f5d2d40c88f65448f2125bc77ffce5121e6e183b
-  aws-partitions (1.1222.0) sha256=e86b1c65f5cedff52586f9f2b288448d5a069376cbfe1a8abdc29f5e06411bd5
-  aws-sdk-core (3.243.0) sha256=a014eef785124b71d28325783fa422a1512f8421ec9b6e3931c8b0ca3fbb0f1c
-  aws-sdk-kms (1.122.0) sha256=47ce3f51b26bd7d76f1270cfdfca17b40073ecd3219c8c9400788712abfb4eb8
-  aws-sdk-s3 (1.215.0) sha256=15e90b20d985e343cd2cd315c030226b4f8826dd2a031c237cfcd8e0893b01ce
+  aws-partitions (1.1294.0) sha256=e6045b27a414fd3ea5cbbf8b051f69b56b7d474fcade52d3f4969c3b45782ce6
+  aws-sdk-core (3.257.0) sha256=a92ad19c7ff668cec6688ee3200ee562da80647a3bbeed9fda02e8b0ca6492c6
+  aws-sdk-kms (1.132.0) sha256=094b0097bb3be9d5c1ac87e971ca7f5aebb746801dfb5f0f576480bf98dca69c
+  aws-sdk-s3 (1.233.2) sha256=b138737a0de8b02f163ae47a9fc184ac98fc9b90926237c7d7af716a14ea1221
   aws-sigv4 (1.12.1) sha256=6973ff95cb0fd0dc58ba26e90e9510a2219525d07620c8babeb70ef831826c00
   base64 (0.3.0) sha256=27337aeabad6ffae05c265c450490628ef3ebd4b67be58257393227588f5a97b
   bcp47_spec (0.2.1) sha256=3fd62edf96c126bd9624e4319ac74082a966081859d1ee0ef3c3041640a37810
-  bcrypt (3.1.21) sha256=5964613d750a42c7ee5dc61f7b9336fb6caca429ba4ac9f2011609946e4a2dcf
-  benchmark (0.5.0) sha256=465df122341aedcb81a2a24b4d3bd19b6c67c1530713fd533f3ff034e419236c
+  bcrypt (3.1.22) sha256=1f0072e88c2d705d94aff7f2c5cb02eb3f1ec4b8368671e19112527489f29032
   better_content_security_policy (0.1.4) sha256=1a9e461fc0253cd024c5b0651466eb3175e2c78828638ae9693152ebb289a82d
   better_html (2.2.0) sha256=e68ab66ab09696b708333bbf35e8aa3c107500ba7892f528e2111624bdd8cf76
   bigdecimal (3.3.1) sha256=eaa01e228be54c4f9f53bf3cc34fe3d5e845c31963e7fcc5bedb05a4e7d52218
   bindata (2.5.1) sha256=53186a1ec2da943d4cb413583d680644eb810aacbf8902497aac8f191fad9e58
   bindex (0.8.1) sha256=7b1ecc9dc539ed8bccfc8cb4d2732046227b09d6f37582ff12e50a5047ceb17e
-  bootsnap (1.23.0) sha256=c1254f458d58558b58be0f8eb8f6eec2821456785b7cdd1e16248e2020d3f214
-  brakeman (8.0.4) sha256=7bf921fa9638544835df9aa7b3e720a9a72c0267f34f92135955edd80d4dcf6f
+  bootsnap (1.26.0) sha256=ca96237015e6cd74a02963d5821cf00ac5ea134653b323e8cd6d702a7718bf1b
+  brakeman (8.1.0) sha256=cfa9e5214e4925842f4bc849a64f8a7e6c5d0425fe98eac8d7b7bc60fdc17e07
   browser (6.2.0) sha256=281d5295788825c9396427c292c2d2be0a5c91875c93c390fde6e5d61a5ace2d
   builder (3.3.0) sha256=497918d2f9dca528fdca4b88d84e4ef4387256d984b8154e9d5d3fe5a9c8835f
-  bullet (8.1.0) sha256=604b7e2636ec2137dcab3ba61a56248c39a0004a0c9405d58bad0686d23b98ff
+  bullet (8.3.0) sha256=61a27261323e0f8557d87df3f03d9b175ccb8431f422876268de9b0c79d4fd14
   byebug (13.0.0) sha256=d2263efe751941ca520fa29744b71972d39cbc41839496706f5d9b22e92ae05d
   caber (0.4.0)
   capybara (3.40.0) sha256=42dba720578ea1ca65fd7a41d163dd368502c191804558f6e0f71b391054aeef
   capybara-screenshot (1.0.26)
-  cgi (0.4.2) sha256=a3cb190d46a820ca01a3e28bd5b64e67003ff99d7884b70512448566f35347e6
+  cgi (0.5.2) sha256=61ca30298171190fd4fa0d8018e57ada456eae9b7a2b78526debf7f0a0e6f8bb
   childprocess (5.1.0) sha256=9a8d484be2fd4096a0e90a0cd3e449a05bc3aa33f8ac9e4d6dcef6ac1455b6ec
   chunky_png (1.4.0) sha256=89d5b31b55c0cf4da3cf89a2b4ebc3178d8abe8cbaf116a1dba95668502fdcfe
   climate_control (1.2.0) sha256=36b21896193fa8c8536fa1cd843a07cf8ddbd03aaba43665e26c53ec1bd70aa5
-  cocooned (3.0.0) sha256=b8e3d68007f0db4cd9e44912372d638e23efeb5684226395e74dd19203bcfea3
+  cocooned (3.0.1) sha256=847050b064744a893a1ccd9f2fcea5afd2a993c1344f28c6945f982e1fdf65b9
   coderay (1.1.3) sha256=dc530018a4684512f8f38143cd2a096c9f02a1fc2459edcfe534787a7fc77d4b
-  concurrent-ruby (1.3.6) sha256=6b56837e1e7e5292f9864f34b69c5a2cbc75c0cf5338f1ce9903d10fa762d5ab
-  connection_pool (2.5.5) sha256=e54ff92855753df1fd7c59fa04a398833355f27dd14c074f8c83a05f72a716ad
+  concurrent-ruby (1.3.8) sha256=b2f1be836e968ccc78ccfce277ea79c72a88633f22306782c16ff23fb415d1e1
+  connection_pool (3.0.2) sha256=33fff5ba71a12d2aa26cb72b1db8bba2a1a01823559fb01d29eb74c286e62e0a
   content_disposition (1.0.0) sha256=aa153da9c1543a45413a3f5f281d8dd50384bb0fba864fe1bd42ba80d88da516
   crack (1.0.1) sha256=ff4a10390cd31d66440b7524eb1841874db86201d5b70032028553130b6d4c7e
-  crass (1.0.6) sha256=dc516022a56e7b3b156099abc81b6d2b08ea1ed12676ac7a5657617f012bd45d
+  crass (1.0.7) sha256=94868719948664c89ddcaf0a37c65048413dfcb1c869470a5f7a7ceb5390b295
   cronex (0.15.0) sha256=21c794e085fad2951c4f2e279f440340a35ba2297e0b738f22f263f69fbe2186
-  cssbundling-rails (1.4.3) sha256=53aecd5a7d24ac9c8fcd92975acd0e830fead4ee4583d3d3d49bb64651946e41
-  csv (3.3.5) sha256=6e5134ac3383ef728b7f02725d9872934f523cb40b961479f69cf3afa6c8e73f
+  csv (3.3.6) sha256=aba61e7e507a66f03d45cb1f3c4b6359861c3504038b422962875dce099e4456
   data_migrate (11.3.1) sha256=18b9b2189d15e482d5335f3fc2248b8b447204bd8257ded872dd077737168ffb
   database_cleaner-active_record (2.2.2) sha256=88296b9f3088c31f7c0d4fcec10f68e4b71c96698043916de59b04debec10388
   database_cleaner-core (2.0.1) sha256=8646574c32162e59ed7b5258a97a208d3c44551b854e510994f24683865d846c
   date (3.5.1) sha256=750d06384d7b9c15d562c76291407d89e368dda4d4fff957eb94962d325a0dc0
-  devise (5.0.2) sha256=254330c9290e612ad9681e8a18c96aa21fb95bc391af936b84480965444bb0b6
-  devise_invitable (2.0.11) sha256=780014f74b8848218d93a297300590120f1742984396acf3d6799ab49b9a6a3f
+  devise (5.0.4) sha256=d605f2b85854e74e56ee789e2d398702bc2d06e6bcd894717a670a3199c74cc1
+  devise_invitable (2.0.14) sha256=c092843761aa31702ff18809383956ebce4773317cdafc3891fd6112f4f2a745
   devise_zxcvbn (6.0.0) sha256=92b45f0b50657f17d9472dfb72b4414482f59942a0cbdd8c4346e054d77ee3ee
   diff-lcs (1.6.2) sha256=9ae0d2cba7d4df3075fe8cd8602a8604993efc0dfa934cff568969efb1909962
-  docile (1.4.1) sha256=96159be799bfa73cdb721b840e9802126e4e03dfc26863db73647204c727f21e
   domain_name (0.6.20240107) sha256=5f693b2215708476517479bf2b3802e49068ad82167bcd2286f899536a17d933
-  doorkeeper (5.9.0) sha256=edad053b3dcb6bf51e3181fc423333e7fba28863beb2122379643ce6463b6336
-  doorkeeper-i18n (5.2.8) sha256=e4054701df464892f3c0fd6c96507188e9b082cb52938da3aab45f4f9fdaf552
+  doorkeeper (5.9.9) sha256=691fc87815c2ea7c075518be26855c2343bb3cf6a41400a92a5782f62786ec86
+  doorkeeper-i18n (5.2.9) sha256=dea73afae44ffbf3bf7f2921b24ca801ee199d931591f15e24cb07af9c45b4a4
   dotenv (3.2.0) sha256=e375b83121ea7ca4ce20f214740076129ab8514cd81378161f11c03853fe619d
   dotenv-rails (3.2.0) sha256=657e25554ba622ffc95d8c4f1670286510f47f2edda9f68293c3f661b303beab
-  down (5.4.2) sha256=516e5e01e7a96214a7e2cd155aac6f700593038ae6c857c0f4a05413b1c58acf
+  down (5.6.0) sha256=48ec6ddb078cbf3b425d02596bb388303316f976143c6e94a7b3169d6712b593
   drb (2.2.3) sha256=0b00d6fdb50995fe4a45dea13663493c841112e4068656854646f418fda13373
+  dry-cli (1.4.1) sha256=b8015bb76c708aa8705a36faf694973e75eeeffca39b89c8e172dc6f66a7d874
   ed25519 (1.4.0) sha256=16e97f5198689a154247169f3453ef4cfd3f7a47481fde0ae33206cdfdcac506
   email_validator (2.2.4) sha256=5ab238095bec7aef9389f230e9e0c64c5081cdf91f19d6c5cecee0a93af20604
-  erb (6.0.2) sha256=9fe6264d44f79422c87490a1558479bd0e7dad4dd0e317656e67ea3077b5242b
+  erb (6.0.7) sha256=c5ca6dc25b0ef974a44dc8f59fe847577122483b1968a38dec305c60bf91ee92
   erb_lint (0.9.0) sha256=dfb5e40ad839e8d1f0d56ca85ec9a7ac4c9cd966ec281138282f35b323ca7c31
   erubi (1.13.1) sha256=a082103b0885dbc5ecf1172fede897f9ebdb745a4b97a5e8dc63953db1ee4ad9
   et-orbi (1.4.0) sha256=6c7e3c90779821f9e3b324c5e96fda9767f72995d6ae435b96678a4f3e2de8bc
-  factory_bot (6.5.6) sha256=12beb373214dccc086a7a63763d6718c49769d5606f0501e0a4442676917e077
-  faker (3.6.1) sha256=c513d23c1d26b426283e913b25e0b714576011d7c1ad368a9ac6ea2113a1ccde
-  faraday (2.14.1) sha256=a43cceedc1e39d188f4d2cdd360a8aaa6a11da0c407052e426ba8d3fb42ef61c
-  faraday-follow_redirects (0.4.0) sha256=d3fa1118ab1350e24035a272b4cff64948643bb7182846db89acaf87abadd5d9
-  faraday-net_http (3.4.2) sha256=f147758260d3526939bf57ecf911682f94926a3666502e24c69992765875906c
+  factory_bot (6.6.0) sha256=1fc1b3b5620ec980a6a27aec1b6ec8c250ca82962e970e8a40f93e8d388d4b89
+  faker (3.8.0) sha256=c147b308df73a90f27a4fc84f18d4c22ef0ad9c2a64b2b61c86fd0ca71753efc
+  faraday (2.14.4) sha256=9bb4408c44621b0dbaaaa39e5dbfc4dbe58cc6751b6eb94d16ae9e1f2f2fab6e
+  faraday-follow_redirects (0.5.0) sha256=5cde93c894b30943a5d2b93c2fe9284216a6b756f7af406a1e55f211d97d10ad
+  faraday-multipart (1.2.0) sha256=7d89a949693714176f612323ca13746a2ded204031a6ba528adee788694ef757
+  faraday-net_http (3.4.4) sha256=0e78af151747ed1b00f33e25973b4bc220d7f16c00c39676817c8b12331eb588
   fasp_client (0.6.0) sha256=c1fba106ec3608bc9e9d83b9384645e5339ad637169b696d28a1823164352775
-  federails (0.7.0)
-  federails-moderation (0.3.0) sha256=b9a49e17bd768a3c934b8e8fad7e14c77f18bdee5bef1b1c399bb2d733c2474a
-  ffi (1.17.3) sha256=0e9f39f7bb3934f77ad6feab49662be77e87eedcdeb2a3f5c0234c2938563d4c
-  ffi (1.17.3-x64-mingw-ucrt) sha256=5f1d7d067a9a1058ad183dba25b05557cd51c85fc1768c49338eabc1cf242d7c
-  ffi (1.17.3-x86_64-darwin) sha256=1f211811eb5cfaa25998322cdd92ab104bfbd26d1c4c08471599c511f2c00bb5
-  ffi (1.17.3-x86_64-linux-gnu) sha256=3746b01f677aae7b16dc1acb7cb3cc17b3e35bdae7676a3f568153fb0e2c887f
-  ffi-compiler (1.3.2) sha256=a94f3d81d12caf5c5d4ecf13980a70d0aeaa72268f3b9cc13358bcc6509184a0
+  fedipub (0.10.0) sha256=02fc8c648e72498a101df03998099f3ecbee6c3eda25ab9994dda4d8d4a89c90
+  fedipub-moderation (0.5.0) sha256=5a335468af81ad4e2e0917efe2b38e8bb97b289da5e8cdebdbe70088b07854fd
+  ffi (1.17.4) sha256=bcd1642e06f0d16fc9e09ac6d49c3a7298b9789bcb58127302f934e437d60acf
+  ffi (1.17.4-aarch64-linux-gnu) sha256=b208f06f91ffd8f5e1193da3cae3d2ccfc27fc36fba577baf698d26d91c080df
+  ffi (1.17.4-aarch64-linux-musl) sha256=9286b7a615f2676245283aef0a0a3b475ae3aae2bb5448baace630bb77b91f39
+  ffi (1.17.4-arm64-darwin) sha256=19071aaf1419251b0a46852abf960e77330a3b334d13a4ab51d58b31a937001b
+  ffi (1.17.4-x64-mingw-ucrt) sha256=f6ff9618cfccc494138bddade27aa06c74c6c7bc367a1ea1103d80c2fcb9ed35
+  ffi (1.17.4-x86_64-darwin) sha256=aa70390523cf3235096cf64962b709b4cfbd5c082a2cb2ae714eb0fe2ccda496
+  ffi (1.17.4-x86_64-linux-gnu) sha256=9d3db14c2eae074b382fa9c083fe95aec6e0a1451da249eab096c34002bc752d
+  ffi (1.17.4-x86_64-linux-musl) sha256=3fdf9888483de005f8ef8d1cf2d3b20d86626af206cbf780f6a6a12439a9c49e
   ffi-libarchive (1.1.14) sha256=a3e4ca9484ee4ad754ad04fcc14a12686d48d1463c264173d6f8ff0a4df816a6
   fiber-storage (1.0.1) sha256=f48e5b6d8b0be96dac486332b55cee82240057065dc761c1ea692b2e719240e1
   formatador (1.2.3) sha256=19fa898133c2c26cdbb5d09f6998c1e137ad9427a046663e55adfe18b950d894
-  forwardable (1.3.3) sha256=f17df4bd6afa6f46a003217023fe5716ef88ce261f5c4cf0edbdeed6470cafac
+  forwardable (1.4.0) sha256=f1cd40cc9812937980e1c76f1aa053660990a7c9b6a98fc37d945468afcce838
   fugit (1.12.1) sha256=5898f478ede9b415f0804e42b8f3fd53f814bd85eebffceebdbc34e1107aaf68
   get_process_mem (1.0.0) sha256=d54024f3bcbf776a4d6e0155ec2b21bc3ba44e2fd158c4c00c80aa8a36e0b4aa
   gettext (3.4.9) sha256=292864fe6a15c224cee4125a4a72fab426fdbb280e4cff3cfe44935f549b009a
+  gitlab-sidekiq-fetcher (0.9.0)
   glob (0.4.1) sha256=e68e50419ffb7f896b39a483c1a37e7a1aa8f1a8c8ea13961f8cd1b50f40715d
-  globalid (1.3.0) sha256=05c639ad6eb4594522a0b07983022f04aa7254626ab69445a0e493aa3786ff11
-  google-protobuf (4.33.4) sha256=86921935b023ed0d872d6e84382e79016c91689be0520d614c74426778f13c16
-  google-protobuf (4.33.4-x64-mingw-ucrt) sha256=0f7f2d8bf57d539faf709a6e313ccebc02582aaa5f4581d1db288f3c30b106e9
-  google-protobuf (4.33.4-x86_64-darwin) sha256=72906abcb572b324eba760b0abdbb827ab781b8e26f718fa3f7f49485295c8d3
-  google-protobuf (4.33.4-x86_64-linux-gnu) sha256=a8cff953d742bc804ece78bd96e82d88cf65a7d8c1910e045359e2f53074e55d
-  graphlient (0.8.0) sha256=98c408da1d083454e9f5e274f3b0b6261e2a0c2b5f2ed7b3ef9441d46f8e7cb1
-  graphql (2.5.16) sha256=1c156204cf6796a6a99c48d07e2f4e6b4a861fda2cec5753e1eb1f28c6220797
+  globalid (1.4.0) sha256=037f12fbf1d9d7a014d501c2d5c77356fd4ddd96d7a7991d6700bba96706f427
+  google-protobuf (4.36.2) sha256=2f8daff50ae14aad36ab0ccdcf284065fa71d726c444efe114e6db82ffe62494
+  google-protobuf (4.36.2-aarch64-linux-gnu) sha256=c3279ec6eaa59f6ed6276eda2a33cffb4306471183ab79a332e698b8564f5169
+  google-protobuf (4.36.2-aarch64-linux-musl) sha256=0772c9dde1e6dce9a6b44d1d35c28c29adee99d9bd6aff5e21840daeb22161ce
+  google-protobuf (4.36.2-arm64-darwin) sha256=f70d810e6bbab9d8ad9c1d5fd685a21de4c10ad3ad32efb9455e17e5b1286917
+  google-protobuf (4.36.2-x64-mingw-ucrt) sha256=02b55d56c1c56a58a5e1cc3a7dda87e97343574ea5aa4f0e503379ba2647bbd1
+  google-protobuf (4.36.2-x86_64-darwin) sha256=8d1bd2a344f7f589703b202ad2ee4cca8ef731b4ced45782ef92d385967384ba
+  google-protobuf (4.36.2-x86_64-linux-gnu) sha256=d25a820873e423f1d209ae8c672a4a28b019e2429debd0901d26670a0b4e14db
+  google-protobuf (4.36.2-x86_64-linux-musl) sha256=0fa17686c896da96a60a705e56ddc7d4ff56413f52787c655bd4c9fb33ffe14f
+  graphlient (0.9.0) sha256=ee054585511c2f8fdd6276b6f4a8790ecebc36618beb9da7b262a03ab49fe595
+  graphql (2.6.11) sha256=9a9cde910e805c4c08fdf8d22bf129e935affc9ca8b4f9b2ec26b4b63666b15d
   graphql-client (0.26.0) sha256=190b122707e0aa4937089229799ed4a6980092ef4cb9d8dc6042d07a85459cf1
-  guard (2.20.1) sha256=ab9cd7873854e6b76080c0589f781ff3e390e441bdda20165804df54f977015a
+  guard (2.20.2) sha256=2d0574d35619669f2f71739a0313290810b9cf66b2263f5d97e815fcce598d4d
   guard-compat (1.2.1) sha256=3ad21ab0070107f92edfd82610b5cdc2fb8e368851e72362ada9703443d646fe
   guard-rspec (4.7.3) sha256=a47ba03cbd1e3c71e6ae8645cea97e203098a248aede507461a43e906e2f75ca
   hashdiff (1.2.1) sha256=9c079dbc513dfc8833ab59c0c2d8f230fa28499cc5efb4b8dd276cf931457cd1
   hashie (5.0.0) sha256=9d6c4e51f2a36d4616cbc8a322d619a162d8f42815a792596039fc95595603da
   highline (3.1.2) sha256=67cbd34d19f6ef11a7ee1d82ffab5d36dfd5b3be861f450fc1716c7125f4bb4a
   htmlentities (4.4.2) sha256=bbafbdf69f2eca9262be4efef7e43e6a1de54c95eb600f26984f71d2fe96c5c3
-  http (5.3.1) sha256=c50802d8e9be3926cb84ac3b36d1a31fbbac383bc4cbecdce9053cb604231d7d
-  http-cookie (1.1.0) sha256=38a5e60d1527eebc396831b8c4b9455440509881219273a6c99943d29eadbb19
-  http-form_data (2.3.0) sha256=cc4eeb1361d9876821e31d7b1cf0b68f1cf874b201d27903480479d86448a5f3
-  i18n (1.14.8) sha256=285778639134865c5e0f6269e0b818256017e8cde89993fdfcbfb64d088824a5
+  http (6.0.4) sha256=3768f902489ea8309424f1881c668af8d3ca73675648a755dfe2cb0030d42d26
+  http-cookie (1.1.6) sha256=ba4b82be64de61dc281243dac70e3c382c45142f20268ed9276a3670c93feaa9
+  i18n (1.15.2) sha256=00f9eb62412fe593b2a65a97daa75300d37abb8f7202ec748e94b6d46a9dd1b5
   i18n-js (4.2.4) sha256=61390d372f8fa68c495c5907d577657e8cc3a7031f4945db1e91f935e1391355
   i18n-tasks (1.1.2) sha256=4dcfba49e52a623f30661cb316cb80d84fbba5cb8c6d88ef5e02545fffa3637a
   i18n_data (1.1.0) sha256=fb7ae43bd03ec4dc2e6e62e726aac05aa868c170ba1444c056e2ab0d872bb2ed
-  image_processing (1.14.0) sha256=754cc169c9c262980889bec6bfd325ed1dafad34f85242b5a07b60af004742fb
-  io-console (0.8.2) sha256=d6e3ae7a7cc7574f4b8893b4fca2162e57a825b223a177b7afa236c5ef9814cc
-  irb (1.17.0) sha256=168c4ddb93d8a361a045c41d92b2952c7a118fa73f23fe14e55609eb7a863aae
-  jbuilder (2.14.1) sha256=4eb26376ff60ef100cb4fd6fd7533cd271f9998327e86adf20fd8c0e69fabb42
+  image_processing (2.2.0) sha256=e0cb9892a4395ac2b7bb2fac5c6f5bc63361f2f18ed08773e21fce5b111c6974
+  io-console (0.9.4) sha256=a403304f32928ee85e56d457b4612ca43f2703b561a3258844992bd24085fbb1
+  irb (1.18.0) sha256=de9454a0703a54704b9811a5ef31a60c86949fbf4013fcf244fabc7c775248e3
+  jbuilder (2.15.1) sha256=2430bec28fb0cebacb5875b1009cf9d8bc3c303ccb810c4c8b062a4b51457637
   jmespath (1.6.2) sha256=238d774a58723d6c090494c8879b5e9918c19485f7e840f2c1c7532cf84ebcb1
-  job-iteration (1.12.0) sha256=0164057417750f6e9c3ed548f029f1136b18eb53975fa438b09304a525d6c6c0
-  jsbundling-rails (1.3.1) sha256=0fa03f6d051c694cbf55a022d8be53399879f2c4cf38b2968f86379c62b1c2ca
-  json (2.18.1) sha256=fe112755501b8d0466b5ada6cf50c8c3f41e897fa128ac5d263ec09eedc9f986
+  job-iteration (1.15.1) sha256=4232e9a54f7521a7aa084b0c1e35ddc5da4f6db1de432ae4fb5649904a90b1a5
+  json (3.1.0) sha256=3ce7ccf8fde58960177a3a756c31f292a4c1e1dedee884547096a5b0604e3bd8
   json-canonicalization (1.0.0) sha256=d4848a8cca7534455c6721f2d9fc9e5e9adca49486864a898810024f67d59446
   json-jwt (1.17.0) sha256=6ff99026b4c54281a9431179f76ceb81faa14772d710ef6169785199caadc4cc
   json-ld (3.3.2) sha256=b9531893bf5bdc01db428e96953845a23adb1097125ce918ae0f97c4a6e1ab27
@@ -1226,176 +1285,191 @@ CHECKSUMS
   kaminari-core (1.2.2) sha256=3bd26fec7370645af40ca73b9426a448d09b8a8ba7afa9ba3c3e0d39cdbb83ff
   kramdown (2.5.2) sha256=1ba542204c66b6f9111ff00dcc26075b95b220b07f2905d8261740c82f7f02fa
   kramdown-parser-gfm (1.1.0) sha256=fb39745516427d2988543bf01fc4cf0ab1149476382393e0e9c48592f6581729
-  language_server-protocol (3.17.0.5) sha256=fd1e39a51a28bf3eec959379985a72e296e9f9acfce46f6a79d31ca8760803cc
+  language_server-protocol (3.17.0.6) sha256=5ef2c0c138f8267e1bc631d3328347d354f96724b0af22f2c79516120443b7f0
   launchy (3.1.1) sha256=72b847b5cc961589dde2c395af0108c86ff0119f42d4648d25b5440ebb10059e
   letter_opener (1.10.0) sha256=2ff33f2e3b5c3c26d1959be54b395c086ca6d44826e8bf41a14ff96fdf1bdbb2
   link_header (0.0.8) sha256=15c65ce43b29f739b30d05e5f25c22c23797e89cf6f905dbb595fb4c70cb55f9
   lint_roller (1.1.0) sha256=2c0c845b632a7d172cb849cc90c1bce937a28c5c8ccccb50dfd46a485003cc87
-  linzer (0.7.7) sha256=b2e4165d533961f2cb4ead07a0ba649665c29d038e3008b8d21d2a5babee3227
-  listen (3.10.0) sha256=c6e182db62143aeccc2e1960033bebe7445309c7272061979bb098d03760c9d2
-  llhttp-ffi (0.5.1) sha256=9a25a7fc19311f691a78c9c0ac0fbf4675adbd0cca74310228fdf841018fa7bc
+  linzer (0.8.1) sha256=e46100047dec27c9b801a07762ca80ebf3e026a9b51b29a32abb628d80e1ef9b
+  listen (3.10.1) sha256=4c3f32855657f348747da4dd2372ff3790d90a6b1d3e4f21a3706adb2d04783c
+  llhttp (0.6.2) sha256=3c3c59aafb1e1594ab2f45293478f697458f5a91eb0f0db4b27f61a064024982
   locale (2.1.4) sha256=522f9973ef3eee64aac9bca06d21db2fba675fa3d2cf61d21f42d1ca18a9f780
   logger (1.7.0) sha256=196edec7cc44b66cfb40f9755ce11b392f21f7967696af15d274dde7edff0203
-  lograge (0.14.0) sha256=42371a75823775f166f727639f5ddce73dd149452a55fc94b90c303213dc9ae1
+  lograge (0.15.1) sha256=b8a6b3d45f15855f3b038ce01019317e783fa9ddf774eb20818c751438c5c761
   logstash-event (1.2.02) sha256=89a7dc60fac67070a5f60ba07409e541b09cb58906c391e90cb74b9f217467ae
-  loofah (2.25.0) sha256=df5ed7ac3bac6a4ec802df3877ee5cc86d027299f8952e6243b3dac446b060e6
+  loofah (2.25.2) sha256=2007f746959ac65552456e04b433e83deb22759ab38c838b4445c70e43425918
   lumberjack (1.4.2) sha256=40de5ae46321380c835031bcc1370f13bba304d29f2b5f5bb152061a5a191b95
-  mail (2.9.0) sha256=6fa6673ecd71c60c2d996260f9ee3dd387d4673b8169b502134659ece6d34941
-  marcel (1.1.0) sha256=fdcfcfa33cc52e93c4308d40e4090a5d4ea279e160a7f6af988260fa970e0bee
+  mail (2.9.1) sha256=06574eca475253d6c18145dd70af80d0eb970182d55053497c5f4d797ea160e8
+  marcel (1.2.1) sha256=1678e9360e32f9eafa917c80029e2f6d10b2715c66a4b87b6d0da9b9cd1f859f
   matrix (0.4.3) sha256=a0d5ab7ddcc1973ff690ab361b67f359acbb16958d1dc072b8b956a286564c5b
-  memoist (0.16.2) sha256=a52c53a3f25b5875151670b2f3fd44388633486dc0f09f9a7150ead1e3bf3c45
+  memo_wise (1.13.0) sha256=30220c38c4cef410849bc73553c58664dc2c91c6379e4a1df22aea02358b716b
   method_source (1.1.0) sha256=181301c9c45b731b4769bc81e8860e72f9161ad7d66dd99103c9ab84f560f5c5
-  mini_magick (5.2.0) sha256=2757ffbfdb1d38242d1da9ff1505360ab75d59dc02eb7ab79ff6d5acb1243f4a
+  mini_magick (5.4.0) sha256=f120af581d9ed4ec52c57f35a67a605d112bb1d8f582d1415b147fda42d11d78
   mini_mime (1.1.5) sha256=8681b7e2e4215f2a159f9400b5816d85e9d8c6c6b491e96a12797e798f8bccef
   mini_portile2 (2.8.9) sha256=0cd7c7f824e010c072e33f68bc02d85a00aeb6fce05bb4819c03dfd3c140c289
-  minitest (6.0.2) sha256=db6e57956f6ecc6134683b4c87467d6dd792323c7f0eea7b93f66bd284adbc3d
+  minitest (6.0.6) sha256=153ea36d1d987a62942382b61075745042a2b3123b1cd48f4c3675af9cc7d6f1
   mittsu (0.5.0) sha256=03855f4aa4dc35c6bd33e3df28ecad7b51c254ab5e9d4b4d862fb66543eb8c5f
   mittsu-3mf (0.1.0) sha256=cdcfdef4172447ebae039f7b6bd95fd5cee20ad14bc6c9e7a4799a0b7ead6c48
   mittsu-mesh_analysis (0.1.0) sha256=13550c35e56bcd10cbe8284fe1b3cf3a43f7bb7133f47995e0c8a8b5d2a9cd50
-  msgpack (1.8.0) sha256=e64ce0212000d016809f5048b48eb3a65ffb169db22238fb4b72472fecb2d732
-  multi_json (1.18.0) sha256=23f70cf73e2895a33e6d10f0ec955b28ef5627ca4bbad0f292e7d16f4675596f
+  msgpack (1.8.4) sha256=4411c22d350dd1c20250f7eada3cca2695438c2f769cf0782f0cd065d90a3e7b
+  multi_json (1.21.2) sha256=245531eaf54bdba57aba515ff08b4503505c5e09911daa89c5a561e2f85bea8e
+  multipart-post (2.4.1) sha256=9872d03a8e552020ca096adadbf5e3cb1cd1cdd6acd3c161136b8a5737cdb4a8
+  mutex_m (0.3.0) sha256=cfcb04ac16b69c4813777022fdceda24e9f798e48092a2b817eb4c0a782b0751
   mysql2 (0.5.6) sha256=70f447d45d6b3cc16b00f7dd30366f708a81b4093a35d026ff7135d778d8da33
   nanoid (2.0.0) sha256=78a5c93c1595981fb37712a166d7ea1ef15a679553e5d3c72337f231febd8bfc
+  naturally (2.3.0) sha256=459923cf76c2e6613048301742363200c3c7e4904c324097d54a67401e179e01
   nenv (0.3.0) sha256=d9de6d8fb7072228463bf61843159419c969edb34b3cef51832b516ae7972765
-  net-http (0.6.0) sha256=9621b20c137898af9d890556848c93603716cab516dc2c89b01a38b894e259fb
-  net-imap (0.6.2) sha256=08caacad486853c61676cca0c0c47df93db02abc4a8239a8b67eb0981428acc6
+  net-http (0.9.1) sha256=25ba0b67c63e89df626ed8fac771d0ad24ad151a858af2cc8e6a716ca4336996
+  net-imap (0.6.7) sha256=b5c9573be975d856de252ee851871724da66aa2d449b2482d5690bd12bc23660
   net-pop (0.1.2) sha256=848b4e982013c15b2f0382792268763b748cce91c9e91e36b0f27ed26420dff3
-  net-protocol (0.2.2) sha256=aa73e0cba6a125369de9837b8d8ef82a61849360eba0521900e2c3713aa162a8
-  net-smtp (0.5.1) sha256=ed96a0af63c524fceb4b29b0d352195c30d82dd916a42f03c62a3a70e5b70736
+  net-protocol (0.4.0) sha256=f9f90c8c6f64794a45160bf422177a336db12809de3beeeaa26b88fcd2e8c853
+  net-smtp (0.5.2) sha256=35103cc04d6b2d94632f9928ede07483c24b70b9c0db1f231fea43909b678f3c
   nio4r (2.7.5) sha256=6c90168e48fb5f8e768419c93abb94ba2b892a1d0602cb06eef16d8b7df1dca1
-  nokogiri (1.19.1) sha256=598b327f36df0b172abd57b68b18979a6e14219353bca87180c31a51a00d5ad3
-  nokogiri (1.19.1-x64-mingw-ucrt) sha256=110d92ae57694ae7866670d298a5d04cd150fae5a6a7849957d66f171e6aec9b
-  nokogiri (1.19.1-x86_64-darwin) sha256=7093896778cc03efb74b85f915a775862730e887f2e58d6921e3fa3d981e68bf
-  nokogiri (1.19.1-x86_64-linux-gnu) sha256=1a4902842a186b4f901078e692d12257678e6133858d0566152fe29cdb98456a
-  noticed (3.0.0) sha256=cbb28f1624b9034117fbe7e1d36facfe624e9ad53a24aa149e2a676336ff8f98
+  nokogiri (1.19.4) sha256=50c951611c92bca05c51411aef45f1cbc50f2821c4802758c5c6d34696533ab5
+  nokogiri (1.19.4-aarch64-linux-gnu) sha256=1269fb644a6de405057a53dd5c762b1209b43ca7424f839454d3dbc677c31a8f
+  nokogiri (1.19.4-aarch64-linux-musl) sha256=35c65b9ce72b3bb03207bdbe7067915019dc18c1b9b59139684bd6690fdd01af
+  nokogiri (1.19.4-arm64-darwin) sha256=a46db9853286e6597b36ebc6953817d15acf3a299583eb3f89fdc6f91dd63527
+  nokogiri (1.19.4-x64-mingw-ucrt) sha256=051da97b8eccfdb5444fed40246a35e10d7298b9efe759b4cd25455ea04c587e
+  nokogiri (1.19.4-x86_64-darwin) sha256=7fd17057d3e1f00e9954a74b3cd76595d3d4a5ef233b7ed9599047c204f70551
+  nokogiri (1.19.4-x86_64-linux-gnu) sha256=379fae440b28915e3f19d752ce2dcf8465ed2b2fbefd2a7ca0dd497bc981a06a
+  nokogiri (1.19.4-x86_64-linux-musl) sha256=17dfb7c1fa194ae02fbf7c51a7afc8d278045ab3fdacfd86f91d02d7b274470b
+  noticed (3.1.0) sha256=59ab222dc4b589a7da1d5583bb8f2022e905372e9ded211ddf889811c9693f2e
   notiffany (0.1.3) sha256=d37669605b7f8dcb04e004e6373e2a780b98c776f8eb503ac9578557d7808738
   omniauth (2.1.4) sha256=42a05b0496f0d22e1dd85d42aaf602f064e36bb47a6826a27ab55e5ba608763c
   omniauth_openid_connect (0.8.0) sha256=1f2f3890386e2a742221cee0d2e903b78d874e6fab9ea3bfa31c1462f4793d25
   openid_connect (2.3.0) sha256=0dbb9cefeb11e0a65e706349266355bbbb060382ae138fc9e199ab1aa622744c
-  openssl (3.3.2) sha256=7f4e01215dc9c4be1fca71d692406be3e6340b39c1f71a47fea9c497decd0f6c
   orm_adapter (0.5.0) sha256=aa5d0be5d540cbb46d3a93e88061f4ece6a25f6e97d6a47122beb84fe595e9b9
   ostruct (0.6.3) sha256=95a2ed4a4bd1d190784e666b47b2d3f078e4a9efda2fccf18f84ddc6538ed912
-  parallel (1.27.0) sha256=4ac151e1806b755fb4e2dc2332cbf0e54f2e24ba821ff2d3dcf86bf6dc4ae130
-  parser (3.3.10.2) sha256=6f60c84aa4bdcedb6d1a2434b738fe8a8136807b6adc8f7f53b97da9bc4e9357
-  pg (1.6.3) sha256=1388d0563e13d2758c1089e35e973a3249e955c659592d10e5b77c468f628a99
-  pg (1.6.3-x64-mingw-ucrt) sha256=cdff974cbde6935e07b8f5cc3c2af7d320bc5263bde06acaae08302194ebf5e1
-  pg (1.6.3-x86_64-darwin) sha256=ee2e04a17c0627225054ffeb43e31a95be9d7e93abda2737ea3ce4a62f2729d6
-  pg (1.6.3-x86_64-linux) sha256=5d9e188c8f7a0295d162b7b88a768d8452a899977d44f3274d1946d67920ae8d
-  pg_query (6.2.2) sha256=316c194160ccfac8af9a7aff55cdc5b2d13bdd8bd8734976c6bddc477e779b6f
-  pghero (3.7.0) sha256=a8d8497095dbe168bb03fe50a11309ab068cd1c1ef4c88d9bbeb97be4809f522
+  pagy (43.8.0) sha256=a95068f494b79aebf4fc0665a5957dc6e039bffd4fbc4a00df814f59ff41c016
+  parallel (2.3.0) sha256=f75a3e904101ce6a1ccb6b8dc800cbafd42166d83330192438dcf29395167a6f
+  parser (3.3.12.0) sha256=21a6d7f755d5a24dfbdc6e6b772e4e879a52e7631a88bc5a3a134606052c9828
+  pg (1.7.0) sha256=f7b536501284e883d4c9ef86dbde0313063e4aaafc23575b0017b0d572a26afb
+  pg (1.7.0-aarch64-linux) sha256=101dd3a261000eb64b03ff41a5890674b735b626dbdce88652969b59fb0b1157
+  pg (1.7.0-aarch64-linux-musl) sha256=5ca4d4619a1a39fb22de47350130956ece69cf0512858ee68dca926e46f65e4a
+  pg (1.7.0-arm64-darwin) sha256=9fa895bbe28bdd579b83ccc80464c01d1015ea7549a7919134c9f8f10c060e4b
+  pg (1.7.0-x64-mingw-ucrt) sha256=49294a4fe50746289f67a3eccccba32bcd65d52c39429e4a2bc7ea37b29583fe
+  pg (1.7.0-x86_64-darwin) sha256=7b726ba6eab8b143fb803d3b4173b0a3e4b0b032025032212f90d436785022db
+  pg (1.7.0-x86_64-linux) sha256=d0a24f448b3c874c8b2658d4efbbbefce7315c228ede84f6f6f42089d1d704b6
+  pg (1.7.0-x86_64-linux-musl) sha256=0c9bc93b6e0aca2a5b07daef00b7ec4f9882bfe21ef3872b4371f8ecffe1f1e1
+  pg_query (6.2.5) sha256=2117d4228c3c1359afca62fddba6ce5d8c56bf5e0eff148e2f2bf5292bcd676d
+  pghero (4.0.1) sha256=5fa794616065f030a9efc64b30ce34ee99f9cd7077e4d312322b7df3a9b7fa17
   phlex (2.4.1) sha256=e596717fbfe38b5271840266758779ebe75092e02629f0c170287e6290a70b12
   phlex-rails (2.4.0) sha256=2bcddbd488681acb25753bab1887d3ac150e644244ff8ba307f2171a4d0195f5
   polyglot (0.3.5) sha256=59d66ef5e3c166431c39cb8b7c1d02af419051352f27912f6a43981b3def16af
-  pp (0.6.3) sha256=2951d514450b93ccfeb1df7d021cae0da16e0a7f95ee1e2273719669d0ab9df6
+  pp (0.6.4) sha256=dfcb0fce700c41456265922884f9fe195d7fbb0674a3578e6c0f69588e82b570
   prettyprint (0.2.0) sha256=2bc9e15581a94742064a3cc8b0fb9d45aae3d03a1baa6ef80922627a0766f193
   prime (0.1.4) sha256=4d755ebf7c2994a6f3a3fee0d072063be3fff2d4042ebff6cd5eebd4747a225e
   prism (1.9.0) sha256=7b530c6a9f92c24300014919c9dcbc055bf4cdf51ec30aed099b06cd6674ef85
-  propshaft (1.3.1) sha256=9acc664ef67e819ffa3d95bd7ad4c3623ea799110c5f4dee67fa7e583e74c392
   pry (0.16.0) sha256=d76c69065698ed1f85e717bd33d7942c38a50868f6b0673c636192b3d1b6054e
-  psych (5.3.1) sha256=eb7a57cef10c9d70173ff74e739d843ac3b2c019a003de48447b2963d81b1974
-  public_suffix (6.0.2) sha256=bfa7cd5108066f8c9602e0d6d4114999a5df5839a63149d3e8b0f9c1d3558394
-  puma (7.2.0) sha256=bf8ef4ab514a4e6d4554cb4326b2004eba5036ae05cf765cfe51aba9706a72a8
+  public_suffix (7.0.5) sha256=1a8bb08f1bbea19228d3bed6e5ed908d1cb4f7c2726d18bd9cadf60bc676f623
+  puma (8.0.2) sha256=c8ed871dfbbe66448ea9ffd46692342d9804d4071522b52b5331b7b6e7b686fb
   pundit (2.5.2) sha256=e374152baa24f90b630428293faf4b4c5468fc3cc010165f7d8fcb44ce108bbd
   raabro (1.4.0) sha256=d4fa9ff5172391edb92b242eed8be802d1934b1464061ae5e70d80962c5da882
   racc (1.8.1) sha256=4a7f6929691dbec8b5209a0b373bc2614882b55fc5d2e447a21aaa691303d62f
-  rack (3.2.5) sha256=4cbd0974c0b79f7a139b4812004a62e4c60b145cba76422e288ee670601ed6d3
+  rack (3.2.7) sha256=93e13e1c24f93556671d85d2d79fa228c3485815c50d7e2f265b5330c6528fb7
   rack-contrib (2.5.0) sha256=51bd2ce82b8a3270f9173130c4cdaea72aab8b03dce8cd6af1c4344d84a32d02
   rack-cors (3.0.0) sha256=7b95be61db39606906b61b83bd7203fa802b0ceaaad8fcb2fef39e097bf53f68
   rack-oauth2 (2.2.1) sha256=c73aa87c508043e2258f02b4fb110cacba9b37d2ccf884e22487d014a120d1a5
   rack-protection (4.2.1) sha256=cf6e2842df8c55f5e4d1a4be015e603e19e9bc3a7178bae58949ccbb58558bac
-  rack-session (2.1.1) sha256=0b6dc07dea7e4b583f58a48e8b806d4c9f1c6c9214ebc202ec94562cbea2e4e9
+  rack-proxy (0.8.3) sha256=1e446a37be6d9c59647e710d2df7d23e3b0b4e1b982dab4f188a0354aa1fff0b
+  rack-session (2.1.2) sha256=595434f8c0c3473ae7d7ac56ecda6cc6dfd9d37c0b2b5255330aa1576967ffe8
   rack-test (2.2.0) sha256=005a36692c306ac0b4a9350355ee080fd09ddef1148a5f8b2ac636c720f5c463
   rackup (2.3.1) sha256=6c79c26753778e90983761d677a48937ee3192b3ffef6bc963c0950f94688868
-  rails (8.0.4) sha256=364494a32d2dc3f9d5c135d036ce47e7776684bc6add73f1037ac2b1007962db
+  rails (8.1.4) sha256=5f3ecdf9a2a3b79b2e31b8fee3b64a00f7284d76e5631f87d0e58e665911a33b
   rails-controller-testing (1.0.5) sha256=741448db59366073e86fc965ba403f881c636b79a2c39a48d0486f2607182e94
   rails-dom-testing (2.3.0) sha256=8acc7953a7b911ca44588bf08737bc16719f431a1cc3091a292bca7317925c1d
-  rails-html-sanitizer (1.7.0) sha256=28b145cceaf9cc214a9874feaa183c3acba036c9592b19886e0e45efc62b1e89
+  rails-html-sanitizer (1.7.1) sha256=e797a7c9b01e567307e317c576b49ab4168017e63eea4dba9ce3cb587e2f22c2
   rails-i18n (8.0.1) sha256=15303195450bdac9a80636cf14c7e5ada2f43907cc60fcd19bbb3f81ab45be0d
-  rails-settings-cached (2.9.6) sha256=761d6128221f1a162950b8b3911e233f3a49c6ecfd8b421110ed060e8c58a9b8
+  rails-settings-cached (2.10.0) sha256=22fcf0b0d645f20139f55fb07410e621370208c0c8f51de992566f3700301793
   rails_performance (1.6.0) sha256=712029a95c051ba98da362da98307a855bbf37f458e3cf186425bfea1ee37c48
-  railties (8.0.4) sha256=8203d853dcffab4abcdd05c193f101676a92068075464694790f6d8f72d5cb47
+  railties (8.1.4) sha256=b5e7a8e8984e33114d68af62227971960aae1e6c02bd7c9d826ffad97fff583c
   rainbow (3.1.1) sha256=039491aa3a89f42efa1d6dec2fc4e62ede96eb6acd95e52f1ad581182b79bc6a
-  rake (13.3.1) sha256=8c9e89d09f66a26a01264e7e3480ec0607f0c497a861ef16063604b1b08eb19c
+  rake (13.4.2) sha256=cb825b2bd5f1f8e91ca37bddb4b9aaf345551b4731da62949be002fa89283701
   rb-fsevent (0.11.2) sha256=43900b972e7301d6570f64b850a5aa67833ee7d87b458ee92805d56b7318aefe
   rb-inotify (0.11.1) sha256=a0a700441239b0ff18eb65e3866236cd78613d6b9f78fea1f9ac47a85e47be6e
+  rbs (4.2.0) sha256=51f7b886dcc05bc09e10b901daa6a81829f6adc03101d6ca9ea4aac6103e0674
   rdf (3.3.4) sha256=a77fa0821e5b4e2bea9fdbb7c9d980564c89d27e81979690ce5c9e6bc80859c1
-  rdoc (7.2.0) sha256=8650f76cd4009c3b54955eb5d7e3a075c60a57276766ebf36f9085e8c9f23192
+  rdoc (8.1.0) sha256=befc37880a5cfd36dcb176c748b5fd5ee39dd3536a75e81824e4972ce230f60a
   readline (0.0.4) sha256=6138eef17be2b98298b672c3ea63bf9cb5158d401324f26e1e84f235879c1d6a
   redis (5.4.1) sha256=b5e675b57ad22b15c9bcc765d5ac26f60b675408af916d31527af9bd5a81faae
-  redis-client (0.26.2) sha256=1336fb5a7202d398b719531853c184b7c9cbdcace1f00f8356062b9dfba6779b
+  redis-client (0.30.1) sha256=5151bc5c7bbfe48623732cdae3b900d8a22dc691cc7cdfacfb351ac55116522d
   redis-namespace (1.11.0) sha256=e91a1aa2b2d888b6dea1d4ab8d39e1ae6fac3426161feb9d91dd5cca598a2239
   redlock (2.0.6) sha256=de262f7d7c78112435b6b356766b7733e05c452f25cf66c23b0eec1dc2893dde
   refract (1.1.0) sha256=ee3b9627e39f7692831101e2fedd73e0d09a592ff5d5c05f171d14211fc7a9c7
-  regexp_parser (2.11.3) sha256=ca13f381a173b7a93450e53459075c9b76a10433caadcb2f1180f2c741fc55a4
-  reline (0.6.3) sha256=1198b04973565b36ec0f11542ab3f5cfeeec34823f4e54cebde90968092b1835
+  regexp_parser (2.13.1) sha256=5aedb6b7c35688f51e86eef17a15374dfd287c83f4ca644b2c5f3ec50a33b44b
+  reline (0.7.0) sha256=5b012d8e55dbf9d450f12bde2cf7d15ff546ae80b3f8f3b30e570d431815583d
   request_store (1.7.0) sha256=e1b75d5346a315f452242a68c937ef8e48b215b9453a77a6c0acdca2934c88cb
-  responders (3.2.0) sha256=89c2d6ac0ae16f6458a11524cae4a8efdceba1a3baea164d28ee9046bd3df55a
+  responders (3.2.1) sha256=c2772970cbda654c0e772d852e5a851e82cd8e96f5fa958650861ba75b8ffa84
   reverse_markdown (3.0.2) sha256=818ebb92ce39dbb1a291690dd1ec9a6d62530d4725296b17e9c8f668f9a5b8af
   rexml (3.4.4) sha256=19e0a2c3425dfbf2d4fc1189747bdb2f849b6c5e74180401b15734bc97b5d142
-  roda (3.98.0) sha256=c1147d42322305168df91f9a13b7dcadf4b1fe7171fb9598ca444e7618362428
+  roda (3.107.0) sha256=bf40c7a0f1fcd037ec10589a1dc98fc52ced1aece803670194ec7af0f0c77c06
   rolify (6.0.1) sha256=fe45fbf70c4033ccada6f9ccc02b946eeaad044ea5d3e38546ae408d3adeb5b6
+  rouge (5.1.0) sha256=b77c632842ab7f5147940212f0345808cccfbce864fd5b631d7d12a35ac85452
   rspec (3.13.2) sha256=206284a08ad798e61f86d7ca3e376718d52c0bc944626b2349266f239f820587
   rspec-core (3.13.6) sha256=a8823c6411667b60a8bca135364351dda34cd55e44ff94c4be4633b37d828b2d
   rspec-expectations (3.13.5) sha256=33a4d3a1d95060aea4c94e9f237030a8f9eae5615e9bd85718fe3a09e4b58836
-  rspec-mocks (3.13.7) sha256=0979034e64b1d7a838aaaddf12bf065ea4dc40ef3d4c39f01f93ae2c66c62b1c
-  rspec-rails (8.0.3) sha256=b0a440e7a10700317d898a014852e26660867298c4076dbc3baa99c768b79dc1
+  rspec-mocks (3.13.8) sha256=086ad3d3d17533f4237643de0b5c42f04b66348c28bf6b9c2d3f4a3b01af1d47
+  rspec-rails (8.0.4) sha256=06235692fc0892683d3d34977e081db867434b3a24ae0dd0c6f3516bad4e22df
   rspec-support (3.13.7) sha256=0640e5570872aafefd79867901deeeeb40b0c9875a36b983d85f54fb7381c47c
   rswag (2.17.0) sha256=aba267bd205f0f4f8db53277182897f125890338731971641add050f7911414c
   rswag-api (2.17.0) sha256=728b336b65168ab8ab6024b0e5d267b485c22ccdeb9dfbfb6ec3bac423545a13
   rswag-specs (2.17.0) sha256=a3b2bdf6df89f8741fe4a4ee47ceb1e77dc13e1c96bbe07352117d6e61afa9e3
   rswag-ui (2.17.0) sha256=5f707b9b5e8171ddf9f519f6e401e79e419bd1d07387508603e76124f2443212
-  rubocop (1.84.2) sha256=5692cea54168f3dc8cb79a6fe95c5424b7ea893c707ad7a4307b0585e88dbf5f
-  rubocop-ast (1.49.0) sha256=49c3676d3123a0923d333e20c6c2dbaaae2d2287b475273fddee0c61da9f71fd
-  rubocop-capybara (2.22.1) sha256=ced88caef23efea53f46e098ff352f8fc1068c649606ca75cb74650970f51c0c
+  rubocop (1.91.0) sha256=9c82b7bf391c5d7e3798c5b9996e22a1fe3bd7468e351dfdeb96140c058296d0
+  rubocop-ast (1.50.0) sha256=b9ca88300da0803ee222ad20cdb30494c0a784eed06fdc35d254b06d662788db
+  rubocop-capybara (3.1.0) sha256=1712900b04178272b643f7bffa385f7b1d157c4f83a0ad502ae10690e18f5096
   rubocop-factory_bot (2.28.0) sha256=4b17fc02124444173317e131759d195b0d762844a71a29fe8139c1105d92f0cb
-  rubocop-i18n (3.2.3) sha256=9620228f372892c0e6c0a3a73d7caed964a932404bee567e5ff4b8292e2a2bda
+  rubocop-i18n (3.3.0) sha256=6cd5977aeac9eb9e34962c0d2bd8e0225a4b43117d21b7e315dc56500c38a96b
   rubocop-performance (1.26.1) sha256=cd19b936ff196df85829d264b522fd4f98b6c89ad271fa52744a8c11b8f71834
   rubocop-pundit (0.1.0)
   rubocop-rails (2.34.3) sha256=10d37989024865ecda8199f311f3faca990143fbac967de943f88aca11eb9ad2
-  rubocop-rspec (3.9.0) sha256=8fa70a3619408237d789aeecfb9beef40576acc855173e60939d63332fdb55e2
-  rubocop-rspec_rails (2.32.0) sha256=4a0d641c72f6ebb957534f539d9d0a62c47abd8ce0d0aeee1ef4701e892a9100
+  rubocop-rspec (3.10.2) sha256=0b3e2ecc592cd10ecbf0095bb58d1e357905276e069643523cc19eb7495f65e2
+  rubocop-rspec_rails (2.33.0) sha256=669e0a7a9a5fca6d6ccaf853ac65b5b8bdfde3519f604616f2c5278cbf565689
+  rubocop-yard (1.3.0) sha256=29bc44274e0b10d7db60655e84089328c0aceadd246d24f8e963c67949a60269
   ruby-progressbar (1.13.0) sha256=80fc9c47a9b640d6834e0dc7b3c94c9df37f08cb072b7761e4a71e22cff29b33
-  ruby-vips (2.3.0) sha256=e685ec02c13969912debbd98019e50492e12989282da5f37d05f5471442f5374
   rubyzip (2.4.1) sha256=8577c88edc1fde8935eb91064c5cb1aef9ad5494b940cf19c775ee833e075615
-  scoped_search (4.3.1) sha256=0b013af6576d7393813e65a6c6971a60bfa6188cc95ac8702f06dfa3e4f64940
-  scout_apm (6.1.1) sha256=e7e37e2ce00e1fc248ba80059d5fd57792d06029ba657baf931f1b8b49ebda9d
+  scoped_search (5.0.0) sha256=eb797af7bb9e51d1e6256b5d2b88214fb4ec9277b298939831697352dc12aeb2
+  scout_apm (6.3.1) sha256=61f79ba5af6ebce7efbfd19e0312b9ec9186517ebe355efa914f461c6b508a80
   securerandom (0.4.1) sha256=cc5193d414a4341b6e225f0cb4446aceca8e50d5e1888743fac16987638ea0b1
-  selenium-webdriver (4.41.0) sha256=cdc1173cd55cf186022cea83156cc2d0bec06d337e039b02ad25d94e41bedd22
+  selenium-webdriver (4.51.0) sha256=09edf1b7fc360e0570bac609676f804ed527fe0b2f285e03233561e29b0ec105
   shellany (0.0.1) sha256=0e127a9132698766d7e752e82cdac8250b6adbd09e6c0a7fbbb6f61964fedee7
-  shrine (3.6.0) sha256=d361b7e5a452d65d900f3326ed99fe343d0d3b2ce17e012fc04ae85b0373358c
-  shrine-tus (2.1.1) sha256=fc16e11b7f806963b0ba8d61271bb5fbae24d8065aa8eed889abc9f46e841f99
-  shrine-url (2.4.1) sha256=e086a9c3017b881483a8aaa516b369cfc3bc6dcbbe2bff55a26c8ace08634429
-  sidekiq (8.0.10) sha256=37ccd8da8d46f6779b8655cb30c1bfcb0decd57e890ff56d8b8252a5d9a84cd6
-  sidekiq-cron (2.3.1) sha256=96ab3da372289a30dc744c1daa2ae2e85960b2444a6f6ed68df1ff7882c44aac
+  shrine (3.10.2) sha256=c41f392ee55609575e0fd4634fdb6a144aa37b29db6c6cd90e9bf92ae117e6aa
+  shrine-tus (3.0.0) sha256=932344c54569eb260d9533edeb0cbb72cdfd5955d0ec861ea08dda024c6f486d
+  shrine-url (2.4.2) sha256=7900500b41c42b68d420cab173cb351775fda0381661d6ac13305c45576d01a0
+  sidekiq (8.1.7) sha256=91ad48c7e6c32e1846bf1d5b74c27948758049b93fed0cb539f8d586c7de3415
+  sidekiq-cron (2.4.0) sha256=25595c5aee0c16d13a89466e5108af047fa4cfbf388199b39e1a600ca39472d4
   simple_po_parser (1.1.6) sha256=122687d44d3de516a0e69e2f383a4180f5015e8c5ed5a7f2258f2b376f64cbf3
-  simplecov (0.22.0) sha256=fe2622c7834ff23b98066bb0a854284b2729a569ac659f82621fc22ef36213a5
-  simplecov-cobertura (3.1.0) sha256=6d7f38aa32c965ca2174b2e5bd88cb17138eaf629518854976ac50e628925dc5
-  simplecov-html (0.13.2) sha256=bd0b8e54e7c2d7685927e8d6286466359b6f16b18cb0df47b508e8d73c777246
-  simplecov_json_formatter (0.1.4) sha256=529418fbe8de1713ac2b2d612aa3daa56d316975d307244399fa4838c601b428
+  simplecov (1.3.2) sha256=2a22ec1759f1b8db60881a2e038758956fc69ef93ed669be0bde0678de6d0e85
+  simplecov-cobertura (4.0.0) sha256=e4fb3159b1ecea545b44f5452a8611305323e78ad23eae8aed35924d072e01ea
   singleton (0.3.0) sha256=83ea1bca5f4aa34d00305ab842a7862ea5a8a11c73d362cb52379d94e9615778
   smart_properties (1.17.0) sha256=f9323f8122e932341756ddec8e0ac9ec6e238408a7661508be99439ca6d6384b
   spdx (4.1.5) sha256=e9e4cf58e8ccea488b5ad029dd7c0a4cdcdaf194ad14635a6b85e8bce513a83b
-  spring (4.4.2) sha256=22f61bacd8dc8595cedcdc738de46d7fc18be4d7a770986760344c924f485ce7
-  sqlite3 (2.8.1) sha256=acd0ac7912a4d92b2484b5befb6faa8d496497eb1e38bdbe8d7818fb8d05d726
-  sqlite3 (2.8.1-x64-mingw-ucrt) sha256=f3cd0f188c156f54787ced89b1875873537b3d4cf26e9af042dcba883799f53a
-  sqlite3 (2.8.1-x86_64-darwin) sha256=0028f5dd0b7a1ee6f1dadf31fc632abf7d815cb0baa0606549634fa45578f92e
-  sqlite3 (2.8.1-x86_64-linux-gnu) sha256=878f4a0c5c2c4d9d4345afe2a142a87805f388a24aa8a3c2dfe2f964d7686b7a
+  spring (4.7.0) sha256=f81bf6d41f05518ed5d0128ce5c75fb6dd9c6153f158129c8b85c4461ca0b72c
+  sqlite3 (2.10.0) sha256=3fc6c4ac2249b1c54099e7b80e57afdd678e648c1f54de8ad3b4c775195c661a
+  sqlite3 (2.10.0-aarch64-linux-gnu) sha256=dafeea94182af2eb53a10797be359fa6ec4270532bd45255d1c2beb69f2eb743
+  sqlite3 (2.10.0-aarch64-linux-musl) sha256=ec4ffedded0bd8579629e14d0647cfee9092c0af0009c05d6404d90857b1cb8b
+  sqlite3 (2.10.0-arm64-darwin) sha256=f619f33adfd01a1827e8764a3da92b289c1a99d93707d021a242dccba6909c4e
+  sqlite3 (2.10.0-x64-mingw-ucrt) sha256=ec284ace2bca873737d0e8818f8eb31e5b84936b694f95933514872929b945d0
+  sqlite3 (2.10.0-x86_64-darwin) sha256=67306588548e62095855a511285daf33389d7f4311c1c33a1addd23e2b90cec5
+  sqlite3 (2.10.0-x86_64-linux-gnu) sha256=295f48b240ba663efa2e3b6f38cbc0f19f5c8a2823a71fda3bf15531be5dd0e8
+  sqlite3 (2.10.0-x86_64-linux-musl) sha256=876dd86a15c7828075ff7612e3d0ab0eb2eba0d8485b13fd4000e8a335f86bc5
   sqlite3_ar_regexp (3.0.0) sha256=90ce99f00b9256721104550853a227e31972c6488963f203aa50f053a8c7c005
-  standard (1.54.0) sha256=7a4b08f83d9893083c8f03bc486f0feeb6a84d48233b40829c03ef4767ea0100
+  standard (1.57.0) sha256=4a65ea92421fbaf77fb54da91e16093cf79b335b8f62c35aaa3dd714c8592858
   standard-custom (1.0.2) sha256=424adc84179a074f1a2a309bb9cf7cd6bfdb2b6541f20c6bf9436c0ba22a652b
   standard-performance (1.9.0) sha256=49483d31be448292951d80e5e67cdcb576c2502103c7b40aec6f1b6e9c88e3f2
   starry (0.2.0) sha256=2696b0a165694269177bd7d98f77b6e76fd62b69455f297684ba416088d429b1
   stimulus-rails (1.3.4) sha256=765676ffa1f33af64ce026d26b48e8ffb2e0b94e0f50e9119e11d6107d67cb06
   stopwords-filter2 (0.1.0) sha256=3b24452fd213c9c8a612b4f76babf205920d963b76e9413aabfe69d6e9c0cbea
   string-similarity (2.1.0) sha256=ab949bdd39fdeeedf64fc6a40a75546419a9d36bdb370f2dbbfc488bcc00a3bf
-  stringio (3.2.0) sha256=c37cb2e58b4ffbd33fe5cd948c05934af997b36e0b6ca6fdf43afa234cf222e1
+  strscan (3.1.8) sha256=aae2db611a225559f21ffbb71765c9a4e60fd262534a9ea84f4f11c7f32f679e
   swd (2.0.3) sha256=4cdbe2a4246c19f093fce22e967ec3ebdd4657d37673672e621bf0c7eb770655
-  sys-cpu (1.2.0) sha256=a5148712c76509ae1fc7548cf572162d678eb200f99aa520e7c68e9b42c1a6d4
-  sys-filesystem (1.5.5) sha256=6f995890a734b9f0aa55df5e09d99adeb9fd1c288f2c4097269a1f8c95e15033
+  sys-cpu (1.3.0) sha256=feafc0236eda0e5d3779f677b91a43549e535d99405e1c55018d120b2c3d06aa
+  sys-cpu (1.3.0-universal-mingw32) sha256=170d024d1044fffde4e052dd81d58dfcedac6b50ecb694e272cc1dac247f5d82
+  sys-filesystem (1.6.0) sha256=e2a7183e147e9b95aaa1217d65b3e3b479861c554acd18ec36aebb91398b45f6
   terminal-table (4.0.0) sha256=f504793203f8251b2ea7c7068333053f0beeea26093ec9962e62ea79f94301d2
   text (1.3.1) sha256=2fbbbc82c1ce79c4195b13018a87cbb00d762bda39241bb3cdc32792759dd3f4
   thor (1.5.0) sha256=e3a9e55fe857e44859ce104a84675ab6e8cd59c650a49106a05f55f136425e73
-  timeout (0.6.0) sha256=6d722ad619f96ee383a0c557ec6eb8c4ecb08af3af62098a0be5057bf00de1af
+  timeout (0.6.1) sha256=78f57368a7e7bbadec56971f78a3f5ecbcfb59b7fcbb0a3ed6ddc08a5094accb
   to_regexp (0.2.1) sha256=3b458ccd12e850816ca54b38fc592422a9bf412bb2d604ba23d4506ca15beae5
   translation (1.41) sha256=8a6e66fb158b7b9fdf53920db1ea587f2e00c2f705cfb0f18a8e714f6dc19f01
   treetop (1.6.18) sha256=a3043f32f1c652aa2abdf3a3848edb2d2f69897257af2675516ac61355c183da
@@ -1405,32 +1479,38 @@ CHECKSUMS
   tzinfo (2.0.6) sha256=8daf828cc77bcf7d63b0e3bdb6caa47e2272dcfaf4fbfe46f8c3a9df087a829b
   tzinfo-data (1.2025.2) sha256=a92375a1fbb47d38fe88fd514c40a38cc8f97d168da2a6479f15185e86470939
   unicode (0.4.4.5) sha256=42f294bfc8e186d29da89d1f766071505a20a22776168a31bb3408e03fa7a9d7
-  unicode-display_width (3.2.0) sha256=0cdd96b5681a5949cdbc2c55e7b420facae74c4aaf9a9815eee1087cb1853c42
-  unicode-emoji (4.2.0) sha256=519e69150f75652e40bf736106cfbc8f0f73aa3fb6a65afe62fefa7f80b0f80f
-  uniform_notifier (1.18.0) sha256=4787785556f66f6418486da0f1d78b3239aaff98e2e7938fb05e2062b0ffce9d
-  uri (1.1.1) sha256=379fa58d27ffb1387eaada68c749d1426738bd0f654d812fcc07e7568f5c57c6
+  unicode-display_width (3.3.0) sha256=4b7aa66a4b11db50f6f7e98411215cd0dd10eaecb665d36eec5bcacb3fa0b613
+  unicode-emoji (4.3.0) sha256=11c02fa73290378c066bb0562cd4c87d8e1b706fbbe0059ca12746a4244de8ce
+  uniform_notifier (1.18.1) sha256=3745b83a6ed88daa5cf08c662f5b8786a8c438c21e103466519f1c6e641fd204
+  uri (1.1.2) sha256=89292e98eabbef6248b0a0ed5e7e398e152f83f17560023a6d94a7f492b169fb
   user_agent_parser (2.21.0) sha256=d945d914af9955a499a62038fe97d3ac3416b69e5243b3298c8755b48f3f57c7
   useragent (0.16.11) sha256=700e6413ad4bb954bb63547fa098dddf7b0ebe75b40cc6f93b8d54255b173844
   validate_url (1.0.15) sha256=72fe164c0713d63a9970bd6700bea948babbfbdcec392f2342b6704042f57451
   vcr (6.4.0) sha256=077ac92cc16efc5904eb90492a18153b5e6ca5398046d8a249a7c96a9ea24ae6
+  vite_rails (3.11.1) sha256=61fa4a7c9248fc28f22a05e0760810bf79f645b776c721d888a815c5d21dd338
+  vite_ruby (3.10.2) sha256=db465451eb180abbdc81f596ba63671d2b2552e2bb7bf3c1f7b79f9d58ca9a86
   warden (1.2.9) sha256=46684f885d35a69dbb883deabf85a222c8e427a957804719e143005df7a1efd0
-  warning (1.5.0) sha256=0f12c49fea0c06757778eefdcc7771e4fd99308901e3d55c504d87afdd718c53
+  warning (1.6.0) sha256=a49cdfae19fb77d19afff2efbe45f8ab759e9cd25b4e4ce2c79dbaf46bdb6c9e
   web-console (4.3.0) sha256=e13b71301cdfc2093f155b5aa3a622db80b4672d1f2f713119cc7ec7ac6a6da4
   webfinger (2.1.3) sha256=567a52bde77fb38ca6b67e55db755f988766ec4651c1d24916a65aa70540695c
-  webmock (3.26.1) sha256=4f696fb57c90a827c20aadb2d4f9058bbff10f7f043bd0d4c3f58791143b1cd7
+  webmock (3.34.0) sha256=72eed29dc8c00148d592acaedaaa6b869e2e397de57dfc8602b84aa834f46b33
   websocket (1.2.11) sha256=b7e7a74e2410b5e85c25858b26b3322f29161e300935f70a0e0d3c35e0462737
-  websocket-driver (0.8.0) sha256=ed0dba4b943c22f17f9a734817e808bc84cdce6a7e22045f5315aa57676d4962
+  websocket-driver (0.8.2) sha256=97c556b019bf3410b4961002ac501621e9322d3f8a7bc02161a09301cc4c4146
   websocket-extensions (0.1.5) sha256=1c6ba63092cda343eb53fc657110c71c754c56484aad42578495227d717a8241
-  with_model (2.2.0) sha256=eb0f498752391917e8c0a990951a343756bb89df2d12190faa5915a3fd99277e
+  win32ole (1.9.3) sha256=01f43dc5dc13806e6e58204f538b4a28f3d85968ea89074abc9a3cd118e94d96
+  with_model (2.5.0) sha256=2e5870d4325cd4c8af91af85a5b62f48fb2113fb7af1248be0b667143c1fef8f
   xpath (3.2.0) sha256=6dfda79d91bb3b949b947ecc5919f042ef2f399b904013eb3ef6d20dd3a4082e
-  yard (0.9.38) sha256=721fb82afb10532aa49860655f6cc2eaa7130889df291b052e1e6b268283010f
-  yard-lint (1.4.0) sha256=7dd88fbb08fd77cb840bea899d58812817b36d92291b5693dd0eeb3af9f91f0f
-  zaru (1.0.1) sha256=9bc6e3ea24d3253eaf812a00c826f24df5791523e3a3cef128a1508512ca1f3f
-  zeitwerk (2.7.5) sha256=d8da92128c09ea6ec62c949011b00ed4a20242b255293dd66bf41545398f73dd
+  yaml (0.4.0) sha256=240e69d1e6ce3584d6085978719a0faa6218ae426e034d8f9b02fb54d3471942
+  yard (0.9.45) sha256=52e211493f7cb8a3ebf7e104a25a1e73937a3103092545d34cb88fafebb3dc51
+  yard-activerecord (0.0.17) sha256=ba485dbf789795c2e9c296ffe6e5902ddb28fb50a6eef70e970746199134e055
+  yard-activesupport-concern (0.0.1) sha256=be790cb0efc23e2e87677063598ac8b743586154657bbd9655a7f03ce78390ef
+  yard-lint (1.12.0) sha256=e9899cfb09e9cdc33bf300933981f87abea9bebd9a83d679209a5d4ce3b0a937
+  zaru (1.1) sha256=5c2f8b83d9598da062ed146bd464d00d5f1f53bc80d4abf8c5aeacd6f1a4406a
+  zeitwerk (2.8.3) sha256=2c85125a8467ce069e20123d1e709a08955c9d29c118c25b46b7b7fafdbb92e5
   zxcvbn (0.1.10) sha256=46e49a7cadcaab543b0073715341607ed99ffcacfc96d6f883bf1bfefaf0aaa5
 
 RUBY VERSION
    ruby 3.4.11
 
 BUNDLED WITH
-   2.6.2
+   2.7.2
diff --git a/pkgs/by-name/ma/manyfold/gemset.nix b/pkgs/by-name/ma/manyfold/gemset.nix
index 65b946d5f680..ee4f81ea6346 100644
--- a/pkgs/by-name/ma/manyfold/gemset.nix
+++ b/pkgs/by-name/ma/manyfold/gemset.nix
@@ -1,4 +1,15 @@
 {
+  action_text-trix = {
+    dependencies = [ "railties" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "02a0yz97d12cf6wcj5r43ak57mhlcj4r84k5ma2g570046aga4kh";
+      type = "gem";
+    };
+    version = "2.1.19";
+  };
   actioncable = {
     dependencies = [
       "actionpack"
@@ -11,10 +22,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17z0flj504z9d5hmzmd8g2gmaiz1a3yndvkxmbz6qrkvjzr2pnxa";
+      sha256 = "04bzm9z05dllly0yy6jpgkmd0vmdqpc2lxvdr76irq31r3w75kfg";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.4";
   };
   actionmailbox = {
     dependencies = [
@@ -29,10 +40,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03yqbiiz9z1nqy4n7rhjpavn20lx5rvjbq0sl0dkvdiga15662zd";
+      sha256 = "1sq679wp7f18bc88svhfdbjn8kv3ia5sfglgap773dpbfzjjaicw";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.4";
   };
   actionmailer = {
     dependencies = [
@@ -47,10 +58,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jyyfp786csg4hmsxfywi8131p1pk51jzi8i9d9zn2lzw7c714iv";
+      sha256 = "14zhp9s8cmb7scmhxmanir7syrljcdik6792iyinxr1afvb9abgq";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.4";
   };
   actionpack = {
     dependencies = [
@@ -73,13 +84,14 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nyd4f58r11b0x5gsjlnyk2k9y2kd0zhv8szf82g9j1j5xccfr03";
+      sha256 = "190fwdv8rx9ixr9y020szwr5nzpsh141iz768mv5l6dya7696m14";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.4";
   };
   actiontext = {
     dependencies = [
+      "action_text-trix"
       "actionpack"
       "activerecord"
       "activestorage"
@@ -91,10 +103,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0h13x9y767i9nan09jyhiw32s1gmdmcb4mjld1jvhadcd019gcs0";
+      sha256 = "0i7nvd06ydm5x4h0pch1m9ifrqd82dqb363xzh8zjsnslyz9kvik";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.4";
   };
   actionview = {
     dependencies = [
@@ -113,10 +125,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0j0n38p02s73r9a8fg615z8m78n9agpf9d9b0v7i97m5wwgc9lsv";
+      sha256 = "0xk0487vhlkklcfcj973nnxgsryb7d12ncl8sax9m5jdgk8fzwgg";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.4";
   };
   activejob = {
     dependencies = [
@@ -127,10 +139,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1knc9xwfnyqcxqzfsfix210ai2yhw9ps7j19aq5bk30n1rfsij6b";
+      sha256 = "16a0h9wc6nmf7k3wiq7fhi42l83g6kwgxv4vy3swiiacipnv5maf";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.4";
   };
   activejob-status = {
     dependencies = [
@@ -146,7 +158,7 @@
     };
     version = "1.0.2";
   };
-  activejob-uniqueness = {
+  activejob-unique = {
     dependencies = [
       "activejob"
       "redlock"
@@ -155,25 +167,27 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "13w24pfshl86r70d0xgnqzya2f8r0y2x59m2c1a8kbhb7bq2i4nk";
+      sha256 = "1r8kag0ij8n4f69lq9ffp0s1gdzd9zyv3jb1phzl5jgha2h730km";
       type = "gem";
     };
-    version = "0.4.0";
+    version = "0.5.1";
   };
   activemodel = {
     dependencies = [ "activesupport" ];
     groups = [
       "default"
       "development"
+      "postgres"
+      "sqlite3"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1z8dff84qgqinhwsj0i91r674vvg412kg72162zv216i7jn4yklg";
+      sha256 = "1s50ww57lm2qysr2vryfvj1xll7pp09dnmv1y2jql4dx4z0hc2cs";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.4";
   };
   activerecord = {
     dependencies = [
@@ -184,29 +198,17 @@
     groups = [
       "default"
       "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0cmz9k27zy0746zpljg28ir4857df9r3nza4c1acmrcr2wbjr8xx";
-      type = "gem";
-    };
-    version = "8.0.4";
-  };
-  activerecord-enhancedsqlite3-adapter = {
-    dependencies = [
-      "activerecord"
+      "postgres"
       "sqlite3"
+      "test"
     ];
-    groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0agkari4bjq706mdg2mhhsd1pbf81s60024898ppki0446ja9yaw";
+      sha256 = "0kxh03zk69y5nrvpky5a068kmh7a2a9r1akzplqr4v14gzm5fj9v";
       type = "gem";
     };
-    version = "0.8.0";
+    version = "8.1.4";
   };
   activerecord-nulldb-adapter = {
     dependencies = [ "activerecord" ];
@@ -231,20 +233,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hx0chzrszc3kbjn8psagxaaas4ns5479kr0kxkc36685yb15ws7";
+      sha256 = "1a67hni2l39ig4i91k7laqmzh9xngj3prd9jnghfaqzfr4z6z5gl";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.4";
   };
   activesupport = {
     dependencies = [
       "base64"
-      "benchmark"
       "bigdecimal"
       "concurrent-ruby"
       "connection_pool"
       "drb"
       "i18n"
+      "json"
       "logger"
       "minitest"
       "securerandom"
@@ -254,16 +256,18 @@
     groups = [
       "default"
       "development"
+      "postgres"
       "production"
+      "sqlite3"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0np97w7kc9dx7kx092nzhy3g6qxmqivcsfnzlzjzmd9kfxn3ljl9";
+      sha256 = "1pw09rmd9f9x0i0ai11ajcf6c7xvi48pn8sbjf8q7z648gzd67c9";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.4";
   };
   acts-as-taggable-on = {
     dependencies = [
@@ -300,10 +304,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mxhjgihzsx45l9wh2n0ywl9w0c6k70igm5r0d63dxkcagwvh4vw";
+      sha256 = "1by7h2lwziiblizpd5yx87jsq8ppdhzvwf08ga34wzqgcv1nmpvz";
       type = "gem";
     };
-    version = "2.8.8";
+    version = "2.9.0";
   };
   aes_key_wrap = {
     groups = [ "default" ];
@@ -316,14 +320,15 @@
     version = "1.1.0";
   };
   altcha-rails = {
+    dependencies = [ "base64" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1r7s6p68b1s8falb4z816fsx4sm4hrmjzawplwqfgfls8f0z180d";
+      sha256 = "1r1fyb35rak59nnrdqsgnskmjj9askzvxy8ql58kjgbzl2hjydp3";
       type = "gem";
     };
-    version = "0.0.6";
+    version = "0.1.0";
   };
   arel_extensions = {
     dependencies = [ "activerecord" ];
@@ -331,10 +336,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rzbcmss825i769nc88m829hhr5ndsc4fmbkkmnya07n330mzlk2";
+      sha256 = "0l5l5np66r5fj0d2sw9v3m9k0zwc2cvwnkxih2pmr59f3k7723yf";
       type = "gem";
     };
-    version = "2.4.0";
+    version = "2.5.0";
   };
   assimp-ffi = {
     dependencies = [ "ffi" ];
@@ -388,10 +393,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1m8v8435x7y2pn51mznbfs9hcnld8j4b5wprhqjzbpyfymjiqsz8";
+      sha256 = "1ricg12kp74nyk9m5pna9x3pssxmd4ghb2xzrfjkxz8llhkmn176";
       type = "gem";
     };
-    version = "1.1222.0";
+    version = "1.1294.0";
   };
   aws-sdk-core = {
     dependencies = [
@@ -402,15 +407,16 @@
       "bigdecimal"
       "jmespath"
       "logger"
+      "rexml"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "070gpczwmc6864wnx6zc4622yld14aj3yy15hg972jqjhpvyw550";
+      sha256 = "1iljck5b1s02vagyvgivg9j81nk2wl721qwfd33cws7ngyfd2am9";
       type = "gem";
     };
-    version = "3.243.0";
+    version = "3.257.0";
   };
   aws-sdk-kms = {
     dependencies = [
@@ -421,10 +427,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1f2fzfmi51vq02a8r711sgn7605l2z5dzkvh29pxgmvbn98kzkj7";
+      sha256 = "1756vjcbz034aw7mzyqxh13bgsssgz573sc7mk0xbs9vpfbh0jq9";
       type = "gem";
     };
-    version = "1.122.0";
+    version = "1.132.0";
   };
   aws-sdk-s3 = {
     dependencies = [
@@ -436,10 +442,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1kh17f4y1n7wghiiq0ravlk8hkvb48qc05fk5k6l7qw5v4h0ps8m";
+      sha256 = "088jx8a6lwdgsz3kfqljj2dzr65chk0ryyp478b2zc781mx76f5i";
       type = "gem";
     };
-    version = "1.215.0";
+    version = "1.233.2";
   };
   aws-sigv4 = {
     dependencies = [ "aws-eventstream" ];
@@ -456,7 +462,9 @@
     groups = [
       "default"
       "development"
+      "postgres"
       "production"
+      "sqlite3"
       "test"
     ];
     platforms = [ ];
@@ -482,25 +490,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1krd99p9828n07rcjjms56jaqv7v6s9pn7y6bppcfhhaflyn2r2r";
-      type = "gem";
-    };
-    version = "3.1.21";
-  };
-  benchmark = {
-    groups = [
-      "default"
-      "development"
-      "production"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0v1337j39w1z7x9zs4q7ag0nfv4vs4xlsjx2la0wpv8s6hig2pa6";
+      sha256 = "0clhya4p8lhjj7hp31inp321wgzb0b5wbwppmya5sw1dikl7400z";
       type = "gem";
     };
-    version = "0.5.0";
+    version = "3.1.22";
   };
   better_content_security_policy = {
     dependencies = [ "rails" ];
@@ -538,7 +531,9 @@
     groups = [
       "default"
       "development"
+      "postgres"
       "production"
+      "sqlite3"
       "test"
     ];
     platforms = [ ];
@@ -578,10 +573,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "057jsch213i42qgdsz2vg1b190n2xvvbi3hgprc8nmaqim2ly9f1";
+      sha256 = "06xz31vjlw3drpl27csk8q9ymi8ay0f85mb356h79kg62mq275na";
       type = "gem";
     };
-    version = "1.23.0";
+    version = "1.26.0";
   };
   brakeman = {
     dependencies = [ "racc" ];
@@ -589,10 +584,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vyg9l6xivamb49r4kzkcw12r9x943kv79wsvwslhm1qjvx23ybv";
+      sha256 = "01vyq7yn1g5psz4fm67y4l25sv3yi97scjf89cpq89a99qhybafg";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.0";
   };
   browser = {
     groups = [
@@ -632,10 +627,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zwq7g98c1mdigahb50c980a0fcc4ib1m9ivmgf3f8gc6qk7wjv0";
+      sha256 = "057xsiwhr6yyd1i8f8pl662cnp0pkcyz1wvxv1bqa3ry69hp58k1";
       type = "gem";
     };
-    version = "8.1.0";
+    version = "8.3.0";
   };
   byebug = {
     dependencies = [ "reline" ];
@@ -647,12 +642,6 @@
       {
         engine = "maglev";
       }
-      {
-        engine = "mingw";
-      }
-      {
-        engine = "mingw";
-      }
       {
         engine = "ruby";
       }
@@ -724,10 +713,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rj7agrnd1a4282vg13qkpwky0379svdb2z2lc0wl8588q6ikjx3";
+      sha256 = "1fzqwshg1xzbdm97havskfp6wifsgbjii00dzba0y6bih4lk1jk1";
       type = "gem";
     };
-    version = "0.4.2";
+    version = "0.5.2";
   };
   childprocess = {
     dependencies = [ "logger" ];
@@ -770,10 +759,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "18zyph1r5ladwyan68l4avmyy8wfccnkf4j9wkclrnzh0y0ddqxq";
+      sha256 = "1fb5vwgjx62zjk32hkrlq69sklmglp72z7yd3hx8jjklcjq50w44";
       type = "gem";
     };
-    version = "3.0.0";
+    version = "3.0.1";
   };
   coderay = {
     groups = [
@@ -793,44 +782,39 @@
     groups = [
       "default"
       "development"
+      "postgres"
       "production"
+      "sqlite3"
       "test"
     ];
     platforms = [
       {
         engine = "jruby";
       }
-      {
-        engine = "mingw";
-      }
-      {
-        engine = "mingw";
-      }
-      {
-        engine = "mswin";
-      }
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1aymcakhzl83k77g2f2krz07bg1cbafbcd2ghvwr4lky3rz86mkb";
+      sha256 = "1qfi2ns3zwkgq616fc127xiqhan7g7m7gqpwriwcr34nds1vxwdj";
       type = "gem";
     };
-    version = "1.3.6";
+    version = "1.3.8";
   };
   connection_pool = {
     groups = [
       "default"
       "development"
+      "postgres"
       "production"
+      "sqlite3"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b8nlxr5z843ii7hfk6igpr5acw3k2ih9yjrgkyz2gbmallgjkz5";
+      sha256 = "02ifws3c4x7b54fv17sm4cca18d2pfw1saxpdji2lbd1f6xgbzrk";
       type = "gem";
     };
-    version = "2.5.5";
+    version = "3.0.2";
   };
   content_disposition = {
     groups = [ "default" ];
@@ -869,10 +853,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pfl5c0pyqaparxaqxi6s4gfl21bdldwiawrc0aknyvflli60lfw";
+      sha256 = "15djj19ynz3sbw54fsf8n7y3sha8a333f2mgvjfwhr46jhcqg1ll";
       type = "gem";
     };
-    version = "1.0.6";
+    version = "1.0.7";
   };
   cronex = {
     dependencies = [
@@ -888,26 +872,15 @@
     };
     version = "0.15.0";
   };
-  cssbundling-rails = {
-    dependencies = [ "railties" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0hbfji8lddlvsk9x70s5xvafl3w31v6mm5wjrn7rrb14gmdcvbjk";
-      type = "gem";
-    };
-    version = "1.4.3";
-  };
   csv = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gz7r2kazwwwyrwi95hbnhy54kwkfac5swh2gy5p5vw36fn38lbf";
+      sha256 = "0mj4kq4wwpc7c8ll52q30hsir1jrcd5kq7yb8lyz0rksa1z1x9mb";
       type = "gem";
     };
-    version = "3.3.5";
+    version = "3.3.6";
   };
   data_migrate = {
     dependencies = [
@@ -955,12 +928,7 @@
     version = "2.0.1";
   };
   date = {
-    groups = [
-      "default"
-      "development"
-      "production"
-      "test"
-    ];
+    groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
@@ -981,10 +949,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dmh9d26a2a8himr7bwiqddvj7x2db4ii2hyd3cjlq8f574k0hr5";
+      sha256 = "1hacqyck22k7g9qr9n5wwq32vg02hwwjv7kqxrb4xrslb2wg41fn";
       type = "gem";
     };
-    version = "5.0.2";
+    version = "5.0.4";
   };
   devise_invitable = {
     dependencies = [
@@ -995,10 +963,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gvakadv96krsvrsr5j3k111f3qjj02k15x2jf6j2j489gvi803q";
+      sha256 = "0id7ybs14qgxj4wgrnkw65rlgkpbaqwkh2c8y4pp0cdac4vq94n0";
       type = "gem";
     };
-    version = "2.0.11";
+    version = "2.0.14";
   };
   devise_zxcvbn = {
     dependencies = [
@@ -1028,20 +996,6 @@
     };
     version = "1.6.2";
   };
-  docile = {
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "07pj4z3h8wk4fgdn6s62vw1lwvhj0ac0x10vfbdkr9xzk7krn5cn";
-      type = "gem";
-    };
-    version = "1.4.1";
-  };
   domain_name = {
     groups = [ "default" ];
     platforms = [ ];
@@ -1058,10 +1012,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dk37d3fcg34g4ii5cmycf4a5yz76crl5z4164ggasyb7lxhbbgd";
+      sha256 = "11pchqkzd0jp5alh0554yqybnhr3bj2jdghqal3prsn22mwch7v9";
       type = "gem";
     };
-    version = "5.9.0";
+    version = "5.9.9";
   };
   doorkeeper-i18n = {
     dependencies = [ "doorkeeper" ];
@@ -1069,10 +1023,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0lpmvaglypxlmaiqv4sjrf1b1sc8f589cv7xq3rr4j26vw0lf1g4";
+      sha256 = "195l8nfay1yb4igg348mjffikvh1m16b4899gyzz7ysgwkx3m9yy";
       type = "gem";
     };
-    version = "5.2.8";
+    version = "5.2.9";
   };
   dotenv = {
     groups = [
@@ -1102,21 +1056,26 @@
     version = "3.2.0";
   };
   down = {
-    dependencies = [ "addressable" ];
+    dependencies = [
+      "addressable"
+      "base64"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1kwaqnqi6m50yk05gj76i81r61bhdyn5l5fdwaki8qm9ww0mwvji";
+      sha256 = "14xm29krs5mklya6wg0lfvwiccrhi2rnnn82bm13pgwc0zdnvv28";
       type = "gem";
     };
-    version = "5.4.2";
+    version = "5.6.0";
   };
   drb = {
     groups = [
       "default"
       "development"
+      "postgres"
       "production"
+      "sqlite3"
       "test"
     ];
     platforms = [ ];
@@ -1127,6 +1086,16 @@
     };
     version = "2.2.3";
   };
+  dry-cli = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0x6qlxk6zp3jw748k6x3zkpywx9yjyagdyinb9qai2khdjvmn0dq";
+      type = "gem";
+    };
+    version = "1.4.1";
+  };
   ed25519 = {
     groups = [ "default" ];
     platforms = [ ];
@@ -1158,10 +1127,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ar4nmvk1sk7drjigqyh9nnps3mxg625b8chfk42557p8i6jdrlz";
+      sha256 = "14pfj6zn0p1hxj6s6s0r7d424wap8zl9zxf89nj79y8fbg16vjn5";
       type = "gem";
     };
-    version = "6.0.2";
+    version = "6.0.7";
   };
   erb_lint = {
     dependencies = [
@@ -1216,10 +1185,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0xz02xlnfhj418g51w06asfpcjccf7b66dx6ly3c1k2d45rv7ghj";
+      sha256 = "12abilw8sgpr8250x5rfjs1cll62r1p1pv3slak81j8fcasv7h8z";
       type = "gem";
     };
-    version = "6.5.6";
+    version = "6.6.0";
   };
   faker = {
     dependencies = [ "i18n" ];
@@ -1230,10 +1199,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1pncl49j3sn6ka53dbf1sw8n0mqlnzh2afwi7ql2dd163lyd44y5";
+      sha256 = "1z1yfmqwml3gr1hjnjx6qbchmvr29j6z317wlhkhzabkvw4b6iy1";
       type = "gem";
     };
-    version = "3.6.1";
+    version = "3.8.0";
   };
   faraday = {
     dependencies = [
@@ -1245,10 +1214,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "077n5ss3z3ds4vj54w201kd12smai853dp9c9n7ii7g3q7nwwg54";
+      sha256 = "0vmb5wpiz7mf2r6vjvhvfp38rrfvqjzmv7m3max0s6v28j641d4v";
       type = "gem";
     };
-    version = "2.14.1";
+    version = "2.14.4";
   };
   faraday-follow_redirects = {
     dependencies = [ "faraday" ];
@@ -1256,10 +1225,21 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nfmmnmqgbxci7dlca0qnwxn8j29yv7v8wm26m0f4l0kmcc13ynk";
+      sha256 = "1b8hgpci3wjm3rm41bzpasvsc5j253ljyg5rsajl62dkjk497pjw";
       type = "gem";
     };
-    version = "0.4.0";
+    version = "0.5.0";
+  };
+  faraday-multipart = {
+    dependencies = [ "multipart-post" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0mzp9rlqiryyi99bm9ii80hfsbbafh9wl8r3c5pif51pd54sk2bx";
+      type = "gem";
+    };
+    version = "1.2.0";
   };
   faraday-net_http = {
     dependencies = [ "net-http" ];
@@ -1267,10 +1247,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0v4hfmc7d4lrqqj2wl366rm9551gd08zkv2ppwwnjlnkc217aizi";
+      sha256 = "125m3qri52vwh5v9dhq0dkqxf8629cxrf99yyc01pva72wasyy0f";
       type = "gem";
     };
-    version = "3.4.2";
+    version = "3.4.4";
   };
   fasp_client = {
     dependencies = [
@@ -1287,7 +1267,7 @@
     };
     version = "0.6.0";
   };
-  federails = {
+  fedipub = {
     dependencies = [
       "faraday"
       "faraday-follow_redirects"
@@ -1295,23 +1275,23 @@
       "json-ld"
       "json-ld-preloaded"
       "kaminari"
+      "linzer"
+      "ostruct"
       "pundit"
       "rails"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
-      fetchSubmodules = false;
-      rev = "43d68af7e3c3577d705a87ec586dde7913fa57c7";
-      sha256 = "0ky80x5q5k2k63ryqyfpbpsdqq7v41l1f5nrq8nfvf0ihmmgql76";
-      type = "git";
-      url = "https://gitlab.com/experimentslabs/federails.git";
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "144wm3adi96xjjcsn9fs7rnfxjrykw4rhfgh3l88ljbjirj8rz02";
+      type = "gem";
     };
-    version = "0.7.0";
+    version = "0.10.0";
   };
-  federails-moderation = {
+  fedipub-moderation = {
     dependencies = [
-      "federails"
+      "fedipub"
       "public_suffix"
       "rails"
     ];
@@ -1319,10 +1299,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jj7q8rxgclv74f1pvsvxsyihzy72izav3wf9f9kr2knplbrx95r";
+      sha256 = "1zalg2q8h077vgmwvs55kll7pfcbisry5vqp14p4xbc1mxl58css";
       type = "gem";
     };
-    version = "0.3.0";
+    version = "0.5.0";
   };
   ffi = {
     groups = [
@@ -1334,24 +1314,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0k1xaqw2jk13q3ss7cnyvkp8fzp75dk4kazysrxgfd1rpgvkk7qf";
-      type = "gem";
-    };
-    version = "1.17.3";
-  };
-  ffi-compiler = {
-    dependencies = [
-      "ffi"
-      "rake"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1844j58cdg2q6g0rqfwg4rrambnhf059h4yg9rfmrbrcs60kskx9";
+      sha256 = "1kqasqvy8d7r09ri4n6bkdwbk63j7afd9ilsw34nzlgh0qp69ldw";
       type = "gem";
     };
-    version = "1.3.2";
+    version = "1.17.4";
   };
   ffi-libarchive = {
     dependencies = [ "ffi" ];
@@ -1397,10 +1363,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b5g1i3xdvmxxpq4qp0z4v78ivqnazz26w110fh4cvzsdayz8zgi";
+      sha256 = "0f78rjpnhm4lgp1qzadnr6kr02b6afh1lvy7w607k4qjk3641kgi";
       type = "gem";
     };
-    version = "1.3.3";
+    version = "1.4.0";
   };
   fugit = {
     dependencies = [
@@ -1453,6 +1419,22 @@
     };
     version = "3.4.9";
   };
+  gitlab-sidekiq-fetcher = {
+    dependencies = [
+      "json"
+      "sidekiq"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      fetchSubmodules = false;
+      rev = "c83c089b3e18ff14322b92b7c0fba0cf3bc8e538";
+      sha256 = "1lj6nwg60inlqs7k89wimbzhag46jwnjn2qpmqrwmkgqh3si7crn";
+      type = "git";
+      url = "https://github.com/DocSpring/sidekiq-reliable-fetch.git";
+    };
+    version = "0.9.0";
+  };
   glob = {
     groups = [ "default" ];
     platforms = [ ];
@@ -1469,24 +1451,27 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "04gzhqvsm4z4l12r9dkac9a75ah45w186ydhl0i4andldsnkkih5";
+      sha256 = "09zl0rkskfq0cwfrk9ypjvflvzanfg3xbhh1slaa1myry7xi4zq3";
       type = "gem";
     };
-    version = "1.3.0";
+    version = "1.4.0";
   };
   google-protobuf = {
     dependencies = [
       "bigdecimal"
       "rake"
     ];
-    groups = [ "default" ];
+    groups = [
+      "default"
+      "postgres"
+    ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "05iwy5w6fhkl9ihhslp0kdl92v01g4p3i13f5n3hvv93n0sik4l6";
+      sha256 = "1514wvzq5nz62khyyi644vbp3yk580lczk8cmcvasjp11bssz39g";
       type = "gem";
     };
-    version = "4.33.4";
+    version = "4.36.2";
   };
   graphlient = {
     dependencies = [
@@ -1497,10 +1482,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cbwirpx8hclxyrxfbjz5c62l7i6nsqg6x72yplm8d083pd0ii4q";
+      sha256 = "15g5kys3m832nakrvswbc4vbrkhfg6lg9dkncbfqybqwa62la1gf";
       type = "gem";
     };
-    version = "0.8.0";
+    version = "0.9.0";
   };
   graphql = {
     dependencies = [
@@ -1512,10 +1497,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15q74b32h7zbw59mgv1cv8gqcjkb9qppxl28kjlsd5k7rw26458w";
+      sha256 = "0pdicqvbdd16xjrgkd58kkyaydg957qjplpqzl44qp401s8xx74s";
       type = "gem";
     };
-    version = "2.5.16";
+    version = "2.6.11";
   };
   graphql-client = {
     dependencies = [
@@ -1550,10 +1535,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0nh1fzwm9pq4b0b21nmx87j91qzk3xw9yn60h1hbgrjl723xg75b";
+      sha256 = "0kcdb77gq5g8jxfky9mjcv7vj408549h76kkf4pryrhrav9p819d";
       type = "gem";
     };
-    version = "2.20.1";
+    version = "2.20.2";
   };
   guard-compat = {
     groups = [
@@ -1637,19 +1622,17 @@
   };
   http = {
     dependencies = [
-      "addressable"
       "http-cookie"
-      "http-form_data"
-      "llhttp-ffi"
+      "llhttp"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0z8x4c2bcg05x7ffrjy47cwarfqzlg8kcfxchk5jcfdyx7c04265";
+      sha256 = "09idshq01jz2vxasfj2ncxrwmlzqi9k1r27i4ja31a4y901gjs1p";
       type = "gem";
     };
-    version = "5.3.1";
+    version = "6.0.4";
   };
   http-cookie = {
     dependencies = [ "domain_name" ];
@@ -1657,36 +1640,28 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "06dvmngd4hwrr6k774i1h6c50h2l8nww9f1id0wvrvi72l6yd99q";
-      type = "gem";
-    };
-    version = "1.1.0";
-  };
-  http-form_data = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1wx591jdhy84901pklh1n9sgh74gnvq1qyqxwchni1yrc49ynknc";
+      sha256 = "1aga7z4p0dka4zcqw9i05wa4ab1q7h7cgnj328ldqqfycjz84jxs";
       type = "gem";
     };
-    version = "2.3.0";
+    version = "1.1.6";
   };
   i18n = {
     dependencies = [ "concurrent-ruby" ];
     groups = [
       "default"
       "development"
+      "postgres"
       "production"
+      "sqlite3"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1994i044vdmzzkyr76g8rpl1fq1532wf0sb21xg5r1ilj5iphmr8";
+      sha256 = "1dfikmmd9dllirsfq0kjiyxpmlq0afkxm5sslsr97r9g85ifpy80";
       type = "gem";
     };
-    version = "1.14.8";
+    version = "1.15.2";
   };
   i18n-js = {
     dependencies = [
@@ -1740,18 +1715,14 @@
     version = "1.1.0";
   };
   image_processing = {
-    dependencies = [
-      "mini_magick"
-      "ruby-vips"
-    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ys28w0ayq3vl2sl4lpq6jnsy7gd4p9vzimyi449hqn2r5lw2k3m";
+      sha256 = "0x393h8mpkhzw9rqgl4fy7r62cy6bdpmrb1gpfvw4nirlj99ijz0";
       type = "gem";
     };
-    version = "1.14.0";
+    version = "2.2.0";
   };
   io-console = {
     groups = [
@@ -1764,22 +1735,16 @@
       {
         engine = "maglev";
       }
-      {
-        engine = "mingw";
-      }
-      {
-        engine = "mingw";
-      }
       {
         engine = "ruby";
       }
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1k0lk3pwadm2myvpg893n8jshmrf2sigrd4ki15lymy7gixaxqyn";
+      sha256 = "1cgvhm0d4awr8j42b8v1nl1jfgx45ihv8mylargfi3lj697k00x4";
       type = "gem";
     };
-    version = "0.8.2";
+    version = "0.9.4";
   };
   irb = {
     dependencies = [
@@ -1797,10 +1762,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bishrxfn2anwlagw8rzly7i2yicjnr947f48nh638yqjgdlv30n";
+      sha256 = "1qs8a9vprg7s8krgq4s0pygr91hclqqyz98ik15p0m1sf2h5956y";
       type = "gem";
     };
-    version = "1.17.0";
+    version = "1.18.0";
   };
   jbuilder = {
     dependencies = [
@@ -1811,10 +1776,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hmvz9lhx37x43gnms17hfczjwfj7i9xfvzxnh611vv0zxv67cjf";
+      sha256 = "0dvn8m8lnah6id60r0fb7hq3rg6qz6f01cbmb35vmkmhiz1bwc14";
       type = "gem";
     };
-    version = "2.14.1";
+    version = "2.15.1";
   };
   jmespath = {
     groups = [ "default" ];
@@ -1832,35 +1797,27 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1h66sqjsa14kn0wa8pwpagmihsqky4lz0j6m7sf6w3vm2xs0ar01";
-      type = "gem";
-    };
-    version = "1.12.0";
-  };
-  jsbundling-rails = {
-    dependencies = [ "railties" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1jn2n5i9qdw6iybb4f6gqkr7k61rafzdh8m0anzlqs8w0mnkz80g";
+      sha256 = "19dij1590janzgj2lhyyn5nlznn5vlsiw32b12maf8bm9yjyjcj2";
       type = "gem";
     };
-    version = "1.3.1";
+    version = "1.15.1";
   };
   json = {
     groups = [
       "default"
       "development"
+      "postgres"
+      "production"
+      "sqlite3"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "11prr7nrxh1y4rfsqa51gy4ixx63r18cz9mdnmk0938va1ajf4gy";
+      sha256 = "1n1v9rhb19cnf1a89s6yvvhw394jy8qnqx9sg8bn12g5zpwcrrrw";
       type = "gem";
     };
-    version = "2.18.1";
+    version = "3.1.0";
   };
   json-canonicalization = {
     groups = [ "default" ];
@@ -2022,10 +1979,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1k0311vah76kg5m6zr7wmkwyk5p2f9d9hyckjpn3xgr83ajkj7px";
+      sha256 = "1w5p8c2145lmqzr25bxh4ikzjm6k8y1k5lriqqdpw9pq730w1wjy";
       type = "gem";
     };
-    version = "3.17.0.5";
+    version = "3.17.0.6";
   };
   launchy = {
     dependencies = [
@@ -2085,22 +2042,18 @@
     dependencies = [
       "cgi"
       "forwardable"
-      "logger"
       "net-http"
-      "openssl"
-      "rack"
       "starry"
-      "stringio"
       "uri"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "09rjxsmmnahxsaw0hc4f0ffw4rcncjxa01xd9v5z4q9radfidr5j";
+      sha256 = "16zgw608sqmv5aijj6xmm4kf1wzbh3564xx006wcj9zcgl200qg4";
       type = "gem";
     };
-    version = "0.7.7";
+    version = "0.8.1";
   };
   listen = {
     dependencies = [
@@ -2115,24 +2068,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ln9c0vx165hkfbn2817qw4m6i77xcxh6q0r5v6fqfhlcbdq5qf6";
+      sha256 = "0g3q0hnxnskhlchlyghxdc5dk41pzxr27pd4gms4iwspas2k4gsc";
       type = "gem";
     };
-    version = "3.10.0";
+    version = "3.10.1";
   };
-  llhttp-ffi = {
-    dependencies = [
-      "ffi-compiler"
-      "rake"
-    ];
+  llhttp = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1g57iw0l3y7x50132x6a1jyssxa6pw7srh69g0d6j7ri37yaf9cs";
+      sha256 = "10j909ja0qbznas0s3zbj5d8yicpyrw38aa55ymr858yzfm5jg1w";
       type = "gem";
     };
-    version = "0.5.1";
+    version = "0.6.2";
   };
   locale = {
     groups = [
@@ -2151,7 +2100,9 @@
     groups = [
       "default"
       "development"
+      "postgres"
       "production"
+      "sqlite3"
       "test"
     ];
     platforms = [ ];
@@ -2166,6 +2117,7 @@
     dependencies = [
       "actionpack"
       "activesupport"
+      "logger"
       "railties"
       "request_store"
     ];
@@ -2173,10 +2125,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qcsvh9k4c0cp6agqm9a8m4x2gg7vifryqr7yxkg2x9ph9silds2";
+      sha256 = "0qf7qlw18xcch4hfnx7pvnlkyy3y64ci1q4c0cxmz18mbzab79mq";
       type = "gem";
     };
-    version = "0.14.0";
+    version = "0.15.1";
   };
   logstash-event = {
     groups = [ "default" ];
@@ -2202,10 +2154,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rk0n13c9nmk8di2x5gqk5r04vf8bkp7ff6z0b44wsmc7fndfpnz";
+      sha256 = "062r891hxis58j5q735kk9sj5srxx0rv813f8m95bilsjm3gf1r0";
       type = "gem";
     };
-    version = "2.25.0";
+    version = "2.25.2";
   };
   lumberjack = {
     groups = [
@@ -2233,20 +2185,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ha9sgkfqna62c1basc17dkx91yk7ppgjq32k4nhrikirlz6g9kg";
+      sha256 = "1s30l5z7jkazgi4m6l6mh80rgsyhh2pp1pa5h70xclsj8z54wmq6";
       type = "gem";
     };
-    version = "2.9.0";
+    version = "2.9.1";
   };
   marcel = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1vhb1sbzlq42k2pzd9v0w5ws4kjx184y8h4d63296bn57jiwzkzx";
+      sha256 = "17w53z6vka8ddmxvi936biqv443d5yg0503wj7xfmy9j1qvfjy0n";
       type = "gem";
     };
-    version = "1.1.0";
+    version = "1.2.1";
   };
   matrix = {
     groups = [
@@ -2262,15 +2214,15 @@
     };
     version = "0.4.3";
   };
-  memoist = {
+  memo_wise = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0i9wpzix3sjhf6d9zw60dm4371iq8kyz7ckh2qapan2vyaim6b55";
+      sha256 = "0sviicsh5siay8flm7ipqs8jrp34hv2m6df7kf211x6fqhw0q8ih";
       type = "gem";
     };
-    version = "0.16.2";
+    version = "1.13.0";
   };
   method_source = {
     groups = [
@@ -2287,18 +2239,15 @@
     version = "1.1.0";
   };
   mini_magick = {
-    dependencies = [
-      "benchmark"
-      "logger"
-    ];
+    dependencies = [ "logger" ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0jiz4jqsrmgnkyvpmsq2vicmvdqa6q2ibzx93lnj8f0xvfzzymr7";
+      sha256 = "0y0xs51dlzqlbd0x30pmv2qjn4axc1xacdbzqm9frm4y3mcay87i";
       type = "gem";
     };
-    version = "5.2.0";
+    version = "5.4.0";
   };
   mini_mime = {
     groups = [
@@ -2337,16 +2286,18 @@
     groups = [
       "default"
       "development"
+      "postgres"
       "production"
+      "sqlite3"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gdwmn2d4sznjdxyl3kz7hr95mvdgm38fk1vd0s63k3fdyamfvnv";
+      sha256 = "1wfnqyfayx9n9j7x871v2ars4hjhfisi1dl24fa64ylq3mns6ghm";
       type = "gem";
     };
-    version = "6.0.2";
+    version = "6.0.6";
   };
   mittsu = {
     dependencies = [ "chunky_png" ];
@@ -2390,23 +2341,43 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cnpnbn2yivj9gxkh8mjklbgnpx6nf7b8j2hky01dl0040hy0k76";
+      sha256 = "0yry1bcnbl0c5xwg173n5y647596r8ydmsppa01c5l8d6lnw44a4";
       type = "gem";
     };
-    version = "1.8.0";
+    version = "1.8.4";
   };
   multi_json = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vsrfm36zlg7jbrd1fjbr8kmdvr8bfayrw0hdlza75987vvhrxr3";
+      sha256 = "13pabgwf4qd5qn4sl7ci15g5ql038n5z0psip9xabnsbypm32m94";
       type = "gem";
     };
-    version = "1.18.0";
+    version = "1.21.2";
+  };
+  multipart-post = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1a5lrlvmg2kb2dhw3lxcsv6x276bwgsxpnka1752082miqxd0wlq";
+      type = "gem";
+    };
+    version = "2.4.1";
+  };
+  mutex_m = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0l875dw0lk7b2ywa54l0wjcggs94vb7gs8khfw9li75n2sn09jyg";
+      type = "gem";
+    };
+    version = "0.3.0";
   };
   mysql2 = {
-    groups = [ "production" ];
+    groups = [ "mysql" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
@@ -2425,6 +2396,16 @@
     };
     version = "2.0.0";
   };
+  naturally = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "00cy2wg40rsasnbl0cjcj3jcghq068v445rh90q63rn2fv7j76a5";
+      type = "gem";
+    };
+    version = "2.3.0";
+  };
   nenv = {
     groups = [
       "default"
@@ -2445,10 +2426,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ysrwaabhf0sn24jrp0nnp51cdv0jf688mh5i6fsz63q2c6b48cn";
+      sha256 = "15k96fj6qwbaiv6g52l538ass95ds1qwgynqdridz29yqrkhpfi5";
       type = "gem";
     };
-    version = "0.6.0";
+    version = "0.9.1";
   };
   net-imap = {
     dependencies = [
@@ -2459,10 +2440,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1imc50a9ic3ynsl3k0japhmb0ggrgp2c186cfqbcclv892nsrjh8";
+      sha256 = "0q1nq8mx22v9sn1296s45nm6dni42y3m3s1f4pg5dn3mx4xmgjdm";
       type = "gem";
     };
-    version = "0.6.2";
+    version = "0.6.7";
   };
   net-pop = {
     dependencies = [ "net-protocol" ];
@@ -2481,10 +2462,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1a32l4x73hz200cm587bc29q8q9az278syw3x6fkc9d1lv5y0wxa";
+      sha256 = "0ly8x39gr23blbmfwfyy14lb2v9kg8bj5x0b2r2llyb4dy60rygr";
       type = "gem";
     };
-    version = "0.2.2";
+    version = "0.4.0";
   };
   net-smtp = {
     dependencies = [ "net-protocol" ];
@@ -2492,10 +2473,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dh7nzjp0fiaqq1jz90nv4nxhc2w359d7c199gmzq965cfps15pd";
+      sha256 = "0g4gcydr0hza3wiizny0p5q4phl3fkhfsa4r5xir8bbb9p03q41m";
       type = "gem";
     };
-    version = "0.5.1";
+    version = "0.5.2";
   };
   nio4r = {
     groups = [ "default" ];
@@ -2521,10 +2502,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lss1nh526n3h1qsig2kjchi8vlsjwc8pdjpplm1f2yz6rzk52sr";
+      sha256 = "1d9safb4dly6qmc2g06444l0zifby52yy6j1a5fa1g4j3ihm3jah";
       type = "gem";
     };
-    version = "1.19.1";
+    version = "1.19.4";
   };
   noticed = {
     dependencies = [ "rails" ];
@@ -2532,10 +2513,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "164gzwv66rrakqaal91ssnd4wqpymipx7qg7zcbl20xr4hb8zcnb";
+      sha256 = "0bizd74i3648vwfj3vcx5qvhbs92427vp0sm3pdag2dmqhnj5asr";
       type = "gem";
     };
-    version = "3.0.0";
+    version = "3.1.0";
   };
   notiffany = {
     dependencies = [
@@ -2609,35 +2590,40 @@
     };
     version = "2.3.0";
   };
-  openssl = {
+  orm_adapter = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0v0grpg9gi59zr3imxy1745k9rp3dd095mkir8gvxi69blhh2kkz";
+      sha256 = "1fg9jpjlzf5y49qs9mlpdrgs5rpcyihq1s4k79nv9js0spjhnpda";
       type = "gem";
     };
-    version = "3.3.2";
+    version = "0.5.0";
   };
-  orm_adapter = {
+  ostruct = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1fg9jpjlzf5y49qs9mlpdrgs5rpcyihq1s4k79nv9js0spjhnpda";
+      sha256 = "04nrir9wdpc4izqwqbysxyly8y7hsfr4fsv69rw91lfi9d5fv8lm";
       type = "gem";
     };
-    version = "0.5.0";
+    version = "0.6.3";
   };
-  ostruct = {
+  pagy = {
+    dependencies = [
+      "json"
+      "uri"
+      "yaml"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "04nrir9wdpc4izqwqbysxyly8y7hsfr4fsv69rw91lfi9d5fv8lm";
+      sha256 = "05n087zmjkw1vw04mg2gznzkkq66gnasar86zksfp6mpjks6hl59";
       type = "gem";
     };
-    version = "0.6.3";
+    version = "43.8.0";
   };
   parallel = {
     groups = [
@@ -2648,10 +2634,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0c719bfgcszqvk9z47w2p8j2wkz5y35k48ywwas5yxbbh3hm3haa";
+      sha256 = "0vvs2sar7wnw70j1jc1kv1k23m5grc0ci3bbrcf6mkh18683wnpp";
       type = "gem";
     };
-    version = "1.27.0";
+    version = "2.3.0";
   };
   parser = {
     dependencies = [
@@ -2666,42 +2652,42 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0mwk9syajzdradzqzp3agf03d0cazqwbfd1439nxpkmxli5chq3g";
+      sha256 = "0a4q5h2hcihk79dbr20scgkm56l79qp7fsvfvkxlv8nmapvxg9i1";
       type = "gem";
     };
-    version = "3.3.10.2";
+    version = "3.3.12.0";
   };
   pg = {
-    groups = [ "production" ];
+    groups = [ "postgres" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16caca7lcz5pwl82snarqrayjj9j7abmxqw92267blhk7rbd120k";
+      sha256 = "1yval9rdbc0p01dmf8zwm953w1hk0ggdp1pgr7a87s442983ddgp";
       type = "gem";
     };
-    version = "1.6.3";
+    version = "1.7.0";
   };
   pg_query = {
     dependencies = [ "google-protobuf" ];
-    groups = [ "default" ];
+    groups = [ "postgres" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0vwvfxz4gp5xqrv4jwyqigfkpldjqp6mbzvskapwiyncc10ijv1i";
+      sha256 = "0vb7rlmjkx9b5y719zqfbszmd32xrskdpzb2rapmj4rwihid85r1";
       type = "gem";
     };
-    version = "6.2.2";
+    version = "6.2.5";
   };
   pghero = {
     dependencies = [ "activerecord" ];
-    groups = [ "default" ];
+    groups = [ "postgres" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08pm154bx5zbpgcqhk7gq78qq1mb149s2l7y0fxniqfvjmq4kn58";
+      sha256 = "05zsnylz6z9b689d7r3pf36zk6gf6k730jy6xylk1w35c1hr99sz";
       type = "gem";
     };
-    version = "3.7.0";
+    version = "4.0.1";
   };
   phlex = {
     dependencies = [
@@ -2753,10 +2739,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xlxmg86k5kifci1xvlmgw56x88dmqf04zfzn7zcr4qb8ladal99";
+      sha256 = "0w5mha75hs8gdj75g8vl0sxpyp8rzvwq8a4jcmi4ah8cf370zjyz";
       type = "gem";
     };
-    version = "0.6.3";
+    version = "0.6.4";
   };
   prettyprint = {
     groups = [
@@ -2794,7 +2780,9 @@
     groups = [
       "default"
       "development"
+      "postgres"
       "production"
+      "sqlite3"
       "test"
     ];
     platforms = [ ];
@@ -2805,21 +2793,6 @@
     };
     version = "1.9.0";
   };
-  propshaft = {
-    dependencies = [
-      "actionpack"
-      "activesupport"
-      "rack"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "14n3fhz5hzpsczp4spqc26csfgk2qga7mgcm7px9z0byyr76dk4s";
-      type = "gem";
-    };
-    version = "1.3.1";
-  };
   pry = {
     dependencies = [
       "coderay"
@@ -2839,25 +2812,6 @@
     };
     version = "0.16.0";
   };
-  psych = {
-    dependencies = [
-      "date"
-      "stringio"
-    ];
-    groups = [
-      "default"
-      "development"
-      "production"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0x0r3gc66abv8i4dw0x0370b5hrshjfp6kpp7wbp178cy775fypb";
-      type = "gem";
-    };
-    version = "5.3.1";
-  };
   public_suffix = {
     groups = [
       "default"
@@ -2867,10 +2821,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1543ap9w3ydhx39ljcd675cdz9cr948x9mp00ab8qvq6118wv9xz";
+      sha256 = "08znfv30pxmdkjyihvbjqbvv874dj3nybmmyscl958dy3f7v12qs";
       type = "gem";
     };
-    version = "6.0.2";
+    version = "7.0.5";
   };
   puma = {
     dependencies = [ "nio4r" ];
@@ -2878,10 +2832,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1a3jd9qakasizrf7dkq5mqv51fjf02r2chybai2nskjaa6mz93mz";
+      sha256 = "1yw6nvkvddriacmva8hm0za0961d6j96dm7zm6748rmyzcfqgvf8";
       type = "gem";
     };
-    version = "7.2.0";
+    version = "8.0.2";
   };
   pundit = {
     dependencies = [ "activesupport" ];
@@ -2929,10 +2883,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1lyn3rh71rlf50p44xmsbha0pip4c95004j8kc9pm7xpq1s0kgac";
+      sha256 = "1dwgab330lsv4qppw3f52mc4ihr8lagxgll53mkmcdgr4hf3xqck";
       type = "gem";
     };
-    version = "3.2.5";
+    version = "3.2.7";
   };
   rack-contrib = {
     dependencies = [ "rack" ];
@@ -2992,6 +2946,17 @@
     };
     version = "4.2.1";
   };
+  rack-proxy = {
+    dependencies = [ "rack" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "02zz3ym580wa317snbcq3d70nfrysbvjs3bigrj5k73dpqvnli0y";
+      type = "gem";
+    };
+    version = "0.8.3";
+  };
   rack-session = {
     dependencies = [
       "base64"
@@ -3006,10 +2971,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1sg4laz2qmllxh1c5sqlj9n1r7scdn08p3m4b0zmhjvyx9yw0v8b";
+      sha256 = "1s7zcxlmg88a6dam4aqbgk9xkpy6dkdfqmmcszkkliy3q3w38m2r";
       type = "gem";
     };
-    version = "2.1.1";
+    version = "2.1.2";
   };
   rack-test = {
     dependencies = [ "rack" ];
@@ -3062,10 +3027,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nv2g40b3hks0gqp7pbapj26cxz78z73dl1mq7azkhrd5nir8i1n";
+      sha256 = "0fx325cnd3p5s23iyqz5fr6jixq09avf7zmq64p9pdx3lbwwsgjz";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.4";
   };
   rails-controller-testing = {
     dependencies = [
@@ -3116,10 +3081,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "128y5g3fyi8fds41jasrr4va1jrs7hcamzklk1523k7rxb64bc98";
+      sha256 = "1hi25xz5ijz3kjx4vsiywqbq05mlkas7di8pwc3p6mhyn34sg5z7";
       type = "gem";
     };
-    version = "1.7.0";
+    version = "1.7.1";
   };
   rails-i18n = {
     dependencies = [
@@ -3148,10 +3113,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1f59b260w1pd208l52zxxk34jfiz4cg93cxqa0lic6hz48l627bn";
+      sha256 = "14qp6003fvsnjblivxf8q0404dr1wq879c2zylwh3wj5ssqg1z12";
       type = "gem";
     };
-    version = "2.9.6";
+    version = "2.10.0";
   };
   rails_performance = {
     dependencies = [
@@ -3191,10 +3156,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0iybsmr8yv8gg6a4cikmh0394sk707qr7h85vny4mazzvi9xh0w2";
+      sha256 = "0g2qzxzxkykghafprg82dhgaw2lnf5wj4qmgd16i2csfk3lairxm";
       type = "gem";
     };
-    version = "8.0.4";
+    version = "8.1.4";
   };
   rainbow = {
     groups = [
@@ -3214,16 +3179,17 @@
     groups = [
       "default"
       "development"
+      "postgres"
       "production"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "175iisqb211n0qbfyqd8jz2g01q6xj038zjf4q0nm8k6kz88k7lc";
+      sha256 = "009p524zl0p0kfa65nii8wdmaigkmawv9pbvlcffky7islmmp0nb";
       type = "gem";
     };
-    version = "13.3.1";
+    version = "13.4.2";
   };
   rb-fsevent = {
     groups = [
@@ -3254,6 +3220,26 @@
     };
     version = "0.11.1";
   };
+  rbs = {
+    dependencies = [
+      "logger"
+      "prism"
+      "tsort"
+    ];
+    groups = [
+      "default"
+      "development"
+      "production"
+      "test"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0x067q8cdam4kv5dc09iq2nzca8qm2kdl0dr22gc0ny0vj3bixsi";
+      type = "gem";
+    };
+    version = "4.2.0";
+  };
   rdf = {
     dependencies = [
       "bcp47_spec"
@@ -3275,7 +3261,8 @@
   rdoc = {
     dependencies = [
       "erb"
-      "psych"
+      "prism"
+      "rbs"
       "tsort"
     ];
     groups = [
@@ -3287,10 +3274,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14iiyb4yi1chdzrynrk74xbhmikml3ixgdayjma3p700singfl46";
+      sha256 = "02pn63i2r5z44hcfhxbaag9rvqsyznsliivnn7f3dzaw1a43gz5y";
       type = "gem";
     };
-    version = "7.2.0";
+    version = "8.1.0";
   };
   readline = {
     dependencies = [ "reline" ];
@@ -3328,10 +3315,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16vplvxrsaq6as1hzw71mkfcpjdphk0m662k36vrilq2f9dgndhk";
+      sha256 = "0baj2r8wa6imzfndyz6cj732v8nq02wy7nicfciqdr5zgdfbqlai";
       type = "gem";
     };
-    version = "0.26.2";
+    version = "0.30.1";
   };
   redis-namespace = {
     dependencies = [ "redis" ];
@@ -3381,10 +3368,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "192mzi0wgwl024pwpbfa6c2a2xlvbh3mjd75a0sakdvkl60z64ya";
+      sha256 = "0jxl6c5cagjz5i5n9jplhdy2izad6wapmwgfhqggb22nqfvvdvas";
       type = "gem";
     };
-    version = "2.11.3";
+    version = "2.13.1";
   };
   reline = {
     dependencies = [ "io-console" ];
@@ -3398,22 +3385,16 @@
       {
         engine = "maglev";
       }
-      {
-        engine = "mingw";
-      }
-      {
-        engine = "mingw";
-      }
       {
         engine = "ruby";
       }
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0d8q5c4nh2g9pp758kizh8sfrvngynrjlm0i1zn3cnsnfd4v160i";
+      sha256 = "0gaq2lc463ap1srz7y5kh2p4dxazs7vjrpiby58d9yfvan72s0av";
       type = "gem";
     };
-    version = "0.6.3";
+    version = "0.7.0";
   };
   request_store = {
     dependencies = [ "rack" ];
@@ -3435,10 +3416,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0npm7nyld47f516idsmslfhypp7gm3jcl90ml5c68vz11anddhl9";
+      sha256 = "117sixdsf6w6a239bypmjs7cv0hyhmd2x19dfw74qrfsrdq2jxy2";
       type = "gem";
     };
-    version = "3.2.0";
+    version = "3.2.1";
   };
   reverse_markdown = {
     dependencies = [ "nokogiri" ];
@@ -3471,10 +3452,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0a146qc7ckj4rac9byvif7zb3x5dvjvi76hzz66ic1936917s561";
+      sha256 = "01kwqzqg0ypcjh0nf0z8xhdfsb65iz4iv6jq23n3gl7wy6hcfh5z";
       type = "gem";
     };
-    version = "3.98.0";
+    version = "3.107.0";
   };
   rolify = {
     groups = [ "default" ];
@@ -3486,6 +3467,17 @@
     };
     version = "6.0.1";
   };
+  rouge = {
+    dependencies = [ "strscan" ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0ljlr1da64kx3mimpzb4x2yczk08b0sg04h2ji3m2zxb88l66z5p";
+      type = "gem";
+    };
+    version = "5.1.0";
+  };
   rspec = {
     dependencies = [
       "rspec-core"
@@ -3551,10 +3543,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "071bqrk2rblk3zq3jk1xxx0dr92y0szi5pxdm8waimxici706y89";
+      sha256 = "0iqxmw0knjiz5nf6pgr8ihs6cjzh89f0ppj3fqiz8cvms79x6sh8";
       type = "gem";
     };
-    version = "3.13.7";
+    version = "3.13.8";
   };
   rspec-rails = {
     dependencies = [
@@ -3573,10 +3565,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1hcxnxlcg6da7fy6s1y4k1r8cq36w994h0cai5yk2007l7kl195h";
+      sha256 = "1pr29snnnlgkqv80vbi4795l6rxq3l47x5rl7lyni4h8zj95c8q6";
       type = "gem";
     };
-    version = "8.0.3";
+    version = "8.0.4";
   };
   rspec-support = {
     groups = [
@@ -3672,10 +3664,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0pxzipl8a1bv62jdfykh7j4ymdr4aiffjvwsny6drwv886jwx4jn";
+      sha256 = "1l4nh82hq54nxgyisdcf8vbkpzm149p9kff5k0vpwp8w76zvg0lw";
       type = "gem";
     };
-    version = "1.84.2";
+    version = "1.91.0";
   };
   rubocop-ast = {
     dependencies = [
@@ -3690,10 +3682,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zbikzd6237fvlzjfxdlhwi2vbmavg1cc81y6cyr581365nnghs9";
+      sha256 = "1nw84xk6vc2ls8sxqvyhxs2agh4l0jrws85d4bi3x0501lq8ijmr";
       type = "gem";
     };
-    version = "1.49.0";
+    version = "1.50.0";
   };
   rubocop-capybara = {
     dependencies = [
@@ -3707,10 +3699,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "030wymq0jrblrdswl1lncj60dhcg5wszz6708qzsbziyyap8rn6f";
+      sha256 = "15jhizhr01p1598av8439xy1a7bvbwwgmgzp8fv750hp0h5r04hp";
       type = "gem";
     };
-    version = "2.22.1";
+    version = "3.1.0";
   };
   rubocop-factory_bot = {
     dependencies = [
@@ -3741,10 +3733,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1nib58p2kf7lbxz5dvjb80rajr6rmry3v9x3q3kc14i86y7j484n";
+      sha256 = "0sx970650mnw2pivf8bx251lnni2w3c2n39cjqs9xsy9x9x9gmbc";
       type = "gem";
     };
-    version = "3.2.3";
+    version = "3.3.0";
   };
   rubocop-performance = {
     dependencies = [
@@ -3803,6 +3795,7 @@
   rubocop-rspec = {
     dependencies = [
       "lint_roller"
+      "regexp_parser"
       "rubocop"
     ];
     groups = [
@@ -3812,10 +3805,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qjmvcpk6qwxjdh3w5smr2n7c1glxsdzpv5fi7bkg0j034v0m9wg";
+      sha256 = "1qk5bx4vg7n17i9475h6dqkhay9m3s6vanq9y35hxl9cb762wghb";
       type = "gem";
     };
-    version = "3.9.0";
+    version = "3.10.2";
   };
   rubocop-rspec_rails = {
     dependencies = [
@@ -3830,38 +3823,42 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "004i5a4iww7l3vpaxl70ijypmi321afrslsgadbvksznf8f683aa";
+      sha256 = "12anaszqq9y5y8b4cq4za7izvgdqnmjsqlzqr9n6vjjzk9x0m7k6";
       type = "gem";
     };
-    version = "2.32.0";
+    version = "2.33.0";
   };
-  ruby-progressbar = {
+  rubocop-yard = {
+    dependencies = [
+      "lint_roller"
+      "rubocop"
+      "yard"
+    ];
     groups = [
-      "default"
       "development"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cwvyb7j47m7wihpfaq7rc47zwwx9k4v7iqd9s1xch5nm53rrz40";
+      sha256 = "0s82lr4pkik3x7w28v94vpmarh18jc488pk5c3dxf40b9qkl9g19";
       type = "gem";
     };
-    version = "1.13.0";
+    version = "1.3.0";
   };
-  ruby-vips = {
-    dependencies = [
-      "ffi"
-      "logger"
+  ruby-progressbar = {
+    groups = [
+      "default"
+      "development"
+      "test"
     ];
-    groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0x2k5x272m2zs0vmznl2jac14bj9a2g0365xxcnr2s9rq41fr1g6";
+      sha256 = "0cwvyb7j47m7wihpfaq7rc47zwwx9k4v7iqd9s1xch5nm53rrz40";
       type = "gem";
     };
-    version = "2.3.0";
+    version = "1.13.0";
   };
   rubyzip = {
     groups = [
@@ -3882,10 +3879,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0h29yvja7pq65xqchnn9ihcadgv03abwd9k57s0r6wvdazv3l08b";
+      sha256 = "1cmf2bf54wv966c9765jfy9frd2g4642npbb4pkd2lcypgvplygb";
       type = "gem";
     };
-    version = "4.3.1";
+    version = "5.0.0";
   };
   scout_apm = {
     dependencies = [ "parser" ];
@@ -3893,16 +3890,18 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17fsxd4qn6qzjfppnrds55hd14kpsmgrs1c0p94c47qfw0n7xqz7";
+      sha256 = "104aa1miqijgj7x5wddygr8qd4gcp49077nipzpygg3fmyjrpxv1";
       type = "gem";
     };
-    version = "6.1.1";
+    version = "6.3.1";
   };
   securerandom = {
     groups = [
       "default"
       "development"
+      "postgres"
       "production"
+      "sqlite3"
       "test"
     ];
     platforms = [ ];
@@ -3917,7 +3916,6 @@
     dependencies = [
       "base64"
       "logger"
-      "rexml"
       "rubyzip"
       "websocket"
     ];
@@ -3928,10 +3926,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "08nxpr0lxn95ml19n0vy6dnw1gnhq9n1b0za5h18dwawsly1ghfd";
+      sha256 = "01f11sdy4q9m4c1mwa1g1gz2gmafh1pnf2f6p9q0a3inzjvz3v89";
       type = "gem";
     };
-    version = "4.41.0";
+    version = "4.51.0";
   };
   shellany = {
     groups = [
@@ -3956,25 +3954,24 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "131mfc1mps2aq0ph2zp15hxhsg9lzscys9ik1y85vmjjlkjvfqfk";
+      sha256 = "1ap62zhjmycv1vcnqv6v55xs6jhldbdlyqyl1xg5f2anwlp3j7y4";
       type = "gem";
     };
-    version = "3.6.0";
+    version = "3.10.2";
   };
   shrine-tus = {
     dependencies = [
       "shrine"
       "shrine-url"
-      "tus-server"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "168zhipg9jdbi7cfxa2s0vc29bpvnldjfqcdpaq66sc0gwdy25pw";
+      sha256 = "0va8dx605nldl0g8dv6hamczvkbjpc6fpv9kjl6jdsv98p2l88wk";
       type = "gem";
     };
-    version = "2.1.1";
+    version = "3.0.0";
   };
   shrine-url = {
     dependencies = [
@@ -3986,10 +3983,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0aa4cc4cx2kcl9azyaxyrdnvrhygd6rid9dam21i923v071sk1p0";
+      sha256 = "1801dmblap1h2fndcq8n72hgsx8p6p5p7cfa43a6hay4845m003r";
       type = "gem";
     };
-    version = "2.4.1";
+    version = "2.4.2";
   };
   sidekiq = {
     dependencies = [
@@ -4003,10 +4000,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1mjcm3csall2idnza3w9gvayq3fbpz0k1jsmhsdpgxj6ipddik1p";
+      sha256 = "059lvv3qdmgq76shrv9zp54q0xa8g7178nqxpx31hbn3wv3libci";
       type = "gem";
     };
-    version = "8.0.10";
+    version = "8.1.7";
   };
   sidekiq-cron = {
     dependencies = [
@@ -4019,10 +4016,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1b2aqj17izziipb6wvsa8jr60ng8w8mal7acfkf316i8faikvawn";
+      sha256 = "1m3jjjihqq0sksrrk09qpz7s8zq4mw452vj6i4xd25hcxrd5qn95";
       type = "gem";
     };
-    version = "2.3.1";
+    version = "2.4.0";
   };
   simple_po_parser = {
     groups = [ "default" ];
@@ -4035,11 +4032,6 @@
     version = "1.1.6";
   };
   simplecov = {
-    dependencies = [
-      "docile"
-      "simplecov-html"
-      "simplecov_json_formatter"
-    ];
     groups = [
       "development"
       "test"
@@ -4047,10 +4039,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "198kcbrjxhhzca19yrdcd6jjj9sb51aaic3b0sc3pwjghg3j49py";
+      sha256 = "118fdpg7h1ny1fz6kmiyz6gccvwmb23h6bhsi1hdpf7ib4byq8ia";
       type = "gem";
     };
-    version = "0.22.0";
+    version = "1.3.2";
   };
   simplecov-cobertura = {
     dependencies = [
@@ -4064,38 +4056,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1iaxj8lfcl5cfr4qa64mcapqw4qprf4bvrdjfhhwlrf96am3hzvd";
+      sha256 = "1sh15q3lv4imxn5awgnjibkj6lrh2632ligm8idm9spcn5ck3yz4";
       type = "gem";
     };
-    version = "3.1.0";
-  };
-  simplecov-html = {
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0ikjfwydgs08nm3xzc4cn4b6z6rmcrj2imp84xcnimy2wxa8w2xx";
-      type = "gem";
-    };
-    version = "0.13.2";
-  };
-  simplecov_json_formatter = {
-    groups = [
-      "default"
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0a5l0733hj7sk51j81ykfmlk2vd5vaijlq9d5fn165yyx3xii52j";
-      type = "gem";
-    };
-    version = "0.1.4";
+    version = "4.0.0";
   };
   singleton = {
     groups = [
@@ -4139,28 +4103,27 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1rsw917r4k1lc1krhw57szj8phbzdpj8swywvk79b1fwv2n1pxi2";
+      sha256 = "0b5pl0f4di45iff14n7iadhrrpdnbz3yb30js3aqwl853zagc6zq";
       type = "gem";
     };
-    version = "4.4.2";
+    version = "4.7.0";
   };
   sqlite3 = {
-    dependencies = [ "mini_portile2" ];
-    groups = [ "default" ];
+    groups = [ "sqlite3" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "09np0n6zn63qinzbsf0yxfbn8jcdm9pzpgmmhhj2pnd429wsrl5c";
+      sha256 = "06k6bhcpbixlsf5dwm0ziij8wryxmxbhxf77k50cbca94anc9iiz";
       type = "gem";
     };
-    version = "2.8.1";
+    version = "2.10.0";
   };
   sqlite3_ar_regexp = {
     dependencies = [
       "activerecord"
       "sqlite3"
     ];
-    groups = [ "default" ];
+    groups = [ "sqlite3" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
@@ -4184,10 +4147,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0001x9klgvq3kj140fr3916sidpf1xplig03iwy0i4wq7pw0hjvs";
+      sha256 = "0n18b7419mrxm9dc6qlgbcrrpxrw14b1xaadnmzzgfhz8a9flraa";
       type = "gem";
     };
-    version = "1.54.0";
+    version = "1.57.0";
   };
   standard-custom = {
     dependencies = [
@@ -4267,20 +4230,15 @@
     };
     version = "2.1.0";
   };
-  stringio = {
-    groups = [
-      "default"
-      "development"
-      "production"
-      "test"
-    ];
+  strscan = {
+    groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1q92y9627yisykyscv0bdsrrgyaajc2qr56dwlzx7ysgigjv4z63";
+      sha256 = "17k75zrwf4ag9yl9wjjkcb90zrm4r5jigdzv3zr5jm9239hxpqma";
       type = "gem";
     };
-    version = "3.2.0";
+    version = "3.1.8";
   };
   swd = {
     dependencies = [
@@ -4307,10 +4265,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1m56q519p3n6wwhab6pr02r8wrrd2rrgb32lqwgsw2b5qw98f555";
+      sha256 = "1ah67ln0n4ld05aiqpj0k5fm77jl8cdbjxzng4vms3nsdqiw1bzy";
       type = "gem";
     };
-    version = "1.2.0";
+    version = "1.3.0";
   };
   sys-filesystem = {
     dependencies = [ "ffi" ];
@@ -4318,10 +4276,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cshw6aqq7ws4sbl0b4g50fgvffykbchjpnzanmg1f9lly85i6bg";
+      sha256 = "1xj5icwr3fxf6vn1ikaaalf8cydlwfrnaz91l6m9b6vy2hz1i9z2";
       type = "gem";
     };
-    version = "1.5.5";
+    version = "1.6.0";
   };
   terminal-table = {
     dependencies = [ "unicode-display_width" ];
@@ -4370,15 +4328,17 @@
     groups = [
       "default"
       "development"
+      "postgres"
+      "sqlite3"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bz11pq7n1g51f50jqmgyf5b1v64p1pfqmy5l21y6vpr37b2lwkd";
+      sha256 = "1jxcji88mh6xsqz0mfzwnxczpg7cyniph7wpavnavfz7lxl77xbq";
       type = "gem";
     };
-    version = "0.6.0";
+    version = "0.6.1";
   };
   to_regexp = {
     groups = [ "default" ];
@@ -4460,22 +4420,15 @@
     groups = [
       "default"
       "development"
+      "postgres"
       "production"
+      "sqlite3"
       "test"
     ];
     platforms = [
       {
         engine = "jruby";
       }
-      {
-        engine = "mingw";
-      }
-      {
-        engine = "mingw";
-      }
-      {
-        engine = "mswin";
-      }
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
@@ -4491,15 +4444,6 @@
       {
         engine = "jruby";
       }
-      {
-        engine = "mingw";
-      }
-      {
-        engine = "mingw";
-      }
-      {
-        engine = "mswin";
-      }
     ];
     source = {
       remotes = [ "https://rubygems.org" ];
@@ -4528,10 +4472,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hiwhnqpq271xqari6mg996fgjps42sffm9cpk6ljn8sd2srdp8c";
+      sha256 = "04xnl0zwpjjvxipd6rdnxkm11pfhbhhi3179yzv51nqi9dmacyjb";
       type = "gem";
     };
-    version = "3.2.0";
+    version = "3.3.0";
   };
   unicode-emoji = {
     groups = [
@@ -4542,10 +4486,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03zqn207zypycbz5m9mn7ym763wgpk7hcqbkpx02wrbm1wank7ji";
+      sha256 = "1kp89lja8ii7l6f0bq5vdxq1p3kxr3a2qmmhdc38qdwh6akjzh0i";
       type = "gem";
     };
-    version = "4.2.0";
+    version = "4.3.0";
   };
   uniform_notifier = {
     groups = [
@@ -4555,25 +4499,27 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "17ffzyq6482yn27r7rz2k3zslf9jigbz383d90c68vznarapi1s7";
+      sha256 = "016j3xj6w74za5k3840yq8wc9a46hxdjyrlcy1fam3fqdqxbhi9p";
       type = "gem";
     };
-    version = "1.18.0";
+    version = "1.18.1";
   };
   uri = {
     groups = [
       "default"
       "development"
+      "postgres"
       "production"
+      "sqlite3"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1ijpbj7mdrq7rhpq2kb51yykhrs2s54wfs6sm9z3icgz4y6sb7rp";
+      sha256 = "1yv9n69g99wldlx04q3my61jy5cf75z5xvd0n1465vxvxac2wac9";
       type = "gem";
     };
-    version = "1.1.1";
+    version = "1.1.2";
   };
   user_agent_parser = {
     groups = [ "default" ];
@@ -4627,6 +4573,37 @@
     };
     version = "6.4.0";
   };
+  vite_rails = {
+    dependencies = [
+      "railties"
+      "vite_ruby"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0f6k3p9ca5d8i3c23ivnnx2zcydz2047dq055br2iz28j9y4myk1";
+      type = "gem";
+    };
+    version = "3.11.1";
+  };
+  vite_ruby = {
+    dependencies = [
+      "dry-cli"
+      "logger"
+      "mutex_m"
+      "rack-proxy"
+      "zeitwerk"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "11lsr9c9v7xpyz0z6yxvw992aaqxcxivm5pmh7fbn2hqxd8m8inv";
+      type = "gem";
+    };
+    version = "3.10.2";
+  };
   warden = {
     dependencies = [ "rack" ];
     groups = [ "default" ];
@@ -4643,10 +4620,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0lwcf7fsz1sda1fdbqq1i4q9kzg4f5vwrzgfg1vpa1hcxagw84hg";
+      sha256 = "17kcvdmz9flxqzi4qkjvsaf9wxdbz12vxvzjzydd2xzv36pdz754";
       type = "gem";
     };
-    version = "1.5.0";
+    version = "1.6.0";
   };
   web-console = {
     dependencies = [
@@ -4688,10 +4665,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1mqw7ca931zmqgad0fq4gw7z3gwb0pwx9cmd1b12ga4hgjsnysag";
+      sha256 = "0cvbyhsahjmq0a3gqzg5glwjx7l6dfmdmbmcjbalh0f0r2fx5vkj";
       type = "gem";
     };
-    version = "3.26.1";
+    version = "3.34.0";
   };
   websocket = {
     groups = [
@@ -4716,10 +4693,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qj9dmkmgahmadgh88kydb7cv15w13l1fj3kk9zz28iwji5vl3gd";
+      sha256 = "0ij19k6034x0c4hw0ywa7wnk5s912r8aq0hhjss10d5z36q5dicp";
       type = "gem";
     };
-    version = "0.8.0";
+    version = "0.8.2";
   };
   websocket-extensions = {
     groups = [ "default" ];
@@ -4731,6 +4708,20 @@
     };
     version = "0.1.5";
   };
+  win32ole = {
+    groups = [
+      "default"
+      "development"
+      "production"
+    ];
+    platforms = [ { engine = "mswin"; } ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "15jdx4cd2g4spi50g2gad1cxiwr89a5m6kr0b1p6x00kvk2kvx01";
+      type = "gem";
+    };
+    version = "1.9.3";
+  };
   with_model = {
     dependencies = [ "activerecord" ];
     groups = [
@@ -4740,10 +4731,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0zi7k7ys65arm87ij4idvy4vnmip6hd9b459q3l1f69raa3lj3zb";
+      sha256 = "13zg3wy18rxnw25j9wbszc9j3ys85yvab1dgj6pwim2w6ba70n1f";
       type = "gem";
     };
-    version = "2.2.0";
+    version = "2.5.0";
   };
   xpath = {
     dependencies = [ "nokogiri" ];
@@ -4760,42 +4751,87 @@
     };
     version = "3.2.0";
   };
+  yaml = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0hhr8z9m9yq2kf7ls0vf8ap1hqma1yd72y2r13b88dffwv8nj3i4";
+      type = "gem";
+    };
+    version = "0.4.0";
+  };
   yard = {
     groups = [
       "default"
       "development"
+      "test"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0lfwngmsz3xq9k9la9890cqpm4vk3rda4171yzms7f3w7x4i3qjj";
+      type = "gem";
+    };
+    version = "0.9.45";
+  };
+  yard-activerecord = {
+    dependencies = [
+      "activesupport"
+      "yard"
+    ];
+    groups = [
+      "development"
+      "test"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0mg06j8ijih7jw7ggvm6a3xjinrdj3jydzwnqblw55cpg2zmsj5s";
+      type = "gem";
+    };
+    version = "0.0.17";
+  };
+  yard-activesupport-concern = {
+    dependencies = [ "yard" ];
+    groups = [
+      "development"
+      "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03q1hf12csqy5q2inafzi44179zaq9n5yrb0k2j2llqhzcmbh7vj";
+      sha256 = "1vwhhgkkrw57anbbsyv5aihmhhxpr255jqvhcy3jwgn2xyq0qydy";
       type = "gem";
     };
-    version = "0.9.38";
+    version = "0.0.1";
   };
   yard-lint = {
     dependencies = [
       "yard"
       "zeitwerk"
     ];
-    groups = [ "development" ];
+    groups = [
+      "development"
+      "test"
+    ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03qzz7wkmsqfvn9mc6r9j9nv65r8h5c9v2ga1f2cnxzx12xqzn3x";
+      sha256 = "0dx9n3ilqpcs41wxd0wspnzakgksz20kk4q0ycxw7kg917xrr2g9";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "1.12.0";
   };
   zaru = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0gqzr898al5153qwx8z34capkxady8kch01ah6pkw9fk4kmf7ilv";
+      sha256 = "0sj0lkqxdb5fqpwapm40pi9iypqds1jd8sqlxmia13arv61qnbsw";
       type = "gem";
     };
-    version = "1.0.1";
+    version = "1.1";
   };
   zeitwerk = {
     groups = [
@@ -4807,10 +4843,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1pbkiwwla5gldgb3saamn91058nl1sq1344l5k36xsh9ih995nnq";
+      sha256 = "1rcjpgyzmdxp8rdw466156fmr588k9q1wg8j42g0dkk7hid1519c";
       type = "gem";
     };
-    version = "2.7.5";
+    version = "2.8.3";
   };
   zxcvbn = {
     groups = [ "default" ];
diff --git a/pkgs/by-name/ma/manyfold/missing-hashes.json b/pkgs/by-name/ma/manyfold/missing-hashes.json
index da343c026dbb..fd6647240f1f 100644
--- a/pkgs/by-name/ma/manyfold/missing-hashes.json
+++ b/pkgs/by-name/ma/manyfold/missing-hashes.json
@@ -1,60 +1,84 @@
 {
-  "@esbuild/aix-ppc64@npm:0.27.3": "0cd4458a026424a45b7ab6c14b75986bd34da28c2fc728044f231f71f0476b895830daba73d8dbc5a91dc3ca477c25eb78055f57574b08955fe10e5a9baeb638",
-  "@esbuild/android-arm64@npm:0.27.3": "5332e2b8a6c27b92bd22e9a9c9b22b8fd696e01b974b2eb4b9a4b164c125a6f11f2284dabb8c5b87687e6c18b42331245c334f197dd08d9c8ac6b76a40a5e343",
-  "@esbuild/android-arm@npm:0.27.3": "42b829135455167929583c3d960e8fcb052b4848a86e27151a1018ba1817466b45bd05ca0c523a68f52dba8d8db0b1702c55e77245cc3c9cb37890d44378e855",
-  "@esbuild/android-x64@npm:0.27.3": "05d562f384308c3ba16907773ae8c699a188889ed14c34b2b3f9507c222b0c28d91308fdefe05115d0ce00d194c62615ea35742016352c4e3ba57d2d4d6718bf",
-  "@esbuild/darwin-arm64@npm:0.27.3": "6738d3ed0c24d5bca1be5eff0ddf97a606dba0a1e1475299803108bfe75aef84eaa9b4265485a31b1e7ebba529f502eec783770c5de14e5897b73e36119e0d9c",
-  "@esbuild/darwin-x64@npm:0.27.3": "7f22f2566c9af58c1d5853561d8e94df6995304151d860d76ed87df39956e435b959eeb0dce080f38aeb6ecc43e133c893e94cf22bb1d8dc17fdf17aff311f22",
-  "@esbuild/freebsd-arm64@npm:0.27.3": "68a381a9a43b63a40f4989e370bedac2fdd73a749e0c72cb4ec7cb4abcf9263d1bb9e22110d28c8894aea1158010dfb982a106cee85a41dfacadb8a3a0368b0c",
-  "@esbuild/freebsd-x64@npm:0.27.3": "da2a10c6b73425e9ac33454f27ae3e6099fa02b17d6de311b42dcb2cde3f4f5e996cfd31caf65531cba2a929bf1b86a8ace2ad4dad1f4e7832dbfa5fbaf87ae2",
-  "@esbuild/linux-arm64@npm:0.27.3": "d93fef9629c0dd685cee45f9212f57c8a9e588005d50e0ed8741298b0ff29e1be6cbeffd940b03863ac7a627068c14667b27bc49b66e94fc576317dcff25c01d",
-  "@esbuild/linux-arm@npm:0.27.3": "0d21968f3b905218449da16c4990b6290e4d6ad299909175e2b83b70da68fe52ddb03422073c8a8cea9b01f87f1e6c8e71275e752228b508d37f71e5461dac69",
-  "@esbuild/linux-ia32@npm:0.27.3": "f8c37c589088d30228b7aa23423a59bf83780ed487c5b2170cec2514e052f607950509db8c045ef1872c2b0f358f04ece38685cb2bfec2856309788f5c0b7d94",
-  "@esbuild/linux-loong64@npm:0.27.3": "e159d6f927e59269442023818615fd6b60ee8275f3bf96bdaff7e84d5f936112d258aa422a352ff78528faf181c6ba5a586c86d4d7e6dcd04ed20d85efff086a",
-  "@esbuild/linux-mips64el@npm:0.27.3": "6ab98ebda113cba36553d566e8c83d31de367f5bba12c518d9cfb663463d7bd7824ce4fadaf0441b632db73bea43372db86ddc825fae0b39d3fcccc990ef96dd",
-  "@esbuild/linux-ppc64@npm:0.27.3": "a4a5f2e5153a1adbaeaaffac767b9072e99cf2ce4099340191569802007f9b2577bcecfb18cb09ba68dc71064d8ab66cf7c488269d30c111d5a495f71bc32fa5",
-  "@esbuild/linux-riscv64@npm:0.27.3": "37bf416711a39e98bbf6180fcac95d5b0eef9a1aad61ab97bf81c107dfea9bb5e8c20d3087bb98ea358480c941fd229214071847cf8fbd6eb8ea3902636cbac7",
-  "@esbuild/linux-s390x@npm:0.27.3": "3dcac5f628bcd12a048eaeefcd80e0b256c2fe20c15f3bc3f9563d0df6e3e06b16f85800f626d6e5c13881d36e43e543d2330ce513f31e984d88d36cdc993aa1",
-  "@esbuild/linux-x64@npm:0.27.3": "67755c6b87b9f880fd9c569f11f5f4bab4fdfe15a2d7cae570fb2a847ea637b9f262a33e98e31971b2c2254f7c4d09cb828e0df30ad2bb4921aaa4f1bd314ae9",
-  "@esbuild/netbsd-arm64@npm:0.27.3": "5117ab88c3904e9bfd9d14344b139a248c0dad68bf997b255ea234861816535b1bdee611476b32320b0a1b0a6d7a6b40584f7140e232ace23e2ee4f167142725",
-  "@esbuild/netbsd-x64@npm:0.27.3": "18669f846eba82f5cabbb0634f1614810918db15454abe9ac91d97877865c4699b5eba0fbdc99eb497df2a3e16385f4d842eef9b40c1d6cb865ebe7a64696ab6",
-  "@esbuild/openbsd-arm64@npm:0.27.3": "83235cb57495ddc70b1e146f3a27bb2cab454dcee6fa47df5b5af18a364e5d4d5a61ab2d9ad8f45dfd355bfd777aac37417d2d5b4d26c424776421ebbbfbd666",
-  "@esbuild/openbsd-x64@npm:0.27.3": "614859f3894e627f4d3bb0c12da469e87d06021e7f588da3dcd8de6fb9da1b821dc6658fb1c9f29457b3ee2775905e2edbae191e8ea90d222253f095a9a2ec74",
-  "@esbuild/openharmony-arm64@npm:0.27.3": "ee2504cef96cf86031fa298c7270de32f2e2c6d2c0bb6326f947444c65c8f330206c7ee3da370b476df8e38d82f52a91f58c4f801ffeade69005691bc898290d",
-  "@esbuild/sunos-x64@npm:0.27.3": "0ed5e81d24a48b439560d3f26bae034beffc3bbd3b5e530924f83360532f8b676fc82231264c6a61fc98409ef69e5eed8809928366440d28c00b7b15a3ddfeee",
-  "@esbuild/win32-arm64@npm:0.27.3": "176791ee08471bbeae21f4703054610188f271d5b5f1b6d5f31e2ca2adcb469cc123ff422f6f9004879043e5c84026c583bef1e5ef41a1da1f93aeff1ab81c55",
-  "@esbuild/win32-ia32@npm:0.27.3": "50d5bb3dc2ee307a222ae7dc24817b8b58305ed5586d8b7eb74e1686972905c3092d10d5848cb863b1487bb845cc5af88784ae9990298fe63979045253582ada",
-  "@esbuild/win32-x64@npm:0.27.3": "2620e60f655299c23b4c30fe9ea38c0af5c992eec49d38f0f20c8c253a550ab6d06b46eb4590b5167962d1e9748a3e8bad2df953642ad79236e1a0020a28cf01",
-  "@parcel/watcher-android-arm64@npm:2.5.6": "6ccc7dd35d11775844d3ddfd329877d99476c9e28d853189887571cc660f8cfa36d1ec3aa28edf3358d4febe9310c9a98f0ca79e1f3a96f9086254df7eaadfe7",
-  "@parcel/watcher-darwin-arm64@npm:2.5.6": "6d95d910b903d9dab5913d1b2731621292acc56830467422fbe49569a681d7146a6b5a7546cd69d867024748c3dede4ab2e2c6a4eb9d071d31999d3be2d26799",
-  "@parcel/watcher-darwin-x64@npm:2.5.6": "bdb44d7938e7a38318aeddca0b60586fed1317617089fd309230bde43011bddd9973f6298efc2e3a32cc68f95bd34a680b5d185032ac2ae581bc2d16ad64a44b",
-  "@parcel/watcher-freebsd-x64@npm:2.5.6": "4b6e2dfc1d97d6b37b3a602a2623256053406194fdeb20454588a55d116dbcff923715f6ad4e6ed0b1c695ea381c64bda78211c2218f95a5e01b7fdaaea6e53a",
-  "@parcel/watcher-linux-arm-glibc@npm:2.5.6": "45b4a68254a485d52c0d9fd8312e3e6dbb15d1b2d66b8660eb357f59b94c2c01c09fe729a155952f090c9015263fc98f58045626d3b7497565425b9ce58ad586",
-  "@parcel/watcher-linux-arm-musl@npm:2.5.6": "913fadfe7de7619260ba081c98fc9f8bc483ef9ead4bda7a7462e6672652817b06d5488e52f58836ab17daeeeee8bd7dfbbd29977ad75cd0bc648502cefeb2d9",
-  "@parcel/watcher-linux-arm64-glibc@npm:2.5.6": "2148ad1483bf7431cea25dc7ec644528a850fee704852ff6b90deeb3c80398f8c78868283306bceff4985ac9a46d3bb16aff605aa3e5b5f4e9e49a43e4dc5985",
-  "@parcel/watcher-linux-arm64-musl@npm:2.5.6": "5caac9b69e22133d68d9574b9329cda7ab8f45365e5b3d005db02263f8498fd2cc2576b3995a761ce62b4049c883c50aa556790518a0e9e60a0f0a1e10868803",
-  "@parcel/watcher-linux-x64-glibc@npm:2.5.6": "ce200dd0f9d5dcb9ef33f538ee7d1212a7e3bfc4fe80725e3d8d9d2c4a8fd8c94fb4dde606ad42b29eb070024fb2eae74de76a9b17b5b046e07df94be3124e57",
-  "@parcel/watcher-linux-x64-musl@npm:2.5.6": "6e214d4e95972011f249d7be663332ef81a24297e0984e1bf14e033449ccc7d3a3cd2818693652d1c7004a57c6e0c174481ccfa05042920864f3efa3b1cdab01",
-  "@parcel/watcher-win32-arm64@npm:2.5.6": "5c2a5cba346c9a4040aaf8c6935939513a61be6815341fcce598860c56ef5eea9a9940904ef52b742e10ab09ad583430ea1ed78e3e72e9a88946d35ae96175f8",
-  "@parcel/watcher-win32-ia32@npm:2.5.6": "e87d2c5667152577731402fcc939049958384331ede0fdae90a342c310f9a3587879a3da9630580576eb8f2480faeb3fd1a2cb541e942ddca8bf96e25c6bcca4",
-  "@parcel/watcher-win32-x64@npm:2.5.6": "b31419b340848ae3dfe39a025604701143939c4f9990f47b9a4adb5ef8196f071719baf0daba8d64623d307bf5c661ea37a6a2a92b694843424facca2b42e67d",
-  "@rollup/rollup-linux-x64-gnu@npm:4.18.0": "ce228ed6da7790d2cb27b40aed4a2913e747d21c721f09c863cef8a59d331514246bfcb78804715109f8e50e5e0acb7cbc63b5709ce6ca631ca3f863f24cc832",
-  "sass-embedded-all-unknown@npm:1.97.3": "3eb380da9b38971c50df14fbd245e17a74003150ca79ebbd85b9e69a00274670db9a690b39131a91a025d1458511b0269058a919945999393d940151f4a9e11e",
-  "sass-embedded-android-arm64@npm:1.97.3": "98b72a6d9267e753df4c3948d4a6190b371599d5fcab52a52a9ebb06d3f35adf783933f5baa21458f38653e27ceeddbec55a594e20f66a50314fd7e51a433375",
-  "sass-embedded-android-arm@npm:1.97.3": "d9f1286ca18fc9b47007b84536637042d42abf3d37d228b355d913a371e4db8d372243a7dd23e6015a9d802d0e114144aa344605ad0170cdd2a5382ac7b915d1",
-  "sass-embedded-android-riscv64@npm:1.97.3": "c1589a15a6f3a476ced7b8c47796599e93483fa537f0d33f4b0bde56374114a86dfd9b889b2592919fe0ae3c974becaa4fa03f906e427844d340a78e0d0472b9",
-  "sass-embedded-android-x64@npm:1.97.3": "f2b06348c472763da290a400910c9ebf46f02a97895fd9a5e2ca203683241a9730066f10ef573e64ed131ec19ef30a95689e43bf573ea206c5658e21a8ee85c8",
-  "sass-embedded-darwin-arm64@npm:1.97.3": "80a2e96e4c79b9567240a88c19d1caf1d01e5b5c5baf4f03acc79d2375566be938f583461b4bd60335b49b84402f881810205c86003379f7f735b12f3f42cd21",
-  "sass-embedded-darwin-x64@npm:1.97.3": "0240f3a8aecb9220397e4e9417bd86c495b54c2a91895d81cc55794072fc87f21f941b09cfd1ba0bd0affd4fb9f9cbccd53e70d52c9de1856aa0635628065639",
-  "sass-embedded-linux-arm64@npm:1.97.3": "efaf54f53e0e7bedc596a5a5afc42158bc4417047b9ad30f81e00b31c7d1a73262dc899c4d28fc14801be658f9d581916826fbb76414a2478f34fe94e3903eaf",
-  "sass-embedded-linux-arm@npm:1.97.3": "b059c065fb3f1881d1c1b4c7b80500484f9493fbb47529f8975996c95ac7b883550ff8a6107db29023b7ce62f0ee951c01524bcfb52b003c947993a0a153f0ad",
-  "sass-embedded-linux-musl-arm64@npm:1.97.3": "43840fa30b68997a95aac2074169487a4b320500885d3ade5e9a974f061c5f65ee44b984fe07539692ab5f6ba54e17b1e144e6f03fa1e73a60e2d682a88187cd",
-  "sass-embedded-linux-musl-arm@npm:1.97.3": "5c91fe9c0b7598f73efb106f4dc9edac87f211450d561390efc01ce80b1d478301a453633f896399370cac635759e856dec748ed763d337a0db90c655330eb33",
-  "sass-embedded-linux-musl-riscv64@npm:1.97.3": "acbe0c7645f8fe48e3279c723dd9f7e5886a622c1fccaec43dce990a29a0582d170554d8b451e5354f3f0df439a6f964800371ea2c44c8257612b636943f73cf",
-  "sass-embedded-linux-musl-x64@npm:1.97.3": "05e32e67ade8567d7deb332bf65a10062f1eda740f81134fa93db1bcbed2b4f74c1d06a897fe9938edd9f1c9fee24b9295ed7ef79247f820ef0e3e7c28a8d152",
-  "sass-embedded-linux-riscv64@npm:1.97.3": "57f6eb5180598a7d6812429022628c95b35227aa65b8c5b269ce7d1b40ceb75be444da7bce439df8303f4a1bc30f98d73e7603b30e531ad7d82d6ca456c96998",
-  "sass-embedded-linux-x64@npm:1.97.3": "6c562981f46c0a0f1cc6ec9a016f8d6c76119cd322f9068a47cb1faa8feb3f48499c28eb78bbb3d366595cb0b9cd2f7406fb02f4b4aeae34f9d64d022d2af732",
-  "sass-embedded-unknown-all@npm:1.97.3": "d70d4163dbd54cec05467caef8ffbce2ad9ad40ea36cb4774defc0b4171215ef0c3c405f1cb25aa863bde8c282e709094e88c0e447103aa52e5e9d56fdbf45dd",
-  "sass-embedded-win32-arm64@npm:1.97.3": "98c4e593490fc6d198bff669ebb55577637e678dca2d2c26765eb58c6687c3767ade3faf0509303ed796ace9201b5bc94cd2d253a8bf521725f39d12844f2b69",
-  "sass-embedded-win32-x64@npm:1.97.3": "ff874df10ba1b01050e1e72c0b359b4712c3d2ea314be74a32285d1609b3f3980833ad1891af7b58ffb80b15aac8642c34a897167c9c3a39e836adcf2fb0dcca"
+  "@napi-rs/lzma-linux-x64-gnu@npm:1.5.1": "8f3dc72a11d1e5d014a132c3f736161afff7703a382d9c6a8ce516cfc10bd455a669fe59b7e2e4696e1b7c4dbd046635db7f2644d981093c12f5e6f4dcb262bc",
+  "@parcel/watcher-android-arm64@npm:2.6.0": "9a5383568388b71213a2102ae53b985d34f190d780670bac414be19e97024f7795630f141925360ec8adf69850ed67fe03bf687a2e218bd846b2b8ee3a53859c",
+  "@parcel/watcher-darwin-arm64@npm:2.6.0": "c1cdf2a90b295b2eb1f3467b890d73bc06c10de07c6d6205474528bbfcce0aa5524eac80b9a1591f328b1dd205c652f8b62c705fd55f1a80c1ae1883b70eac4e",
+  "@parcel/watcher-darwin-x64@npm:2.6.0": "6edf81fee10e8d6c8b32dc3fda1b42754f872c96fbb888c27d56e6f9ac7158dc42b6c21760b3e3a3c611e479d6a321de12e24fb2a97b1cdde27c8b0df124e875",
+  "@parcel/watcher-freebsd-x64@npm:2.6.0": "7f979e66f0746f814afd6be131d8be4144e333dfb02cff4b17eab895e4dc5c611117bdce77d7535479f7ea1a64c9abb6068a38f6d5482d02e4c8052d07d8caf0",
+  "@parcel/watcher-linux-arm-glibc@npm:2.6.0": "2a88c4b06c121c4b381383cab2f924cb80aaada97659a398b3f0fd407de2411e28ed67e03f24aabf9d8dd9ea6a6c9fbc0a59f39e89990fcaa09d1cac16a244d8",
+  "@parcel/watcher-linux-arm-musl@npm:2.6.0": "f2844f68f0d7909fde1a0664ffd275654aa8b415dac7e885b98f6753a5d13d048d6b042d31652ae0485fcec674a4acbb0747f51b174422b0e4db08221b5c3e3f",
+  "@parcel/watcher-linux-arm64-glibc@npm:2.6.0": "9f3dbed1a3d0ded03205c9103ccacec3584a49f96c36274b3881e4da1cb241b34fec367d08309a50e0f7dda8753eb3c6c9609652d9f25454ce600ab959dfff4c",
+  "@parcel/watcher-linux-arm64-musl@npm:2.6.0": "27e35028a9a594adc3aca55e63f4404825ff7bb6bcf5aa8fad78c35c2c53906ed85b8527053ea6132c1ddbc9188f614910eac9729be54478d9d3b68e430cf530",
+  "@parcel/watcher-linux-x64-glibc@npm:2.6.0": "93ad82b164173c9c6ebe1975e20276cbade2150970d4ab0957aafb20af9b8a6f38dd5109be49cb0b8b5a20e07190d1c7bfd695ed429fed0f3bb481d457389bf1",
+  "@parcel/watcher-linux-x64-musl@npm:2.6.0": "bfd0068ab8dbcbcc7ee574350572031c9f892c21609f0ae44e9d1226ffa825f3ab366051987ee926f08e9bdffa83ea0bc9f4daa81b513a8b7041e074f26819ef",
+  "@parcel/watcher-win32-arm64@npm:2.6.0": "09be5a06a53f4a806ef885b3c0dd16748a17fe27a160a7e409fb45bd7492bedf83dc2b39f75d778f953e5462a77af13ac22fd7dc5007e99ff5a1ffb6d1a446ea",
+  "@parcel/watcher-win32-x64@npm:2.6.0": "cd7947b2bdb2fbf6d2f00a843a3cd1cf4529440a432ccb54498472870cc346b141ccdbf10ad47891ca6d679d3b0ed14e2fe630c9620cc9faac5466be290da131",
+  "@rolldown/binding-android-arm-eabi@npm:1.2.14": "0b7b1f22cdb7dde3665712caead415fedb0f0ed80d94c92628001ff08274a835c85da89867e68edd30f7878c68625927c9fcd5a5522c9da951e15e1611158292",
+  "@rolldown/binding-android-arm64@npm:1.2.14": "25717f4c44a7534c4608f980c4b5e0457e5112e8fd2b6e782d1733d8efe9fb1a50679a8666bdeb8185d1be1eeb298b2842302a7ca389c11c288199214a6bb8b5",
+  "@rolldown/binding-darwin-arm64@npm:1.2.14": "9f652e953d2c719a4ad8363be04a98dd37ce73dc7164cd38f280e5c998a137a6b6da486fae6657b359a155e45617dd4f96bd6dc9f70ac86ee8e4c9d3889a6cbb",
+  "@rolldown/binding-darwin-x64@npm:1.2.14": "ecf3c32694b334437573fa291764661e29dee7e489929079033a62e2ff44ade6c55bbfe3c47532b9626b2dab2a2503f18dbcfe0016d56ed0ec3db055a6e80c2e",
+  "@rolldown/binding-freebsd-x64@npm:1.2.14": "f513d60f3a9c230d7b72cd1e8c204176432feb2f2651827d4fde89cb68f77dabbf648e8c15b5d65843e7e27e582f46346c72a72bce7150b282279b531a5b5e94",
+  "@rolldown/binding-linux-arm-gnueabihf@npm:1.2.14": "0aaec8990909de10037b9f4ced05973240e1fe1ee057f57aca386cdb4ca4d235a0d1642a612cff2c32d77f6d8ae7fc166de6eb3548edc07ece07fb94d1c99308",
+  "@rolldown/binding-linux-arm64-gnu@npm:1.2.14": "4e28a9975c624257e05e7a5ead3b75f655374b230050d989e9184612cefa1b2baf3f1e4339378207f87cdb22a01c2e7079b602c2cb33dd8f29f78dc96afa5ecb",
+  "@rolldown/binding-linux-arm64-musl@npm:1.2.14": "910bbd293ad4fd5a463718288d5a34ab55d23c97294a4cbf62bb5e00c861d6245ebe392588b058a7e8239c9d3d25ab85de43e70f1e1dc4377e090b7f6aaf945b",
+  "@rolldown/binding-linux-ppc64-gnu@npm:1.2.14": "f9025b301e37ea73450e6edfa281cf1a940861f274ab7ea007853f9f9534ddab999259c02678a27cd2c074ffee82ed54db89829d6aac95b48fc7a584c587c642",
+  "@rolldown/binding-linux-s390x-gnu@npm:1.2.14": "30c32e51f7d6381667fbd5d81d7670c9977c51f8411f28df14de23d3ea34a3ca7379fe2f014a98f41831e066c55c6085ebedce6555785e269bf1d4b89c2849bb",
+  "@rolldown/binding-linux-x64-gnu@npm:1.2.14": "48a289238de27d990fa613ed0a8689a8b1a7d2450692f173e611889478c7d7bda385e9fcca11dc1acaa681d7e6dc5ea602d927f11c275f71bbc985145fdcc3a6",
+  "@rolldown/binding-linux-x64-musl@npm:1.2.14": "b0727ef4e9f607784307654356ff545bba9d0419ce85f3d1de1e5dd366ecbf49324dfbfb872fe805eb7cec1829cacb0b94a6ef7b1c107fa6f05e4a739bdac44b",
+  "@rolldown/binding-openharmony-arm64@npm:1.2.14": "baffb4f4bfef2893f354efafec93de50864ba684f154e61720b8c2d5e70a0d5573a25a33006f742bab5e7ea2c6d6368542e6a9905e3fe313309965a779fbdb03",
+  "@rolldown/binding-win32-arm64-msvc@npm:1.2.14": "b198574e5038a5f704f615a7f43b2b95f552311787bfb1c80afe2b199f8d8ecd4334b43c423f8ff7754d947384013f03505e254a03c4a8de96a0a50a1ad9029d",
+  "@rolldown/binding-win32-x64-msvc@npm:1.2.14": "32b1606d4462de960f57e8b9862aa6c56a623e0883e1d328518ead5b9947eb2cd1a1f5e74d1668af305b32f2fada36d6f6c272663549b259adc76f96fdece43d",
+  "@rollup/rollup-android-arm-eabi@npm:4.64.7": "292a45fef1383a6d001f300dcbdeaf1fa8b56bf93953885fd364a9a764041fd20fef70425c716127f0bb3b0a0f718a3b3cc27c2f79d94e9a880da71930276382",
+  "@rollup/rollup-android-arm64@npm:4.64.7": "1a6f8f6aab5f8cd48a4f2bade52cdf33773aa6fdf28eda8722382f53e7df3054f2961dba8979548b79e6cfff5458dce89ec00c75b4da0fd36f32dd23f4ad96ef",
+  "@rollup/rollup-darwin-arm64@npm:4.64.7": "96b920f6ecfc27226db3233ad1827e6a859488a0f6310521162d52db5e1dcee617f67ab72f1b802e36067dc8e525a08044b7e59405d4dc03dc72caae5c5b5091",
+  "@rollup/rollup-darwin-x64@npm:4.64.7": "d9e3c531c086c0f6473a98f7ddab59a1cc9466f593d715f00d3fb533040f757afeb4ef8aec30c6c19163a44e3cda3ff0c32c75e177cc80d8c00e69f4fb353ef5",
+  "@rollup/rollup-freebsd-arm64@npm:4.64.7": "142bed62e2d70cdb4bccad180d361447125b6f70e0d9888ce113345c0e217f3025b698af1854731a2f21c2eb398d16a9e7210da46e8c82246255395f83cc2c35",
+  "@rollup/rollup-freebsd-x64@npm:4.64.7": "0556026a8570618661824cff092752b8421d455c6c2738b485bde55505961355fbc41e4d291069245d68327a6fb1e98860b0dcbefd1c04c6b9a9d432b01b89b9",
+  "@rollup/rollup-linux-arm-gnueabihf@npm:4.64.7": "71d0b8d186d935c8b98fa734bca51e4234b4ee7e051a978ffa7ad2f38049d937c26972bdd137da4ce6ca31d3092009aacd1906a44e22c2abb0040a97d8de8479",
+  "@rollup/rollup-linux-arm-musleabihf@npm:4.64.7": "7fc2252a3bb136a5e79c4cd1f3a8b6787798fa8cb3b9724ce8bab077e3c597f0d95aa9450c325e6696d50fef1660293b8f7044e88961f8d57fd6067284e7b869",
+  "@rollup/rollup-linux-arm64-gnu@npm:4.64.7": "1b413fde5983815b2004b6e96b99b519af710b7918d9633e5a59b52afbe705f6aab067f71cc5c4faeadc7bdf929cbdbc3a47a61a4ac0ab43595b7cbca85b6363",
+  "@rollup/rollup-linux-arm64-musl@npm:4.64.7": "17a11fde13109fb6c33859d621c356c45d9753a45b47fbfccb683df895801c524b2d5a91b839892cb5b8ff95a0703334b5bcc3b33c57aad76202fb6efa7d6571",
+  "@rollup/rollup-linux-loong64-gnu@npm:4.64.7": "d8847c57ddf520c04c244fa79b9f979607c0f35cf1718bbc5ab62757dbcb7671a9aa8836ed5fcbc8cd1d6a802c7602ba028addf335ce1898cd20d7a37edd45c3",
+  "@rollup/rollup-linux-loong64-musl@npm:4.64.7": "f50f73ceefd3c18b39b98678f50853e2df146213c1b5cfe8ca90f50e40e25405bb2ca6f250a2dbc3c13fe75cc3368e692710873be11bb3ba0580db07899ee78c",
+  "@rollup/rollup-linux-ppc64-gnu@npm:4.64.7": "7b6771be235a9208af0a8c3ed6870f77aec4169518198abb0bfcdb78a4a4ef6a20f177e406ba50af3012d8cced190744f1ae01ae7e75f6ca794433729edbc60f",
+  "@rollup/rollup-linux-ppc64-musl@npm:4.64.7": "4e632564420ce87edf0760ed93f715a6043d56532d20db64ac599bc6a0fd8e6f0701f6d2cfff5e316e2cc99107978d73d7a8f1891a6c54bf84503f39c0b71a71",
+  "@rollup/rollup-linux-riscv64-gnu@npm:4.64.7": "35576b3269327a85fec3afae9f6365fd99895675b5ce5af9522ff11f26718310384e0c83ea298357c4873be18264137095b31130dd36a308df785ce77f2dcae0",
+  "@rollup/rollup-linux-riscv64-musl@npm:4.64.7": "d496c0ea876c00017d06407f817fa68a377c6f6b561398a807289e971e399c853aebd9e715dd7c53e6965df0791cca934e4d222d01fa5fda75923c7b880ce613",
+  "@rollup/rollup-linux-s390x-gnu@npm:4.64.7": "dd1ef4a5b93bd0d74e042cbf9a15f3546d9bba66618a722e80f39b0f78521e12c1f559650b9d61d8e98ff738ebf7473e3b071f8aa0f67cf8732a0e8839370c4e",
+  "@rollup/rollup-linux-x64-gnu@npm:4.64.7": "61f680d44043e591edbdc568be1c9437dfe441a566deeda91513339d7f4b014b0f18de169eb1d108b7f21628fb293493a1a1a1d17c10982e9e852887b6a0ee95",
+  "@rollup/rollup-linux-x64-musl@npm:4.64.7": "5ce1d8448939a027dbd9881021fb0ebfc9edf2791bf3a05ac1556555b136864e445fb3ddc20c82d580344d543af5c6ec25e1499444ae49f1c9aeec801ec55cc5",
+  "@rollup/rollup-openbsd-x64@npm:4.64.7": "e8bd31b96ac948765e14a581fcfa8bdbd8a026b7dc77a1be4872a172f0aaf8c88c20d55ead77b89e074a23caf46272fab266771edef7294f8835145c9209cce9",
+  "@rollup/rollup-openharmony-arm64@npm:4.64.7": "ab3a8addf31e7e4c87afa6c773926971e66208a759f332aec0745b0ce000583449a5496dcd52b0381bd28e804b5eedc2c08a120001bd790c127c6c2cf0ff6b3b",
+  "@rollup/rollup-win32-arm64-msvc@npm:4.64.7": "2b98fc16dc54b3a43599dba8d6d37febe5992a7bb58fa2936a2613e57d18696208ea1e73056eec0f1ed82125bf460b067a8f7920f8404c6da8a7f2d8ba9bbd4d",
+  "@rollup/rollup-win32-ia32-msvc@npm:4.64.7": "ee62076f4402bd21b1bbbab24fd3697cf69d3db781893a5df78fcccb965266c8176e90bc597c49f5723cb8c11c4ae43828156787f9c9a619ad19bb11bd06f487",
+  "@rollup/rollup-win32-x64-gnu@npm:4.64.7": "d1fd83189dcfc8a2329957cd2ca0664ba07c99c71739e43a35aa673264a9f1bc18c24b4b6166a23e997be84c352a2a394c7e96e4a34157668189d65ead46bdc6",
+  "@rollup/rollup-win32-x64-msvc@npm:4.64.7": "f2d5b376a7a0a82a8883ed04face3b1e107495b8dd537092c1423a8ca873466e1f027fc444a082be089af8f0a1ff8bf355faabf593afbe1624be0c4ebe51c7b1",
+  "lightningcss-android-arm64@npm:1.33.0": "7e3de895d23a0471f47a72c23ac39037d90490b509760752081293be20eeea47d1dce682b2d830ea9f2699ed6cb791f74e8b67d3bf4e1451c99324596b7e54af",
+  "lightningcss-darwin-arm64@npm:1.33.0": "48a3985b9f0610e92a4c947b7f812c3472a72c6302c59cb78ae76478e734f649c19bec588f5dca8f3ab00546eb6c35d30106d3ee6c6a92084582fb2d1ab05f0a",
+  "lightningcss-darwin-x64@npm:1.33.0": "e71207ce1b31fafa53604fe46d05466a14a1008753c1f06f07abe321889ba331963451bded1de91046c6e4fce38e6ce5e0967bfc42cee718ffe9e5b78000187f",
+  "lightningcss-freebsd-x64@npm:1.33.0": "e73dc9729716e2221cee25548810a078a72a754a7738ba64a5e1b49443871fb1918a52ca0965c39ad7456e4262c259dab5912b5f9ef81c73e889cba22b11eab2",
+  "lightningcss-linux-arm-gnueabihf@npm:1.33.0": "2fc79f26430b5ab6273b76a7f4aac5845058c24e9674584c89ec0bbc7eecd19a8d66c82202c4362b3f75fd6a25a889b54fee93ba902351d8a0f810fec7dc53fc",
+  "lightningcss-linux-arm64-gnu@npm:1.33.0": "c156e0724a271ba3e9e52ab84b57bd5cec8f1566dd4f4150ee79cef169722d18eb0a83923d7c0a678f3d9b4a5dd0a7851be97b089fe7c65b38193236680f42ac",
+  "lightningcss-linux-arm64-musl@npm:1.33.0": "4d1208977d703e75ec37cfcaf5c9e0d100bffa4157b19441e8468beb797be99e16c239bf9004594a00ca61c0ea211a2927cb19c5a2c1abdf800d7adbb4bd64b5",
+  "lightningcss-linux-x64-gnu@npm:1.33.0": "5605e84f3ea315e3d10cfa080c43163da35f4ee98193754ce9b1b74ba676959777d4ebe9ad911fb1705773436f1c73dbaed50d07cf88251d3790993b2a4a7478",
+  "lightningcss-linux-x64-musl@npm:1.33.0": "bf47bd9bb67d5ea98c994ab59f5aeb4de484139879ae789e50f37409406b5cc60317eb83069dbf7f9fa382f4b4e5b328a4c1976c9fd0742fdc7eb7dff77c4ccc",
+  "lightningcss-win32-arm64-msvc@npm:1.33.0": "4add08b09b0af1bbc512d0c51de7a60f5b29ee64594cbf10667b9ffe6d4f13d9d6aa232e3036ff678054cf6d1a7f77a7696a177672ad18e27a736588b7973a5d",
+  "lightningcss-win32-x64-msvc@npm:1.33.0": "89c27fc1120415a86758bb7c88a7b563cb088d63157f9d522910f272d72dcb9316b9a1db2e0caeead0314d094fb48b5b08f081fe8f7005224b65866b7c4506cd",
+  "sass-embedded-all-unknown@npm:1.105.2": "551f92dafe8115e09b1aa691332133e22af885942538d2b70fc081496f53ff640c123a0d0b68d2c48ed0dd1ec7c90ef2559e6f6bec485e7c76ac806584669493",
+  "sass-embedded-android-arm64@npm:1.105.2": "3578dec59334fe14f045c0d5963991dc15674b20aa910246b742e301c9066f8d82db9f54bac7521edd157c55170daea229dcce29bf5651cf0a47b3f0b53afbde",
+  "sass-embedded-android-arm@npm:1.105.2": "c056592fea8a2d4e10cb6cf737934517c0ab41ea94717b3dc52b1bad175d530255d24b856355d18669f6b7650b235845e704aaec16ad1f451a5e884299db2e59",
+  "sass-embedded-android-riscv64@npm:1.105.2": "1e54191917b2c1902e09612829ad97c2805c4341a3a23d65e15e01e78c19cf221940be8e93a4ce2851b45373566ed8ddd84868c4d32a0e42cd1c8785e525f8f8",
+  "sass-embedded-android-x64@npm:1.105.2": "483a323c1397639e2942704043a2fb3df4fcdbf86e55dbc3b878381ae98460129796c16dd32d604d4ab0f9dca91b19f803bbd4adc45685e866f0ccd792ea41be",
+  "sass-embedded-darwin-arm64@npm:1.105.2": "ccf8ec9c5781cbad82cac0add3cf7433dbdf50d568afd31257b2ef8c5e307420b618493c373a2485843db2e725d16ac6a80cc8188f7e8138de24007d8bd5751f",
+  "sass-embedded-darwin-x64@npm:1.105.2": "48bf214f63ad15178b85fa88fcd9347f18a3ce5cad7d71d857af0ef9d1eefa7349fdb05f1cfbb63d88ec6d8dc44cab8f6f66bbab632664ef79e4d407d4c6d553",
+  "sass-embedded-linux-arm64@npm:1.105.2": "0cf4f60e10633f7d55129dd35958748d35bb463fc986b8cde24b0268893c3a298911d7ab8d32e4cae6b42a3f688e844bdb9609c9ff6729262af8d79b9534ab2c",
+  "sass-embedded-linux-arm@npm:1.105.2": "c73a6c5ae74aa9dff9a06d500901f09e848eb5929a70cb5e8b4d7ecb6f954596b7ba4fcaf9ceab4d7dfd9fa9bc22bae93383abc8588a7496d7336d110c085343",
+  "sass-embedded-linux-musl-arm64@npm:1.105.2": "dc01cdeaeb13f36e6547352e9f485cbed657d452fa27ed73c79bb8789d70b08efd8df37611efdf75a0a670e1658a3901d71f233f29babca8f1c3587045fffea3",
+  "sass-embedded-linux-musl-arm@npm:1.105.2": "6e5bc3e5d73b22d376b3c6e947deb18765bb109d0bbe5f4c850df79ebee65776ee90a4eb3536873037c8108827e350b8f6a3a2ab23b8b50af299256d5d0b568e",
+  "sass-embedded-linux-musl-riscv64@npm:1.105.2": "9919deca2bc1a0fadacc638abaaa5cbdfbb7f088a4ad2e2d7bb6fed45c83f78e8550cbdc36c2d8545907428d1f8f593798a861d62591fdddb88c6307f96493b9",
+  "sass-embedded-linux-musl-x64@npm:1.105.2": "3c0660ffcb489c1b33ff545acea39f40f6de987539e1e02dc90ea1fc97733abd2960d9027fd53ecebec0dd6e2bed25acc18b7cfb6b242eb7caa638f4bc90b995",
+  "sass-embedded-linux-riscv64@npm:1.105.2": "cad3b537f48231f848d6d8d387418bea5e92491d52c0fcd2c50f516dd97b5bbfd5a9c78e21b7200fdaa718e17086619fc7d4de6dd1558a18e1e6f340c158d68e",
+  "sass-embedded-linux-x64@npm:1.105.2": "f2f2b53035adf658859b836f14c106f971e418d110833eb969909edd00b3b5c2daf62db8a8d482bdd234a56ea9306d0a5f567d6137786b36603790d167c075f9",
+  "sass-embedded-unknown-all@npm:1.105.2": "7c497777c921b31da44fd9cdc1e0eff6995ffb2613aff8f9408e7192b260822a072ee7a8861063e44db712f8e7dcbfbebeb6634402ebe260f548119c522fc4d9",
+  "sass-embedded-win32-arm64@npm:1.105.2": "0df5d79b7a0d569f9ab94fb01dd7f18dc495cce71500f5f3dd3453e8b683da0725a5ce03073fbebb80f07ca13d8e7b666a6afa2deef6aff876b370609515da4f",
+  "sass-embedded-win32-x64@npm:1.105.2": "270bfeeec233631637ff4dd4e99848baa9cc3e8c1ab4dfde3527f810f7b3b0e58a3a2b30f619f0d25f996a3f5347b18d5c970c874d7c24028c2c1bd7627dadc3"
 }
diff --git a/pkgs/by-name/ma/manyfold/package.nix b/pkgs/by-name/ma/manyfold/package.nix
index 5f7e18e9f9d2..19312dd69e95 100644
--- a/pkgs/by-name/ma/manyfold/package.nix
+++ b/pkgs/by-name/ma/manyfold/package.nix
@@ -2,7 +2,9 @@
   assimp,
   bundlerEnv,
   dart-sass,
+  f3d,
   fetchFromGitHub,
+  imagemagick,
   lib,
   libarchive,
   nodejs_24,
@@ -25,7 +27,12 @@ let
       tzinfo-data.platforms = [ ];
       tzinfo.platforms = [ ];
     };
-    groups = [ "production" ];
+    groups = [
+      "production"
+      "sqlite3"
+      "postgres"
+      "mysql"
+    ];
     extraConfigPaths = [
       "${writeTextDir ".ruby-version" ruby.version}/.ruby-version"
     ];
@@ -33,7 +40,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "manyfold";
-  version = "0.134.0";
+  version = "0.153.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -42,17 +49,27 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "manyfold3d";
     repo = "manyfold";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JFPfJYzJuQJCpxbu6HVlBy1m+D8nyuTGeVt5G0jFAl4=";
+    hash = "sha256-hOt8IKAmvddnc4Wh0GxmNUymFPUA+soUzsSY26HDz+w=";
   };
 
   prePatch = ''
     echo ${gems.ruby.version} >.ruby-version
-    substituteInPlace Gemfile.lock \
-      --replace-fail '   ruby 3.4.8p72' "   ruby ${gems.ruby.version}" \
-      --replace-fail '   2.6.2' "   ${gems.bundler.version}"
+    cp -f ${./Gemfile.lock} Gemfile.lock
+    chmod +w Gemfile.lock
+
+    substituteInPlace app/lib/file_handlers/f3d_cli.rb \
+      --replace-fail '`f3d --list-readers`' '`${lib.getExe f3d} --list-readers`'
+    substituteInPlace app/lib/thumbnailers/f3d.rb \
+      --replace-fail 'Open3.capture3("f3d"' 'Open3.capture3("${lib.getExe f3d}"'
+    substituteInPlace app/uploaders/application_uploader.rb \
+      --replace-fail 'Open3.capture3("f3d"' 'Open3.capture3("${lib.getExe f3d}"'
+    substituteInPlace app/lib/file_handlers/image_magick.rb \
+      --replace-fail '`magick -list format`' '`${lib.getExe imagemagick} -list format`'
   '';
 
   nativeBuildInputs = [
+    f3d
+    imagemagick
     nodejs_24
     gems.ruby
     yarn-berry
@@ -62,7 +79,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   missingHashes = ./missing-hashes.json;
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-poS/exOkwRVOrWS0jX711eD/gkheyKDBpw13+w02J40=";
+    hash = "sha256-iQxlmCWx91SGfhFqYzxH627XPgG0GNJzVtEw5HfoqGs=";
   };
 
   # dynamically loaded by ruby gems
diff --git a/pkgs/by-name/ma/manyfold/update.sh b/pkgs/by-name/ma/manyfold/update.sh
index b3b4a935dc01..161ff382b75b 100755
--- a/pkgs/by-name/ma/manyfold/update.sh
+++ b/pkgs/by-name/ma/manyfold/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-update bundix nixfmt yarn-berry_3.yarn-berry-fetcher
+#!nix-shell -i bash -p nix-update bundix bundler nixfmt-rfc-style yarn-berry_3.yarn-berry-fetcher nix-prefetch-git ruby_3_4
 
 set -eux
 
@@ -18,7 +18,8 @@ yarn-berry-fetcher missing-hashes "$src/yarn.lock" >"$SCRIPT_DIR/missing-hashes.
 
 # Update ruby deps
 cp --recursive --no-preserve=mode "$src"/. .
-BUNDLE_FORCE_RUBY_PLATFORM=true bundix
+BUNDLE_FORCE_RUBY_PLATFORM=true bundle lock
+bundix
 nixfmt gemset.nix
 install -D ./{Gemfile,Gemfile.lock,gemset.nix} -t "$SCRIPT_DIR"
 popd
