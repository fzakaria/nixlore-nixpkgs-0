From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] gitlab: 19.4.3 -> 19.5.1
Date: Mon, 02 Nov 2026 13:11:29 +0000
Message-ID: <582228.patch.f84da0cf9af3@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/f84da0cf9af3f077a7e1ec28b37c288d5ff5a460
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/gitlab-org/gitlab/-/blob/v19.5.1-ee/CHANGELOG.md

(cherry picked from commit 17c14f0a15e6eae05ab1d88c08fde1e68ef229f0)
---
 pkgs/by-name/gi/gitaly/package.nix            |   6 +-
 .../gitlab-elasticsearch-indexer/package.nix  |   4 +-
 pkgs/by-name/gi/gitlab-pages/package.nix      |   6 +-
 pkgs/by-name/gi/gitlab-shell/package.nix      |   6 +-
 pkgs/by-name/gi/gitlab/data.json              |  20 +-
 .../gi/gitlab/gitlab-workhorse/default.nix    |   4 +-
 pkgs/by-name/gi/gitlab/package.nix            |   6 +-
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile        |  47 +--
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock   | 305 ++++++++++--------
 pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix     | 271 ++++++++--------
 10 files changed, 365 insertions(+), 310 deletions(-)

diff --git a/pkgs/by-name/gi/gitaly/package.nix b/pkgs/by-name/gi/gitaly/package.nix
index b35603832afc..c115cf9d6f18 100644
--- a/pkgs/by-name/gi/gitaly/package.nix
+++ b/pkgs/by-name/gi/gitaly/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "19.4.3";
+  version = "19.5.1";
   package_version = "v${lib.versions.major version}";
   gitaly_package = "gitlab.com/gitlab-org/gitaly/${package_version}";
 
@@ -21,10 +21,10 @@ let
       owner = "gitlab-org";
       repo = "gitaly";
       rev = "v${version}";
-      hash = "sha256-/94i8+gQib2HM4/dMjwxU4fkZHk2mFfkiKclybj2P8g=";
+      hash = "sha256-wJRz3FtEfYIRmvXPD8NlcO3AVhxCR/zAK7yTEZ4yQnw=";
     };
 
-    vendorHash = "sha256-AJY9faSWodni/dDX3qsMNsGE5YadOHqFKusIDcIsGvs=";
+    vendorHash = "sha256-IBO4wW8GqjeLHPHfqVIOHHayHLqETVk8Lqe1COlI7qk=";
 
     ldflags = [
       "-X ${gitaly_package}/internal/version.version=${version}"
diff --git a/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix b/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix
index 728a71198154..e1845b26b90e 100644
--- a/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix
+++ b/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix
@@ -11,14 +11,14 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gitlab-elasticsearch-indexer";
-  version = "5.14.14";
+  version = "5.14.17";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-elasticsearch-indexer";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rN+K/7sCV0S3Wd9ZhC/lG6inZUyqIWHCyD26/uc2XYM=";
+    hash = "sha256-nCaDje8hxitswoTwl4oeQmH/c8TiSCfgJMXRj6NpsxQ=";
   };
 
   # A dependency rather than an actual package to build.
diff --git a/pkgs/by-name/gi/gitlab-pages/package.nix b/pkgs/by-name/gi/gitlab-pages/package.nix
index 76e3655302ea..9dd30996c323 100644
--- a/pkgs/by-name/gi/gitlab-pages/package.nix
+++ b/pkgs/by-name/gi/gitlab-pages/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-pages";
-  version = "19.4.3";
+  version = "19.5.1";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-pages";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TGhD4lnPhCRFmMiDobqNprPx9IwZz51kUp7Kadx8HhE=";
+    hash = "sha256-GIKcKFAuxwEoQXzve2L8snDwo7sIvIq+a4LcNz0bx28=";
   };
 
-  vendorHash = "sha256-rZV92BEwg5a9Wvnwhn1RXjESnAUE6vx9LpDzwvGW+xA=";
+  vendorHash = "sha256-oOTts4+u+bGGldUtXofoSqUY1XjLb+TjrsIL5tDNeic=";
   subPackages = [ "." ];
 
   ldflags = [
diff --git a/pkgs/by-name/gi/gitlab-shell/package.nix b/pkgs/by-name/gi/gitlab-shell/package.nix
index 97f1b728120f..93de29e07c51 100644
--- a/pkgs/by-name/gi/gitlab-shell/package.nix
+++ b/pkgs/by-name/gi/gitlab-shell/package.nix
@@ -8,14 +8,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-shell";
-  version = "14.57.3";
+  version = "14.58.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-shell";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-1UM7MbdDVgosl/Sz8We5/M0SwKe3zSMQOTIEw8FgvFA=";
+    hash = "sha256-DqNYw+M1LetNEVRRj4R3/TS3QD3gaoGSpuDFhHZHEOI=";
   };
 
   buildInputs = [
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
     ./remove-hardcoded-locations.patch
   ];
 
-  vendorHash = "sha256-+LI3WC2l+pLgY1Bbg5IIDcN0l8BotQp1+bivX4WuhiU=";
+  vendorHash = "sha256-S1Qt4uZ4izBxbA1mpEOt+R3vvQbWt7LXfTTGGll5BYw=";
 
   subPackages = [
     "cmd/gitlab-shell"
diff --git a/pkgs/by-name/gi/gitlab/data.json b/pkgs/by-name/gi/gitlab/data.json
index c68ca2fd8f9d..e8604b21af94 100644
--- a/pkgs/by-name/gi/gitlab/data.json
+++ b/pkgs/by-name/gi/gitlab/data.json
@@ -1,17 +1,17 @@
 {
-  "version": "19.4.3",
-  "repo_hash": "sha256-+9H0RcmtxbRt7Tgp1LrkJYwvjvb6N5UrYH1J0RMlSQ0=",
-  "yarn_hash": "sha256-xhaSqD18YeIMr1wkzvLqQSsJ2F+1yb2H4jU9erkocFQ=",
+  "version": "19.5.1",
+  "repo_hash": "sha256-6rCm2P2Mc2TcO2AZPc4OIgQDTOl/agfMF6qke8FY+jE=",
+  "yarn_hash": "sha256-Rr5LDzycTsW/zBlk3esuzPnHeK42KcK4ZIFGY/n2bt0=",
   "frontend_islands_yarn_hash": "sha256-EvGQin+5DqqIgM36jlVkVI49WcJzVvceYnkSS9ybfcY=",
   "owner": "gitlab-org",
   "repo": "gitlab",
-  "rev": "v19.4.3-ee",
+  "rev": "v19.5.1-ee",
   "passthru": {
-    "GITALY_SERVER_VERSION": "19.4.3",
-    "GITLAB_KAS_VERSION": "19.4.3",
-    "GITLAB_PAGES_VERSION": "19.4.3",
-    "GITLAB_SHELL_VERSION": "14.57.3",
-    "GITLAB_ELASTICSEARCH_INDEXER_VERSION": "5.14.14",
-    "GITLAB_WORKHORSE_VERSION": "19.4.3"
+    "GITALY_SERVER_VERSION": "19.5.1",
+    "GITLAB_KAS_VERSION": "19.5.1",
+    "GITLAB_PAGES_VERSION": "19.5.1",
+    "GITLAB_SHELL_VERSION": "14.58.0",
+    "GITLAB_ELASTICSEARCH_INDEXER_VERSION": "5.14.17",
+    "GITLAB_WORKHORSE_VERSION": "19.5.1"
   }
 }
diff --git a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
index a1da508f27e1..46e2e718dc72 100644
--- a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
@@ -10,7 +10,7 @@ in
 buildGoModule (finalAttrs: {
   pname = "gitlab-workhorse";
 
-  version = "19.4.3";
+  version = "19.5.1";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/workhorse";
 
-  vendorHash = "sha256-FSu26N36VObQVFKo7A6Nm/gaB1eRVmQq7TdUaN4lsoM=";
+  vendorHash = "sha256-Z/B9E46grKr4Ei2+wHFGTc7xQ10du8wg6bfn4MTVT58=";
   buildInputs = [ git ];
   ldflags = [ "-X main.Version=${finalAttrs.version}" ];
   doCheck = false;
diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
index 52e977a62ec1..626c8a6afa89 100644
--- a/pkgs/by-name/gi/gitlab/package.nix
+++ b/pkgs/by-name/gi/gitlab/package.nix
@@ -80,7 +80,7 @@ let
               unpackPhase
               nativeBuildInputs
               ;
-            hash = "sha256-ICMSzy8go3psdHklhX4n4fqgEESht/d+D05L8CKuKAc=";
+            hash = "sha256-rsSoo7T8Vn5ecOAe7M8WzALjZPA6gStJj96cUOARnR8=";
           };
 
           dontBuild = false;
@@ -122,7 +122,7 @@ let
             unpackPhase
             nativeBuildInputs
             ;
-          hash = "sha256-Pl2jkn4qj+v9edjrrq2TqvUhKjnBJ5qatNKTqRzLLII=";
+          hash = "sha256-IBhBTKYLMSURUTCDAxdIB2fX7O8rjWgEQTlOOKvP6pQ=";
         };
 
         dontBuild = false;
@@ -166,7 +166,7 @@ let
               cargo fetch
             '';
 
-            hash = "sha256-AbGa+nUf5aEmHTbAYIyPv3+E0ldeybODZsZ4EqG6eBI=";
+            hash = "sha256-UzkRSxL+W+nhIHafqxgpUxv++4HSgLo1I42l+Ijv3Pk=";
           };
 
         postPatch = ''
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
index 535fc129d558..6676ceddefbb 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
@@ -45,12 +45,15 @@ gem 'ffi', '~> 1.17.3', feature_category: :shared # rubocop:todo Gemfile/Missing
 gem 'openssl', '~> 3.3.2', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
 gem 'gitlab-safe_request_store', path: 'gems/gitlab-safe_request_store', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
+gem 'gitlab-safe_string_conversion', path: 'gems/gitlab-safe_string_conversion', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'safe_zip', path: 'gems/safe_zip', feature_category: :job_artifacts
 
 # GitLab Monorepo Gems
 group :monorepo do
   gem 'gitlab-utils', path: 'gems/gitlab-utils', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
   gem 'gitlab-configs', path: 'gems/gitlab-configs', feature_category: :settings
+  gem 'gitlab-banzai', path: 'gems/gitlab-banzai', feature_category: :markdown
+  gem 'gitlab-mfe', path: 'gems/gitlab-mfe', feature_category: :compliance_management
   gem 'gitlab-email_handler', path: 'gems/gitlab-email_handler', require: false,
     feature_category: :service_desk
 end
@@ -76,8 +79,8 @@ gem 'faraday-retry', '~> 2.4', feature_category: :shared # rubocop:todo Gemfile/
 gem 'logger', '~> 1.7.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
 # Authorization
-gem 'declarative_policy', '~> 2.1.0', feature_category: :permissions
-gem 'gitlab-glaz', '~> 1.2.0', feature_category: :permissions
+gem 'declarative_policy', '~> 2.2.0', feature_category: :permissions
+gem 'gitlab-glaz', '~> 2.1.0', feature_category: :permissions
 
 # For source code paths mapping
 gem 'coverband', '6.2.2', require: false, feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
@@ -88,7 +91,7 @@ gem 'devise-pbkdf2-encryptable', '~> 0.0.0', path: 'vendor/gems/devise-pbkdf2-en
   feature_category: :system_access
 gem 'bcrypt', '~> 3.1', '>= 3.1.14', feature_category: :system_access
 gem 'doorkeeper', '~> 5.8', '>= 5.8.1', feature_category: :system_access
-gem 'doorkeeper-openid_connect', '~> 1.9.0', feature_category: :system_access
+gem 'doorkeeper-openid_connect', '~> 1.10.0', feature_category: :system_access
 gem 'doorkeeper-device_authorization_grant', '~> 1.0.0', feature_category: :system_access
 gem 'rexml', '~> 3.4.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'ruby-saml', '~> 1.18', feature_category: :system_access
@@ -157,12 +160,12 @@ gem 'gitlab_omniauth-ldap', '~> 2.3.0', require: 'omniauth-ldap', feature_catego
 gem 'net-ldap', '~> 0.20.0', feature_category: :system_access
 
 # API
-gem 'grape', '~> 2.4', feature_category: :api
+gem 'grape', '~> 3.2', feature_category: :api
 gem 'grape-entity', '~> 1.1.0', feature_category: :api
 gem 'grape-swagger', '~> 2.1.4', group: [:development, :test], feature_category: :api
 gem 'grape-swagger-entity', '~> 0.7.0', group: [:development, :test], feature_category: :api
 gem 'grape-path-helpers', '~> 2.1', feature_category: :api
-gem 'gitlab-grape-openapi', '~> 0.5.0', feature_category: :api
+gem 'gitlab-grape-openapi', '~> 0.8.0', feature_category: :api
 gem 'rack-cors', '~> 2.0.1', require: 'rack/cors', feature_category: :api
 
 # GraphQL API
@@ -231,8 +234,8 @@ gem 'google-cloud-storage', '~> 1.62.0', feature_category: :shared # rubocop:tod
 gem 'google-apis-core', '~> 0.18.0', '>= 0.18.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'google-apis-compute_v1', '~> 0.154.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'google-apis-container_v1', '~> 0.100.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
-gem 'google-apis-container_v1beta1', '~> 0.91.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
-gem 'google-apis-cloudbilling_v1', '~> 0.40.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
+gem 'google-apis-container_v1beta1', '~> 0.107.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
+gem 'google-apis-cloudbilling_v1', '~> 0.41.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'google-apis-cloudresourcemanager_v1', '~> 0.45.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'google-apis-iam_v1', '~> 0.79.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'google-apis-serviceusage_v1', '~> 0.28.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
@@ -277,7 +280,7 @@ gem 'asciidoctor-kroki', '~> 0.10.0', require: false, feature_category: :markdow
 gem 'rouge', '~> 5.0', feature_category: :markdown
 gem 'truncato', '~> 0.7.13', feature_category: :team_planning
 gem 'nokogiri', '~> 1.18', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
-gem 'gitlab-glfm-markdown', '~> 0.0.42', feature_category: :markdown
+gem 'gitlab-glfm-markdown', '~> 0.0.45', feature_category: :markdown
 gem 'tanuki_emoji', '~> 0.13', feature_category: :markdown
 gem 'unicode-emoji', '~> 4.0', feature_category: :markdown
 
@@ -303,7 +306,7 @@ gem 'state_machines-activerecord', '~> 0.100.0', feature_category: :shared # rub
 
 # Background jobs
 gem 'sidekiq', path: 'vendor/gems/sidekiq', require: 'sidekiq', feature_category: :scalability
-gem 'sidekiq-cron', '~> 2.3.0', feature_category: :scalability
+gem 'sidekiq-cron', '~> 2.4.0', feature_category: :scalability
 gem 'gitlab-sidekiq-fetcher',
   path: 'vendor/gems/sidekiq-reliable-fetch',
   require: 'sidekiq-reliable-fetch',
@@ -366,7 +369,7 @@ gem 'kubeclient', '~> 4.12.0', feature_category: :shared # rubocop:todo Gemfile/
 gem 'circuitbox', '2.0.0', feature_category: :ai_abstraction_layer
 
 # Sanitize user input
-gem 'sanitize', '~> 6.0.2', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
+gem 'sanitize', '~> 7.0.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'babosa', '~> 2.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
 # Sanitizes SVG input
@@ -436,7 +439,7 @@ gem 'premailer-rails', '~> 1.12.0', feature_category: :notifications
 # Mobile push notifications via APNs (GitLab mobile app prototype)
 gem 'apnotic', '~> 1.8', require: false, feature_category: :notifications
 
-gem 'gitlab-labkit', '~> 5.0.0', feature_category: :error_budgets
+gem 'gitlab-labkit', '~> 5.5.0', feature_category: :error_budgets
 gem 'thrift', '~> 0.22.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
 # I18n
@@ -568,7 +571,7 @@ group :development, :test do
 
   gem 'gitlab-styles', '~> 14.1', feature_category: :tooling, require: false
   gem 'haml_lint', '~> 0.75', feature_category: :tooling, require: false
-  gem 'keela', '~> 0.4.1', feature_category: :tooling, require: false
+  gem 'keela', '~> 0.5.0', feature_category: :tooling, require: false
 
   # Benchmarking & profiling
   gem 'benchmark-ips', '~> 2.15.0', require: false, feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
@@ -599,11 +602,13 @@ group :development, :test do
 
   # Gems required for Dangerfile
   gem 'gitlab-dangerfiles', '~> 4.12.0', require: false, feature_category: :tooling
+  gem 'danger', '~> 9.6', require: false, feature_category: :tooling
+  gem 'danger-gitlab', '~> 10.0', require: false, feature_category: :tooling
 
   # Gems required for code coverage
-  gem 'simplecov', '~> 0.22', require: false, feature_category: :tooling
+  gem 'simplecov', '~> 1.3', require: false, feature_category: :tooling
   gem 'simplecov-lcov', '~> 0.8.0', require: false, feature_category: :tooling
-  gem 'simplecov-cobertura', '~> 3.1.0', require: false, feature_category: :tooling
+  gem 'simplecov-cobertura', '~> 4.0', require: false, feature_category: :tooling
   gem 'undercover', '~> 0.8.0', require: false, feature_category: :tooling
 
   # Gems required in various pipelines
@@ -637,7 +642,7 @@ group :test do
   # Moved in `test` because https://gitlab.com/gitlab-org/gitlab/-/issues/217527
   gem 'derailed_benchmarks', require: false, feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
-  gem 'gitlab_quality-test_tooling', '~> 3.21.4', require: false, feature_category: :tooling
+  gem 'gitlab_quality-test_tooling', '~> 3.22.1', require: false, feature_category: :tooling
 
   # Test execution result export
   gem 'gitlab-rspec-metrics-exporter', '~> 0.2.0', require: false, feature_category: :tooling
@@ -676,13 +681,13 @@ gem 'ssh_data', '~> 2.0', feature_category: :shared # rubocop:todo Gemfile/Missi
 gem 'spamcheck', '~> 1.3.0', feature_category: :insider_threat
 
 # Gitaly GRPC protocol definitions
-gem 'gitaly', '~> 19.2', feature_category: :gitaly
+gem 'gitaly', '~> 19.4.0', feature_category: :gitaly
 
 # KAS GRPC protocol definitions
 gem 'gitlab-kas-grpc', '~> 19.4.0-rc1', feature_category: :deployment_management
 
 # Knowledge Graph GRPC protocol definitions
-gem 'gitlab-orbit-proto', '~> 0.105.0', feature_category: :knowledge_graph
+gem 'gitlab-orbit-proto', '~> 0.137.0', feature_category: :knowledge_graph
 
 gem 'grpc', '~> 1.81.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
@@ -733,7 +738,7 @@ gem 'valid_email', '~> 0.1', feature_category: :shared # rubocop:todo Gemfile/Mi
 
 # JSON
 gem 'jsonb_accessor', '~> 1.4', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
-gem 'json', '~> 2.19.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
+gem 'json', '~> 2.21.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'json_schemer', '~> 2.4.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'oj', '~> 3.17.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 gem 'oj-introspect', '~> 0.9', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
@@ -761,7 +766,7 @@ gem 'zstd-ruby', '~> 2.0', require: 'zstd-ruby', feature_category: :software_com
 gem 'arr-pm', '~> 0.0.12', feature_category: :package_registry
 
 # Remote Development
-gem 'devfile', '~> 0.5.4', feature_category: :workspaces
+gem 'devfile', '~> 0.5.5', feature_category: :workspaces
 gem 'hashdiff', '~> 1.2.0', feature_category: :workspaces
 
 # Apple plist parsing
@@ -799,11 +804,11 @@ gem 'paper_trail', '~> 16.0', feature_category: :workspaces
 
 gem "i18n_data", "~> 0.13.1", feature_category: :system_access
 
-gem "gitlab-cloud-connector", "~> 1.53", require: 'gitlab/cloud_connector', feature_category: :plan_provisioning
+gem "gitlab-cloud-connector", "~> 1.54", require: 'gitlab/cloud_connector', feature_category: :plan_provisioning
 
 gem "gvltools", "~> 0.4.0", feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
-gem 'gitlab_query_language', '~> 0.35.0', feature_category: :integrations
+gem 'gitlab_query_language', '~> 0.41.0', feature_category: :integrations
 
 # standard Gem, version increase to resolve vulnerabilities
 gem "zlib", "~> 3.2", ">= 3.2.3", feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/work_items/596593
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
index 018217f1e3ae..f4ae1d13d6b6 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
@@ -70,6 +70,15 @@ PATH
       rexml (~> 3.4.0)
       thor (~> 1.3)
 
+PATH
+  remote: gems/gitlab-banzai
+  specs:
+    gitlab-banzai (0.1.0)
+      activesupport (>= 7.2)
+      html-pipeline (~> 2.14.3)
+      nokogiri (~> 1.18)
+      re2 (~> 2.15)
+
 PATH
   remote: gems/gitlab-bitbucket-server
   specs:
@@ -140,11 +149,18 @@ PATH
       ipaddress (~> 0.8.3)
       net-http (= 0.6.0)
 
+PATH
+  remote: gems/gitlab-mfe
+  specs:
+    gitlab-mfe (0.1.0)
+      activesupport (>= 7, < 9)
+      gitlab-utils (~> 0.1)
+
 PATH
   remote: gems/gitlab-policy-store
   specs:
     gitlab-policy-store (0.1.0)
-      gitlab-glaz (~> 1.2)
+      gitlab-glaz (~> 2.0)
 
 PATH
   remote: gems/gitlab-rspec_flaky
@@ -170,6 +186,11 @@ PATH
       rack (~> 2.2.8)
       request_store
 
+PATH
+  remote: gems/gitlab-safe_string_conversion
+  specs:
+    gitlab-safe_string_conversion (0.1.0)
+
 PATH
   remote: gems/gitlab-schema-validation
   specs:
@@ -309,7 +330,7 @@ GEM
       nkf
       rexml
     RedCloth (4.3.4)
-    acme-client (2.0.34)
+    acme-client (2.0.35)
       base64 (~> 0.2)
       faraday (>= 1.0, < 3.0.0)
       faraday-retry (>= 1.0, < 3.0.0)
@@ -575,22 +596,23 @@ GEM
     csv (3.3.0)
     cvss-suite (4.1.3)
       bigdecimal (~> 3.1)
-    danger (9.4.2)
+    danger (9.6.1)
+      base64 (~> 0.2)
       claide (~> 1.0)
       claide-plugins (>= 0.9.2)
-      colored2 (~> 3.1)
+      colored2 (>= 3.1, < 5)
       cork (~> 0.1)
       faraday (>= 0.9.0, < 3.0)
       faraday-http-cache (~> 2.0)
-      git (~> 1.13)
-      kramdown (~> 2.3)
+      git (>= 1.13)
+      kramdown (>= 2.5.1, < 3.0)
       kramdown-parser-gfm (~> 1.0)
-      no_proxy_fix
       octokit (>= 4.0)
-      terminal-table (>= 1, < 4)
-    danger-gitlab (8.0.0)
+      pstore (~> 0.1)
+      terminal-table (>= 1, < 5)
+    danger-gitlab (10.0.0)
       danger
-      gitlab (~> 4.2, >= 4.2.0)
+      gitlab (~> 6.0)
     database_cleaner-active_record (2.2.2)
       activerecord (>= 5.a)
       database_cleaner-core (~> 2.0)
@@ -602,7 +624,7 @@ GEM
       reline (>= 0.3.8)
     debug_inspector (1.1.0)
     declarative (0.0.20)
-    declarative_policy (2.1.0)
+    declarative_policy (2.2.0)
     derailed_benchmarks (2.2.1)
       base64
       benchmark-ips (~> 2)
@@ -621,10 +643,10 @@ GEM
       ruby-statistics (>= 4.0.1)
       ruby2_keywords
       thor (>= 0.19, < 2)
-    devfile (0.5.4)
-    devfile (0.5.4-aarch64-linux)
-    devfile (0.5.4-arm64-darwin)
-    devfile (0.5.4-x86_64-linux)
+    devfile (0.5.5)
+    devfile (0.5.5-aarch64-linux)
+    devfile (0.5.5-arm64-darwin)
+    devfile (0.5.5-x86_64-linux)
     device_detector (1.1.3)
     devise (4.9.4)
       bcrypt (~> 3.0)
@@ -632,7 +654,7 @@ GEM
       railties (>= 4.1.0)
       responders
       warden (~> 1.2.3)
-    devise-two-factor (6.4.0)
+    devise-two-factor (6.4.1)
       activesupport (>= 7.2, < 8.2)
       devise (>= 4.0, < 6.0)
       railties (>= 7.2, < 8.2)
@@ -641,20 +663,22 @@ GEM
     diffy (3.4.4)
     digest-crc (0.6.5)
       rake (>= 12.0.0, < 14.0.0)
-    docile (1.4.0)
     domain_name (0.5.20190701)
       unf (>= 0.0.5, < 1.0.0)
-    doorkeeper (5.9.0)
+    doorkeeper (5.9.3)
       railties (>= 5)
     doorkeeper-device_authorization_grant (1.0.3)
       doorkeeper (~> 5.5)
-    doorkeeper-openid_connect (1.9.0)
+    doorkeeper-openid_connect (1.10.5)
       doorkeeper (>= 5.5, < 6.0)
       jwt (>= 2.5)
       ostruct (>= 0.5)
     dotenv (2.7.6)
     drb (2.2.3)
     dry-cli (1.0.0)
+    dry-configurable (1.4.0)
+      dry-core (~> 1.0)
+      zeitwerk (~> 2.6)
     dry-core (1.1.0)
       concurrent-ruby (~> 1.0)
       logger
@@ -718,7 +742,7 @@ GEM
     factory_bot_rails (6.5.1)
       factory_bot (~> 6.5)
       railties (>= 6.1.0)
-    faraday (2.14.3)
+    faraday (2.14.4)
       faraday-net_http (>= 2.0, < 3.5)
       json
       logger
@@ -777,7 +801,7 @@ GEM
       fog-json
       ipaddress (~> 0.8)
       xml-simple (~> 1.1)
-    fog-aws (3.33.3)
+    fog-aws (3.33.4)
       base64 (>= 0.2, < 0.4)
       fog-core (~> 2.6)
       fog-json (~> 1.1)
@@ -843,14 +867,15 @@ GEM
     git (1.19.1)
       addressable (~> 2.8)
       rchardet (~> 1.8)
-    gitaly (19.2.0)
+    gitaly (19.4.0)
       grpc (~> 1.0)
-    gitlab (4.19.0)
+    gitlab (6.1.0)
+      base64
       httparty (~> 0.20)
       terminal-table (>= 1.5.1)
     gitlab-chronic (0.10.6)
       numerizer (~> 0.2)
-    gitlab-cloud-connector (1.53.0)
+    gitlab-cloud-connector (1.54.0)
       activesupport (>= 7.0)
       jwt (~> 2.10, >= 2.10.3)
     gitlab-crystalball (1.1.3)
@@ -873,46 +898,46 @@ GEM
       mime-types
       net-http-persistent (~> 4.0)
       nokogiri (~> 1, >= 1.10.8)
-    gitlab-glaz (1.2.0)
+    gitlab-glaz (2.1.0)
       google-protobuf (~> 4.35)
       rb_sys (~> 0.9.128)
-    gitlab-glaz (1.2.0-aarch64-linux-gnu)
+    gitlab-glaz (2.1.0-aarch64-linux-gnu)
       google-protobuf (~> 4.35)
       rb_sys (~> 0.9.128)
-    gitlab-glaz (1.2.0-arm64-darwin)
+    gitlab-glaz (2.1.0-arm64-darwin)
       google-protobuf (~> 4.35)
       rb_sys (~> 0.9.128)
-    gitlab-glaz (1.2.0-x86_64-darwin)
+    gitlab-glaz (2.1.0-x86_64-darwin)
       google-protobuf (~> 4.35)
       rb_sys (~> 0.9.128)
-    gitlab-glaz (1.2.0-x86_64-linux-gnu)
+    gitlab-glaz (2.1.0-x86_64-linux-gnu)
       google-protobuf (~> 4.35)
       rb_sys (~> 0.9.128)
-    gitlab-glfm-markdown (0.0.43)
+    gitlab-glfm-markdown (0.0.45)
       rb_sys (~> 0.9.128)
-    gitlab-glfm-markdown (0.0.43-aarch64-linux-gnu)
+    gitlab-glfm-markdown (0.0.45-aarch64-linux-gnu)
       rb_sys (~> 0.9.128)
-    gitlab-glfm-markdown (0.0.43-arm64-darwin)
+    gitlab-glfm-markdown (0.0.45-arm64-darwin)
       rb_sys (~> 0.9.128)
-    gitlab-glfm-markdown (0.0.43-x86_64-darwin)
+    gitlab-glfm-markdown (0.0.45-x86_64-darwin)
       rb_sys (~> 0.9.128)
-    gitlab-glfm-markdown (0.0.43-x86_64-linux-gnu)
+    gitlab-glfm-markdown (0.0.45-x86_64-linux-gnu)
       rb_sys (~> 0.9.128)
-    gitlab-grape-openapi (0.5.0)
+    gitlab-grape-openapi (0.8.0)
       grape (>= 2.4, < 3.3)
       grape-entity (~> 1.0)
       js_regex (~> 3.8)
     gitlab-kas-grpc (19.4.0.pre.rc1)
       google-protobuf (>= 3.25, < 5.0)
       grpc (~> 1.81)
-    gitlab-labkit (5.0.1)
+    gitlab-labkit (5.5.0)
       actionpack (>= 5.0.0, < 8.2.0)
       activesupport (>= 5.0.0, < 8.2.0)
       google-protobuf (>= 3.25, < 5.0)
       grpc (>= 1.75)
       jaeger-client (~> 1.1.0)
       json_schemer (>= 2.3.0, < 3.0)
-      openssl (~> 3.3.2)
+      openssl (>= 3.3.2, < 5)
       opentelemetry-exporter-otlp (>= 0.31, < 1)
       opentelemetry-instrumentation-all (>= 0.89, < 1)
       opentelemetry-sdk (>= 1.10, < 2)
@@ -920,6 +945,7 @@ GEM
       pg_query (>= 6.1.0, < 7.0)
       prometheus-client-mmap (>= 1.2, < 2.0)
       redis (> 3.0.0, < 6.0.0)
+      thrift (< 0.25)
     gitlab-license (2.6.0)
     gitlab-mail_room (1.1.0)
       jwt (>= 2.0, < 4)
@@ -935,7 +961,7 @@ GEM
       wikicloth (= 0.8.1)
     gitlab-net-dns (0.15.0)
       logger
-    gitlab-orbit-proto (0.105.2)
+    gitlab-orbit-proto (0.137.0)
       grpc (~> 1.0)
     gitlab-rspec-metrics-exporter (0.2.0)
       logger (>= 1.4, < 2.0)
@@ -944,7 +970,7 @@ GEM
       activesupport (>= 5.2.0)
       rake (~> 13.0)
       snowplow-tracker (~> 0.8.0)
-    gitlab-secret_detection (0.45.0)
+    gitlab-secret_detection (0.46.0)
       grpc (>= 1.63.0, < 2)
       grpc_reflection (~> 0.1)
       parallel (~> 1)
@@ -972,9 +998,10 @@ GEM
       omniauth (>= 1.3, < 3)
       pyu-ruby-sasl (>= 0.0.3.3, < 0.1)
       rubyntlm (~> 0.5)
-    gitlab_quality-test_tooling (3.21.4)
+    gitlab_quality-test_tooling (3.22.1)
       activesupport (>= 7.0)
       amatch (~> 0.4.1)
+      csv (~> 3.0)
       fog-google (~> 1.25)
       gitlab (>= 4.19, < 7.0)
       http (~> 5.0)
@@ -985,15 +1012,15 @@ GEM
       rspec-parameterized (>= 1.0, < 3.0)
       table_print (= 1.5.7)
       zeitwerk (>= 2, < 3)
-    gitlab_query_language (0.35.0)
+    gitlab_query_language (0.41.0)
       rb_sys (~> 0.9.91)
-    gitlab_query_language (0.35.0-aarch64-linux-gnu)
+    gitlab_query_language (0.41.0-aarch64-linux-gnu)
       rb_sys (~> 0.9.91)
-    gitlab_query_language (0.35.0-arm64-darwin)
+    gitlab_query_language (0.41.0-arm64-darwin)
       rb_sys (~> 0.9.91)
-    gitlab_query_language (0.35.0-x86_64-darwin)
+    gitlab_query_language (0.41.0-x86_64-darwin)
       rb_sys (~> 0.9.91)
-    gitlab_query_language (0.35.0-x86_64-linux-gnu)
+    gitlab_query_language (0.41.0-x86_64-linux-gnu)
       rb_sys (~> 0.9.91)
     globalid (1.1.0)
       activesupport (>= 5.0)
@@ -1004,7 +1031,7 @@ GEM
       request_store (>= 1.0)
     google-apis-androidpublisher_v3 (0.107.0)
       google-apis-core (>= 0.15.0, < 2.a)
-    google-apis-cloudbilling_v1 (0.40.0)
+    google-apis-cloudbilling_v1 (0.41.0)
       google-apis-core (>= 0.15.0, < 2.a)
     google-apis-cloudresourcemanager_v1 (0.45.0)
       google-apis-core (>= 0.15.0, < 2.a)
@@ -1012,7 +1039,7 @@ GEM
       google-apis-core (>= 0.15.0, < 2.a)
     google-apis-container_v1 (0.100.0)
       google-apis-core (>= 0.15.0, < 2.a)
-    google-apis-container_v1beta1 (0.91.0)
+    google-apis-container_v1beta1 (0.107.0)
       google-apis-core (>= 0.15.0, < 2.a)
     google-apis-core (0.18.0)
       addressable (~> 2.5, >= 2.5.1)
@@ -1109,8 +1136,9 @@ GEM
       signet (>= 0.16, < 2.a)
     gpgme (2.0.26)
       mini_portile2 (~> 2.7)
-    grape (2.4.0)
-      activesupport (>= 6.1)
+    grape (3.2.1)
+      activesupport (>= 7.2)
+      dry-configurable
       dry-types (>= 1.1)
       mustermann-grape (~> 1.1.0)
       rack (>= 2)
@@ -1225,7 +1253,7 @@ GEM
     http-cookie (1.0.5)
       domain_name (~> 0.5)
     http-form_data (2.3.0)
-    httparty (0.24.2)
+    httparty (0.24.3)
       csv
       mini_mime (>= 1.0.0)
       multi_xml (>= 0.5.2)
@@ -1256,7 +1284,7 @@ GEM
       opentracing (~> 0.3)
       thrift
     jaro_winkler (1.6.1)
-    jira-ruby (3.2.0)
+    jira-ruby (3.2.2)
       activesupport
       cgi
       jwt (>= 2.1)
@@ -1270,7 +1298,7 @@ GEM
       character_set (~> 1.4)
       regexp_parser (~> 2.11)
       regexp_property_values (~> 1.0)
-    json (2.19.2)
+    json (2.21.2)
     json-jwt (1.16.6)
       activesupport (>= 4.2)
       aes_key_wrap
@@ -1303,7 +1331,7 @@ GEM
       activerecord
       kaminari-core (= 1.2.2)
     kaminari-core (1.2.2)
-    keela (0.4.1)
+    keela (0.5.0)
       parallel (~> 1.20)
       rainbow (~> 3.0)
       ruby-progressbar (~> 1.11)
@@ -1444,7 +1472,6 @@ GEM
     netrc (0.11.0)
     nio4r (2.7.5)
     nkf (0.2.0)
-    no_proxy_fix (0.1.2)
     nokogiri (1.19.4)
       mini_portile2 (~> 2.8.2)
       racc (~> 1.4)
@@ -1856,6 +1883,7 @@ GEM
       pry (>= 0.13.0)
       tty-markdown-meinac
       tty-prompt
+    pstore (0.2.1)
     public_suffix (6.0.1)
     puma (8.0.2)
       nio4r (~> 2.0)
@@ -2108,9 +2136,9 @@ GEM
     rugged (1.9.6)
     safety_net_attestation (0.5.0)
       jwt (>= 2.0, < 4.0)
-    sanitize (6.0.2)
+    sanitize (7.0.0)
       crass (~> 1.0.2)
-      nokogiri (>= 1.12.0)
+      nokogiri (>= 1.16.8)
     sass-embedded (1.77.5)
       google-protobuf (>= 3.25, < 5.0)
       rake (>= 13)
@@ -2155,7 +2183,7 @@ GEM
     shellany (0.0.1)
     shoulda-matchers (6.4.0)
       activesupport (>= 5.2.0)
-    sidekiq-cron (2.3.1)
+    sidekiq-cron (2.4.0)
       cronex (>= 0.13.0)
       fugit (~> 1.8, >= 1.11.1)
       globalid (>= 1.0.1)
@@ -2167,14 +2195,10 @@ GEM
       jwt (>= 1.5, < 3.0)
       multi_json (~> 1.10)
     simple_po_parser (1.1.6)
-    simplecov (0.22.0)
-      docile (~> 1.1)
-      simplecov-html (~> 0.11)
-      simplecov_json_formatter (~> 0.1)
-    simplecov-cobertura (3.1.0)
+    simplecov (1.3.0)
+    simplecov-cobertura (4.0.0)
       rexml
-      simplecov (~> 0.19)
-    simplecov-html (0.12.3)
+      simplecov (~> 1.0)
     simplecov-lcov (0.8.0)
     simplecov_json_formatter (0.1.4)
     simpleidn (0.2.3)
@@ -2289,7 +2313,7 @@ GEM
     timfel-krb5-auth (0.8.3)
     tins (1.31.1)
       sync
-    toml-rb (4.1.0)
+    toml-rb (4.2.1)
       citrus (~> 3.0, > 3.0)
       racc (~> 1.7)
     tomlrb (1.3.0)
@@ -2492,11 +2516,13 @@ DEPENDENCIES
   cssbundling-rails (= 1.4.3)
   csv_builder!
   cvss-suite (~> 4.1.1)
+  danger (~> 9.6)
+  danger-gitlab (~> 10.0)
   database_cleaner-active_record (~> 2.2.0)
   debug (~> 1.11.0)
-  declarative_policy (~> 2.1.0)
+  declarative_policy (~> 2.2.0)
   derailed_benchmarks
-  devfile (~> 0.5.4)
+  devfile (~> 0.5.5)
   device_detector
   devise (~> 4.9.3)
   devise-pbkdf2-encryptable (~> 0.0.0)!
@@ -2505,7 +2531,7 @@ DEPENDENCIES
   diffy (~> 3.4)
   doorkeeper (~> 5.8, >= 5.8.1)
   doorkeeper-device_authorization_grant (~> 1.0.0)
-  doorkeeper-openid_connect (~> 1.9.0)
+  doorkeeper-openid_connect (~> 1.10.0)
   drb (~> 2.2)
   duo_api (~> 1.3)
   ed25519 (~> 1.4.0)
@@ -2537,15 +2563,16 @@ DEPENDENCIES
   gettext (~> 3.5, >= 3.5.1)
   gettext_i18n_rails (~> 1.13.0)
   git (~> 1.8)
-  gitaly (~> 19.2)
+  gitaly (~> 19.4.0)
   gitlab-active-context!
   gitlab-backup-cli!
+  gitlab-banzai!
   gitlab-bitbucket!
   gitlab-bitbucket-server!
   gitlab-cd-driver-orchestration!
   gitlab-cells-http_router!
   gitlab-chronic (~> 0.10.5)
-  gitlab-cloud-connector (~> 1.53)
+  gitlab-cloud-connector (~> 1.54)
   gitlab-configs!
   gitlab-crystalball (~> 1.1.3)
   gitlab-dangerfiles (~> 4.12.0)
@@ -2555,24 +2582,26 @@ DEPENDENCIES
   gitlab-email_handler!
   gitlab-experiment (~> 2.0.0)
   gitlab-fog-azure-rm (~> 2.5.0)
-  gitlab-glaz (~> 1.2.0)
-  gitlab-glfm-markdown (~> 0.0.42)
-  gitlab-grape-openapi (~> 0.5.0)
+  gitlab-glaz (~> 2.1.0)
+  gitlab-glfm-markdown (~> 0.0.45)
+  gitlab-grape-openapi (~> 0.8.0)
   gitlab-housekeeper!
   gitlab-http!
   gitlab-iam-grpc!
   gitlab-kas-grpc (~> 19.4.0.pre.rc1)
-  gitlab-labkit (~> 5.0.0)
+  gitlab-labkit (~> 5.5.0)
   gitlab-license (~> 2.6)
   gitlab-mail_room (~> 1.1.0)
   gitlab-markup (~> 2.2.0)
+  gitlab-mfe!
   gitlab-net-dns (~> 0.15.0)
-  gitlab-orbit-proto (~> 0.105.0)
+  gitlab-orbit-proto (~> 0.137.0)
   gitlab-policy-store!
   gitlab-rspec!
   gitlab-rspec-metrics-exporter (~> 0.2.0)
   gitlab-rspec_flaky!
   gitlab-safe_request_store!
+  gitlab-safe_string_conversion!
   gitlab-schema-validation!
   gitlab-sdk (~> 0.3.0)
   gitlab-secret_detection (< 1.0)
@@ -2584,15 +2613,15 @@ DEPENDENCIES
   gitlab-utils!
   gitlab_chronic_duration (~> 0.12)
   gitlab_omniauth-ldap (~> 2.3.0)
-  gitlab_quality-test_tooling (~> 3.21.4)
-  gitlab_query_language (~> 0.35.0)
+  gitlab_quality-test_tooling (~> 3.22.1)
+  gitlab_query_language (~> 0.41.0)
   gon (~> 6.6.0)
   google-apis-androidpublisher_v3 (~> 0.107.0)
-  google-apis-cloudbilling_v1 (~> 0.40.0)
+  google-apis-cloudbilling_v1 (~> 0.41.0)
   google-apis-cloudresourcemanager_v1 (~> 0.45.0)
   google-apis-compute_v1 (~> 0.154.0)
   google-apis-container_v1 (~> 0.100.0)
-  google-apis-container_v1beta1 (~> 0.91.0)
+  google-apis-container_v1beta1 (~> 0.107.0)
   google-apis-core (~> 0.18.0, >= 0.18.0)
   google-apis-iam_v1 (~> 0.79.0)
   google-apis-serviceusage_v1 (~> 0.28.0)
@@ -2604,7 +2633,7 @@ DEPENDENCIES
   google-protobuf (>= 3.25, < 5.0)
   googleauth (~> 1.14)
   gpgme (~> 2.0.24)
-  grape (~> 2.4)
+  grape (~> 3.2)
   grape-entity (~> 1.1.0)
   grape-path-helpers (~> 2.1)
   grape-swagger (~> 2.1.4)
@@ -2635,12 +2664,12 @@ DEPENDENCIES
   jira-ruby (~> 3.2.0)
   js-routes (~> 2.3)
   js_regex (~> 3.8)
-  json (~> 2.19.0)
+  json (~> 2.21.0)
   json_schemer (~> 2.4.0)
   jsonb_accessor (~> 1.4)
   jwt (~> 2.10.3)
   kaminari (~> 1.2.2)
-  keela (~> 0.4.1)
+  keela (~> 0.5.0)
   knapsack (~> 4.0.0)
   kramdown (~> 2.5.0)
   kubeclient (~> 4.12.0)
@@ -2772,7 +2801,7 @@ DEPENDENCIES
   ruby-saml (~> 1.18)
   rubyzip (~> 2.4.0)
   safe_zip!
-  sanitize (~> 6.0.2)
+  sanitize (~> 7.0.0)
   sd_notify (~> 0.1.0)
   seed-fu (~> 2.3.7)
   selenium-webdriver (~> 4.21, >= 4.21.1)
@@ -2782,11 +2811,11 @@ DEPENDENCIES
   sentry-sidekiq (~> 5.23.0)
   shoulda-matchers (~> 6.4.0)
   sidekiq!
-  sidekiq-cron (~> 2.3.0)
+  sidekiq-cron (~> 2.4.0)
   sigdump (~> 0.2.4)
   simple_po_parser (~> 1.1.6)
-  simplecov (~> 0.22)
-  simplecov-cobertura (~> 3.1.0)
+  simplecov (~> 1.3)
+  simplecov-cobertura (~> 4.0)
   simplecov-lcov (~> 0.8.0)
   slack-messenger (~> 2.3.5)
   snowplow-tracker (~> 0.8.0)
@@ -2838,7 +2867,7 @@ DEPENDENCIES
 CHECKSUMS
   CFPropertyList (3.0.7) sha256=c45721614aca8d5eb6fa216f2ec28ec38de1a94505e9766a20e98745492c3c4c
   RedCloth (4.3.4) sha256=5231b2fdd91a933915cba330e5fd1a74025e77b56f57b7404c7191ebf2812297
-  acme-client (2.0.34) sha256=3204a94addbdf82c06fe7a5d87a43c77ee135f0cbd05cb0ada18fffdf1935395
+  acme-client (2.0.35) sha256=b34fc70e119a128cf1d8b38218d4aa5e86fa3c09e76df18470359fd216ac9172
   action_dispatch-draw_all (0.1.0)
   actioncable (7.2.3.1) sha256=d3bf40a3f4fc79a09709878f0e5c43a5e2d8e6607089f6b38f9472b8715eb33c
   actionmailbox (7.2.3.1) sha256=a4e73480c97ab2fff5a416f92c54b065b1a6564ea4a807d42e0b83a94d4ec541
@@ -2944,8 +2973,8 @@ CHECKSUMS
   csv (3.3.0) sha256=0bbd1defdc31134abefed027a639b3723c2753862150f4c3ee61cab71b20d67d
   csv_builder (0.1.0)
   cvss-suite (4.1.3) sha256=625cdebdf2a1a940450d11bb8c8637b96c7004fb48559d59700079ca7a6f875c
-  danger (9.4.2) sha256=43e552c6731030235a30fdeafe703d2e2ab9c30917154489cb0ecd9ad3259d80
-  danger-gitlab (8.0.0) sha256=497dd7d0f6513913de651019223d8058cf494df10acbd17de92b175dfa04a3a8
+  danger (9.6.1) sha256=ca1b870fd8e9f27add22c5649e976efcfb3c76a57f5c7739bb3f1a72ce0506b7
+  danger-gitlab (10.0.0) sha256=a1ee7e778d634edcbf589adc6070a4ef14d398379d28e88a1bb76953733e7c0c
   database_cleaner-active_record (2.2.2) sha256=88296b9f3088c31f7c0d4fcec10f68e4b71c96698043916de59b04debec10388
   database_cleaner-core (2.0.1) sha256=8646574c32162e59ed7b5258a97a208d3c44551b854e510994f24683865d846c
   date (3.5.1) sha256=750d06384d7b9c15d562c76291407d89e368dda4d4fff957eb94962d325a0dc0
@@ -2953,28 +2982,28 @@ CHECKSUMS
   debug (1.11.1) sha256=2e0b0ac6119f2207a6f8ac7d4a73ca8eb4e440f64da0a3136c30343146e952b6
   debug_inspector (1.1.0) sha256=eaa5a2d0195e1d65fb4164e8e7e466cca2e7eb53bc5e608cf12b8bf02c3a8606
   declarative (0.0.20) sha256=8021dd6cb17ab2b61233c56903d3f5a259c5cf43c80ff332d447d395b17d9ff9
-  declarative_policy (2.1.0) sha256=f9ab705da726174bde97785c319311a4abf6143c07862f882bd8bc1b69361eea
+  declarative_policy (2.2.0) sha256=add19e3704f28efb590f4983d212413cc3b8d4056ca475613f0ef234d890cd05
   derailed_benchmarks (2.2.1) sha256=654280664fded41c9cd8fc27fc0fcfaf096023afab90eb4ac1185ba70c5d4439
-  devfile (0.5.4) sha256=c559bbb23275b5cf1bb67bd49fc2810105a53cfbcd841b216d551a4fa7391862
-  devfile (0.5.4-aarch64-linux) sha256=264cf8d9762d78558c8c6136fb7ba0ffd147476e3eb4583e7e6327837da87314
-  devfile (0.5.4-arm64-darwin) sha256=c2e26e234e5bfddbd8cac4169faefb2401f7b2d2b5a976785e01afea6822a90f
-  devfile (0.5.4-x86_64-linux) sha256=3e86982457e90531539ec1f1bc477e8412b4ef838ee4251c398f48931afb11f3
+  devfile (0.5.5) sha256=b719be258d19919a696295178121d55b9724a7873f0f1162ace8f3b21a7bc993
+  devfile (0.5.5-aarch64-linux) sha256=c6c5800c852ad2f496aa313d921269995c5f2678dd452e0fceacfcc9315be6b2
+  devfile (0.5.5-arm64-darwin) sha256=72d3f593df22dbe8aba14f0928e8cf5ee8d856ee2b250e8b3273bf562a84048f
+  devfile (0.5.5-x86_64-linux) sha256=ca904f99decbfa045a4331d6daf22bc4a8310912bdee4475e1426c97c748bf3e
   device_detector (1.1.3) sha256=c5fe3fe42cab2e8aa01f193b2074b8bb1510373ce47127206f28c7dea75a9c79
   devise (4.9.4) sha256=920042fe5e704c548aa4eb65ebdd65980b83ffae67feb32c697206bfd975a7f8
   devise-pbkdf2-encryptable (0.0.0)
-  devise-two-factor (6.4.0) sha256=09e3a23b5b9ae7da78881d238a89860454d9e2ba0912e175576e9c028757adb4
+  devise-two-factor (6.4.1) sha256=82f70ebc1d0b2efa751da214bb9fc9ea1c6d506b35e8934396528b0f42322086
   diff-lcs (1.5.0) sha256=49b934001c8c6aedb37ba19daec5c634da27b318a7a3c654ae979d6ba1929b67
   diff_match_patch (0.1.0)
   diffy (3.4.4) sha256=79384ab5ca82d0e115b2771f0961e27c164c456074bd2ec46b637ebf7b6e47e3
   digest-crc (0.6.5) sha256=5ca456f3352dc5ff17eb95deb3dd5a79dc79f8bf751d8005abca5b7b9b252124
-  docile (1.4.0) sha256=5f1734bde23721245c20c3d723e76c104208e1aa01277a69901ce770f0ebb8d3
   domain_name (0.5.20190701) sha256=000a600454cb4a344769b2f10b531765ea7bd3a304fe47ed12e5ca1eab969851
-  doorkeeper (5.9.0) sha256=edad053b3dcb6bf51e3181fc423333e7fba28863beb2122379643ce6463b6336
+  doorkeeper (5.9.3) sha256=e6d120235bd134494bd02d08e8063c994fc1a58a681285077e671529bfc5d90b
   doorkeeper-device_authorization_grant (1.0.3) sha256=94c3ac12a0d50942850ecd58ed64298b397a5e903e8880cb68d4085600932679
-  doorkeeper-openid_connect (1.9.0) sha256=f689f727bbe60a0e7174b00ccd1e38c52a12c0c34dd096d49018b98cfaec7eb3
+  doorkeeper-openid_connect (1.10.5) sha256=1382e5573e2fdfef2b16ce9969af777e61496b8e9cff0197789d8bf9c12efb02
   dotenv (2.7.6) sha256=2451ed5e8e43776d7a787e51d6f8903b98e446146c7ad143d5678cc2c409d547
   drb (2.2.3) sha256=0b00d6fdb50995fe4a45dea13663493c841112e4068656854646f418fda13373
   dry-cli (1.0.0) sha256=28ead169f872954dd08910eb8ead59cf86cd18b4aab321e8eeefe945749569f0
+  dry-configurable (1.4.0) sha256=e35d1b5f3c081753ef361f564919db79000f32cfa6f20ee3a3ba5921b41b73ce
   dry-core (1.1.0) sha256=0903821a9707649a7da545a2cd88e20f3a663ab1c5288abd7f914fa7751ab195
   dry-inflector (1.2.0) sha256=22f5d0b50fd57074ae57e2ca17e3b300e57564c218269dcf82ff3e42d3f38f2e
   dry-logic (1.6.0) sha256=da6fedbc0f90fc41f9b0cc7e6f05f5d529d1efaef6c8dcc8e0733f685745cea2
@@ -3004,7 +3033,7 @@ CHECKSUMS
   extended-markdown-filter (0.7.0) sha256=c8eeef7409fbae18c6b407cd3e4eeb5d25c35cb08fe1ac06f375df3db2d4f138
   factory_bot (6.5.0) sha256=6374b3a3593b8077ee9856d553d2e84d75b47b912cc24eafea4062f9363d2261
   factory_bot_rails (6.5.1) sha256=d3cc4851eae4dea8a665ec4a4516895045e710554d2b5ac9e68b94d351bc6d68
-  faraday (2.14.3) sha256=1882247e6766615c8220b4392bf1d27f6ebb63d8e28267587cef1fb0bf37f278
+  faraday (2.14.4) sha256=9bb4408c44621b0dbaaaa39e5dbfc4dbe58cc6751b6eb94d16ae9e1f2f2fab6e
   faraday-follow_redirects (0.5.0) sha256=5cde93c894b30943a5d2b93c2fe9284216a6b756f7af406a1e55f211d97d10ad
   faraday-http-cache (2.5.0) sha256=64b7366d66e508e1c3dd855ebb20ce9da429330e412a23d9ebbc0a7a7b227463
   faraday-multipart (1.2.0) sha256=7d89a949693714176f612323ca13746a2ded204031a6ba528adee788694ef757
@@ -3032,7 +3061,7 @@ CHECKSUMS
   flipper-active_record (1.3.6) sha256=0c172224e4024637abd47fbd1429ded2cd2042693757f3caa7b80f4bb06b2abe
   flipper-active_support_cache_store (1.3.6) sha256=c03c2d231e7f1f39b94b772fb856b4e5274697f87268497822cb117150cd1037
   fog-aliyun (0.4.1) sha256=88c8bf8dbf6c01ada34ec6241e44a18cd80696cdb455acf4618a17936313c803
-  fog-aws (3.33.3) sha256=7b13b0572f9388ebca3211b0fe56fc15bbb497f15d70978cb5e4b5cde70eecca
+  fog-aws (3.33.4) sha256=2177b4eff210644e64ba4c1934ed653c4cc920bad0c8e108a033f1776305ba80
   fog-core (2.6.0) sha256=3fe08aa83a23cddce42f4ba412040c08f890d7ff04c175c0ee59119371245be6
   fog-google (1.29.4) sha256=5185b727cedbdd7710d0703cd513b4b80c2aa356d3616839f6a2b841fd467ce3
   fog-json (1.2.0) sha256=dd4f5ab362dbc72b687240bba9d2dd841d5dfe888a285797533f85c03ea548fe
@@ -3050,16 +3079,17 @@ CHECKSUMS
   gettext (3.5.2) sha256=ada02c59aa7e9f56bd2522faedaed16421dd2f3ddb5fe28628c0be5abcbf3c74
   gettext_i18n_rails (1.13.0) sha256=d4a4739d928b6ce52a2d694d33a831dcb06c7c8e197b3172fc73dfaa20ac8ee6
   git (1.19.1) sha256=b0a422d9f6517353c48a330d6114de4db9e0c82dbe7202964a1d9f1fbc827d70
-  gitaly (19.2.0) sha256=5291ff0847f8f26cad65a6d14720d9d5296f44459876624ef2643813fc80ee61
-  gitlab (4.19.0) sha256=3f645e3e195dbc24f0834fbf83e8ccfb2056d8e9712b01a640aad418a6949679
+  gitaly (19.4.0) sha256=a1508179065f85251d204d3e37f14fe92b252fe42d3b4293856e1e727080af65
+  gitlab (6.1.0) sha256=4ae1f866a1f5ae07aa1125e86c0a656b2ad0fe1d78d5ad91b8bc3b67d66063a5
   gitlab-active-context (0.0.1)
   gitlab-backup-cli (0.0.1)
+  gitlab-banzai (0.1.0)
   gitlab-bitbucket (0.1.0)
   gitlab-bitbucket-server (0.1.0)
   gitlab-cd-driver-orchestration (0.7.0)
   gitlab-cells-http_router (0.1.0)
   gitlab-chronic (0.10.6) sha256=a244d11a1396d2aac6ae9b2f326adf1605ec1ad20c29f06e8b672047d415a9ac
-  gitlab-cloud-connector (1.53.0) sha256=cdacefc13725bbf65d8b932f41fca3b238d3cf330966a577450dd8c03ac1b67d
+  gitlab-cloud-connector (1.54.0) sha256=46c93e3ce7d26ba8df37d31ea068770e0c8b23cf0fd9375b48d27d301ec7571e
   gitlab-configs (0.1.0)
   gitlab-crystalball (1.1.3) sha256=ea9a90d659704a042d763ce6d343a9f664cd650e0787a19adec7036ea4390861
   gitlab-dangerfiles (4.12.0) sha256=0b8b7b00bf1ab155c3ab37cfc7c9815b5b82f403f85ddaf62aea137129403072
@@ -3069,35 +3099,37 @@ CHECKSUMS
   gitlab-email_handler (0.1.0)
   gitlab-experiment (2.0.0) sha256=05183dee7ddad1ef183de43c2c330e57a1457f679744c19c61f637e1135d3c76
   gitlab-fog-azure-rm (2.5.2) sha256=075f28509c83e717f39eaaea44c4c877ded5808e7b06150b37b99876ae50fbed
-  gitlab-glaz (1.2.0) sha256=6dc4376c86dd56f660d81bcf75266424949c5a524e462abac514c35e7f4be7f1
-  gitlab-glaz (1.2.0-aarch64-linux-gnu) sha256=3e2afad4dcedc1ca5c51afce5e7acaeca6262a92f7177e80333ceeb667faff85
-  gitlab-glaz (1.2.0-arm64-darwin) sha256=8bd4267d7c4475e111062297018a387ceb556d7b2dce2408efce697ef98c1810
-  gitlab-glaz (1.2.0-x86_64-darwin) sha256=ef05ccd79f862c3f2626ae297ab2b9d034035baa1ed2bfe6c42ba0ac2492c4a4
-  gitlab-glaz (1.2.0-x86_64-linux-gnu) sha256=11c45533a470a9d9a99c983aae4f59c7d5fd5c0153d000d0ea427109fb61c09a
-  gitlab-glfm-markdown (0.0.43) sha256=2c9625b0c42cbcf673a10a57639a2eb9de5d63a953a98460a00dfd400881b426
-  gitlab-glfm-markdown (0.0.43-aarch64-linux-gnu) sha256=2d63885cd9c2d3322edff99bc1f5c9fcd9ca790633e236dd32c4b46f7597c25b
-  gitlab-glfm-markdown (0.0.43-arm64-darwin) sha256=3082e78f2693ed8c4b47cc34953df0ca20f60ab389af285d225443b8ec005b14
-  gitlab-glfm-markdown (0.0.43-x86_64-darwin) sha256=1b57181174770b880726e3c6a27003de8486076c509960f405b5dae0112c5164
-  gitlab-glfm-markdown (0.0.43-x86_64-linux-gnu) sha256=9144e372fe2fab18bc1b42337c522991c1af5b94d655fba8f87927cdcaefb0c9
-  gitlab-grape-openapi (0.5.0) sha256=8085b08f11b567f2aed9431bb78c52eea7f63e09c44547eaba724253127896e8
+  gitlab-glaz (2.1.0) sha256=d6e9c22977cdcfc2216c58d883134367998110b6641c6ba42f0af6e4004aea58
+  gitlab-glaz (2.1.0-aarch64-linux-gnu) sha256=351a1fef8411701add9f18855ec29c846aafd67d136af29bb9bac5c06d66dfcf
+  gitlab-glaz (2.1.0-arm64-darwin) sha256=52e03d8c9290bd7883deb6f0ab139fc949f1f5b5ee46170c79372c5713ce3083
+  gitlab-glaz (2.1.0-x86_64-darwin) sha256=2e5f5531f98b0a81797013448fd2a9f5540ccb6bcc9565651332d8e9eff61844
+  gitlab-glaz (2.1.0-x86_64-linux-gnu) sha256=3fb2cc14cb6866e2e6abd5f933af7af961cbfb44866ffa9bb8f2668be55a3e87
+  gitlab-glfm-markdown (0.0.45) sha256=50853c490a934d6e608f89901448b326aef8e4a97b96bedde4cacc7c91e7ae46
+  gitlab-glfm-markdown (0.0.45-aarch64-linux-gnu) sha256=df74b5839389812583b31b355f2b77b45effd3fab9b61d01e23e974cf8af7d67
+  gitlab-glfm-markdown (0.0.45-arm64-darwin) sha256=2e972c5c20b51af15b458afa846b02024bcec6b1746cb07be333b97a629e1aa2
+  gitlab-glfm-markdown (0.0.45-x86_64-darwin) sha256=301d2d422449f82e35e0a0629e62a7494d72e59c088bc835665a049c0c65d09a
+  gitlab-glfm-markdown (0.0.45-x86_64-linux-gnu) sha256=20b0420a0340610956ed13da7c11abe451a8d575c1164e09987becfbf5c3c14e
+  gitlab-grape-openapi (0.8.0) sha256=ee5e324cea2f5ad4a83a9b60ad54c40943e0687059083f91b8bc70e81968eb00
   gitlab-housekeeper (0.1.0)
   gitlab-http (0.1.0)
   gitlab-iam-grpc (0.1.0)
   gitlab-kas-grpc (19.4.0.pre.rc1) sha256=ebe94f6a8611d43ab1f09967bb997185a1745716caa429a4f359387a79ec8a91
-  gitlab-labkit (5.0.1) sha256=c1c23a5a54b93a6911711f4c7e14cbbaf2d3abb16274aefa35e7864cc16c4b98
+  gitlab-labkit (5.5.0) sha256=148d96b89574c8dbed3bebdbc713b4b31b80aab9e77c90d701e2750f31ee7f0a
   gitlab-license (2.6.0) sha256=2c1f8ae73835640ec77bf758c1d0c9730635043c01cf77902f7976e826d7d016
   gitlab-mail_room (1.1.0) sha256=784847b914a6636b30264fd8a042c15e39f3473f3acd78ebd254ac0a885a5878
   gitlab-markup (2.2.0) sha256=a6f494202983262961e8a68f95018a8f971aaa60f396552337e0fb910f6e68d7
+  gitlab-mfe (0.1.0)
   gitlab-net-dns (0.15.0) sha256=d229aae205055b86b2ad166981257eb589ce6d6a146aa79b3ea2b1e5d9741f46
-  gitlab-orbit-proto (0.105.2) sha256=e926e9e8103e4e2498bdacd853a305300d49bb8cd20a5c2a407a6ee07c3c5aaf
+  gitlab-orbit-proto (0.137.0) sha256=3ac82777ee4915cb45eabf29fbe289d4f4b3d2e17c5e29f0018efa04059e60ba
   gitlab-policy-store (0.1.0)
   gitlab-rspec (0.1.0)
   gitlab-rspec-metrics-exporter (0.2.0) sha256=9d05ee0437d30cc59d78437e795916e13746f070ea2423e88e9325e96bd09c63
   gitlab-rspec_flaky (0.1.0)
   gitlab-safe_request_store (0.1.0)
+  gitlab-safe_string_conversion (0.1.0)
   gitlab-schema-validation (0.1.0)
   gitlab-sdk (0.3.1) sha256=48ba49084f4ab92df7c7ef9f347020d9dfdf6ed9c1e782b67264e98ffe6ea710
-  gitlab-secret_detection (0.45.0) sha256=61413bac4fb68085318d1ba0362f504a449d95886447be87eea90974b48159fc
+  gitlab-secret_detection (0.46.0) sha256=8e4d729b77b34b1925f39e08680defeb44be38a68df46d205f025893029db141
   gitlab-security_report_schemas (0.2.1.min15.0.0.max15.2.4) sha256=4a9fc031d6c5374ab2bc6a8ae82ca27659b55e5fd712b61993ae527361579d17
   gitlab-sidekiq-fetcher (0.12.1)
   gitlab-styles (14.1.0) sha256=f39bc5619636bad3690d574438d70b865f48e38d57a38d7823bdeff2a90d2d5a
@@ -3106,20 +3138,20 @@ CHECKSUMS
   gitlab-utils (0.2.0)
   gitlab_chronic_duration (0.12.0) sha256=0d766944d415b5c831f176871ee8625783fc0c5bfbef2d79a3a616f207ffc16d
   gitlab_omniauth-ldap (2.3.0) sha256=167036fe37c2711f2e1d2047260766e4c9b31ac37dfc873b101bcd4ea2a3a3b4
-  gitlab_quality-test_tooling (3.21.4) sha256=c94c2d57cf749846daf831e1541280d6a226507d9bc63a55224f7d37abf5dda5
-  gitlab_query_language (0.35.0) sha256=cec700ee09571bbe15f211a6166703746c63815ff9045d9ff6ce813d6c95af92
-  gitlab_query_language (0.35.0-aarch64-linux-gnu) sha256=756eb96cb69f8d896c617dde15508b6c595b3c2cf478f6423012c51dc71ccd88
-  gitlab_query_language (0.35.0-arm64-darwin) sha256=675a0de3a0eb3ac51483478597be32067f554f27b61a1a03c831e620dc1fd5b8
-  gitlab_query_language (0.35.0-x86_64-darwin) sha256=34688cdd220a2e0bac113bf5522bc88d5045063b78f457e1a3ba9760596d081c
-  gitlab_query_language (0.35.0-x86_64-linux-gnu) sha256=6c642690709747100783ccbcedb6811ca0e0416c30fcca04d3c360723d616093
+  gitlab_quality-test_tooling (3.22.1) sha256=8eaff0c94046d5de03a647c9baaf4ec8b34925642920d9a3aed467196c682456
+  gitlab_query_language (0.41.0) sha256=294fb98ab1dc9305b9779683c2d911901f85ce3d933c5b23564d317d56bb4d3b
+  gitlab_query_language (0.41.0-aarch64-linux-gnu) sha256=c084b8ada473652505b51706f7e3c38b3415d4b04bcf34edface7a472afcf824
+  gitlab_query_language (0.41.0-arm64-darwin) sha256=ea320b694745e9c4f71d9e81baf043226b0a032147d3302a534a2ef48596dc17
+  gitlab_query_language (0.41.0-x86_64-darwin) sha256=d3d043826165e0fa371493d04831fc450fec37ed154fbb3dde64e24b08b64a6a
+  gitlab_query_language (0.41.0-x86_64-linux-gnu) sha256=968ab88e5a82dde4522779f52df43e97451f4f3aa71c9caeb4f6f096c826842c
   globalid (1.1.0) sha256=b337e1746f0c8cb0a6c918234b03a1ddeb4966206ce288fbb57779f59b2d154f
   gon (6.6.0) sha256=4c0be4e4f05fc8eb5db5ac2f7d47ae28ee04826f2b153338f7fb03c0e8f6ecd1
   google-apis-androidpublisher_v3 (0.107.0) sha256=b8207eecc89e6a9f7ea11aa88a07bccdcae5ca90121330079db4ef4696a2f3ff
-  google-apis-cloudbilling_v1 (0.40.0) sha256=5b7b1e93946c7a4631f9eadb5ca79e1d7f760b2eaf718f069d778359bdf93268
+  google-apis-cloudbilling_v1 (0.41.0) sha256=5d82d6e8ef39023ea6e23cac66cb72a3d824517ac65be459817efb38853bfcfc
   google-apis-cloudresourcemanager_v1 (0.45.0) sha256=ea936d4d51dd0556fb93f4a78131c0441c308906bf076d543c8852dbeec27d45
   google-apis-compute_v1 (0.154.0) sha256=8209a6414ccdf0f59a13ae4d0c4cc3c021689d2839b3be086fdf2ebc357d2452
   google-apis-container_v1 (0.100.0) sha256=5a5ae56036e384830263de6d48ed9b9f9ef26818b28b6b027206432e718d1853
-  google-apis-container_v1beta1 (0.91.0) sha256=9639664bf4876059627b44e3feca67cf34bb48c3520d60fbdfc42f4f37f5c299
+  google-apis-container_v1beta1 (0.107.0) sha256=6f3c10d86b54106525cf91850fd7597b8b70852360edaab39f7a1af96c59691a
   google-apis-core (0.18.0) sha256=96b057816feeeab448139ed5b5c78eab7fc2a9d8958f0fbc8217dedffad054ee
   google-apis-dns_v1 (0.36.0) sha256=5dd273d78ab37d03d1bc07837186f79ad0399e9f2b8b1ec2629ed682ea347d47
   google-apis-iam_v1 (0.79.0) sha256=dc014a4cc18c964795f9423f13e032f30ae037ec3b4325d852dee5df67577ae8
@@ -3150,7 +3182,7 @@ CHECKSUMS
   googleapis-common-protos-types (1.23.0) sha256=992e740a523794d9fc5f29a504465d8fc737aaa16c930fe7228e3346860faf0a
   googleauth (1.14.0) sha256=62e7de11791890c3d3dc70582dfd9ab5516530e4e4f56d96451fd62c76475149
   gpgme (2.0.26) sha256=1aebfd2eb83b745341e6f416f318597568af5ad4d7d1f55bfab4f1078123abaa
-  grape (2.4.0) sha256=3d59673e80f11d49ba86270b78344e5348dc057b318c2bbc1c01f3532f9b6aec
+  grape (3.2.1) sha256=448072f55904e5a4dca2e3781f0a373942514be65402cafb6177f5bc73db1b94
   grape-entity (1.1.0) sha256=ab6a1004e57791834e8497d5e85a3c101b72144d8ca31462a26e6d0a380c3d89
   grape-path-helpers (2.1.0) sha256=908155cdc6e33fbca28bd44b4e1467d904fe36b45ef61bee62b7bfa28f5c7726
   grape-swagger (2.1.4) sha256=3279351bebafbca24e0331b9f7c6dbfefb262042a1f3d224ed41cf2be4aee35b
@@ -3191,7 +3223,7 @@ CHECKSUMS
   http-accept (1.7.0) sha256=c626860682bfbb3b46462f8c39cd470fd7b0584f61b3cc9df5b2e9eb9972a126
   http-cookie (1.0.5) sha256=73756d46c7dbdc7023deecdb8a171348ea95a1b99810b31cfe8b4fb4e9a6318f
   http-form_data (2.3.0) sha256=cc4eeb1361d9876821e31d7b1cf0b68f1cf874b201d27903480479d86448a5f3
-  httparty (0.24.2) sha256=8fca6a54aa0c4aa4303a0fd33e5e2156175d6a5334f714263b458abd7fda9c38
+  httparty (0.24.3) sha256=5c95cf29ca70d5bfd834e56140ddfca6e94166c3b870cde9c25d157cdb5a00d2
   httpclient (2.9.0) sha256=4b645958e494b2f86c2f8a2f304c959baa273a310e77a2931ddb986d83e498c8
   i18n (1.14.8) sha256=285778639134865c5e0f6269e0b818256017e8cde89993fdfcbfb64d088824a5
   i18n_data (0.13.1) sha256=e5aa99b09a69b463bb0443fc1f9540351a49f3d1541c5e91316bafa035c63f66
@@ -3206,11 +3238,11 @@ CHECKSUMS
   irb (1.18.0) sha256=de9454a0703a54704b9811a5ef31a60c86949fbf4013fcf244fabc7c775248e3
   jaeger-client (1.1.0) sha256=cb5e9b9bbee6ee8d6a82d03d947a5b04543d8c0a949c22e484254f18d8a458a8
   jaro_winkler (1.6.1) sha256=c056b61bbf7f1fc0151bde7c8f589a2d666d42d0cdb889395b9b73b328e1b393
-  jira-ruby (3.2.0) sha256=3da8fbb2e5ea9787a45bd8a27c455532a0371c808bc7ec1e5303ec3c1bf58ee9
+  jira-ruby (3.2.2) sha256=38c27ed40b75c12921f963f3614390559f8538185a00d489ba0aedde6bc3945f
   jmespath (1.6.2) sha256=238d774a58723d6c090494c8879b5e9918c19485f7e840f2c1c7532cf84ebcb1
   js-routes (2.3.7) sha256=56e97bb300f34f2c569268bf28358b7ed82f455a32975c7c7d38befa76b722ed
   js_regex (3.14.0) sha256=49547691c75cf201769f7e432fde3e2071cbd3e0c4ef42bd341e260b683350a3
-  json (2.19.2) sha256=e7e1bd318b2c37c4ceee2444841c86539bc462e81f40d134cf97826cb14e83cf
+  json (2.21.2) sha256=1f1d3b7cf2b3ba1a69beca0bb6db13d5438b80bff3cd54cdaaa620b9b07c1c6a
   json-jwt (1.16.6) sha256=ab451f9cd8743cecc4137f4170806046c1d8a6d4ee6e8570e0b5c958409b266c
   json_schemer (2.4.0) sha256=56cb6117bb5748d925b33ad3f415b513d41d25d0bbf57fe63c0a78ff05597c24
   jsonb_accessor (1.4.2) sha256=e0197ce6f13b2ef489a67aa1c63c634e8efe49553191b5e61e9e2628dd554013
@@ -3220,7 +3252,7 @@ CHECKSUMS
   kaminari-actionview (1.2.2) sha256=1330f6fc8b59a4a4ef6a549ff8a224797289ebf7a3a503e8c1652535287cc909
   kaminari-activerecord (1.2.2) sha256=0dd3a67bab356a356f36b3b7236bcb81cef313095365befe8e98057dd2472430
   kaminari-core (1.2.2) sha256=3bd26fec7370645af40ca73b9426a448d09b8a8ba7afa9ba3c3e0d39cdbb83ff
-  keela (0.4.1) sha256=bd78dc579704b2ec066de4f4f8efc9e659c0bf95fab470bf42d171bc5ee7d68b
+  keela (0.5.0) sha256=56553a9ea0fb3deddbea37ba5cd24a95ea7273ddb51ffa65cb924ff6796511a6
   knapsack (4.0.0) sha256=a9422688751989d09a40b4bf7f959a71a3bfe7bc49d3cd610c2fcfb6e45482b8
   kramdown (2.5.2) sha256=1ba542204c66b6f9111ff00dcc26075b95b220b07f2905d8261740c82f7f02fa
   kramdown-parser-gfm (1.1.0) sha256=fb39745516427d2988543bf01fc4cf0ab1149476382393e0e9c48592f6581729
@@ -3287,7 +3319,6 @@ CHECKSUMS
   netrc (0.11.0) sha256=de1ce33da8c99ab1d97871726cba75151113f117146becbe45aa85cb3dabee3f
   nio4r (2.7.5) sha256=6c90168e48fb5f8e768419c93abb94ba2b892a1d0602cb06eef16d8b7df1dca1
   nkf (0.2.0) sha256=fbc151bda025451f627fafdfcb3f4f13d0b22ae11f58c6d3a2939c76c5f5f126
-  no_proxy_fix (0.1.2) sha256=4e9b4c31bb146de7fcf347dc1087bb13ac2039b56d50aa019e61036256abcd00
   nokogiri (1.19.4) sha256=50c951611c92bca05c51411aef45f1cbc50f2821c4802758c5c6d34696533ab5
   nokogiri (1.19.4-aarch64-linux-gnu) sha256=1269fb644a6de405057a53dd5c762b1209b43ca7424f839454d3dbc677c31a8f
   nokogiri (1.19.4-arm64-darwin) sha256=a46db9853286e6597b36ebc6953817d15acf3a299583eb3f89fdc6f91dd63527
@@ -3422,6 +3453,7 @@ CHECKSUMS
   pry-byebug (3.11.0) sha256=0b0abb7d309bc7f00044d512a3c8567274f7012b944b38becc8440439a1cea72
   pry-rails (0.3.11) sha256=a69e28e24a34d75d1f60bcf241192a54253f8f7ef8a62cba1e75750a9653593d
   pry-shell (0.7.0) sha256=a8927b2d9c3e2a7477cd9f00e2aaece0759545bcee5c07e5e56ea458ce3d36a0
+  pstore (0.2.1) sha256=03904d0f2c66579e96d1e6704cdabc0c88df7ea8ed8782d9f3569f6f6c702c1a
   public_suffix (6.0.1) sha256=61d44e1cab5cbbbe5b31068481cf16976dd0dc1b6b07bd95617ef8c5e3e00c6f
   puma (8.0.2) sha256=c8ed871dfbbe66448ea9ffd46692342d9804d4071522b52b5331b7b6e7b686fb
   pyu-ruby-sasl (0.0.3.3) sha256=5683a6bc5738db5a1bf5ceddeaf545405fb241b4184dd4f2587e679a7e9497e5
@@ -3522,7 +3554,7 @@ CHECKSUMS
   rugged (1.9.6) sha256=c6e45250e51cdf19f6130d050e280ba8d6af475d4c76580f91377a59fe23d3c7
   safe_zip (0.1.0)
   safety_net_attestation (0.5.0) sha256=c8cd01dd550dbe8553862918af6355a04672db11d218ec96104ce3955293f2aa
-  sanitize (6.0.2) sha256=48c4eb8e92bb1699056b6000986ac50fc9df82f458a941abf2c4d6759bccd5cf
+  sanitize (7.0.0) sha256=269d1b9d7326e69307723af5643ec032ff86ad616e72a3b36d301ac75a273984
   sass-embedded (1.77.5) sha256=a2a6adc4ce695ece780f40388d207de396e5091ddd28767440c7907a4501beda
   sass-embedded (1.77.5-aarch64-linux-gnu) sha256=c84eda6b86669a15695d9a7ddbc7a6e3cb706735d17fe37c5c4e1c584d467534
   sass-embedded (1.77.5-arm64-darwin) sha256=a6a524aefe8b181c55d5f11c26b2329a06e20de32180f18904fc8488b89bdb36
@@ -3541,13 +3573,12 @@ CHECKSUMS
   shellany (0.0.1) sha256=0e127a9132698766d7e752e82cdac8250b6adbd09e6c0a7fbbb6f61964fedee7
   shoulda-matchers (6.4.0) sha256=9055bb7f4bb342125fb860809798855c630e05ef5e75837b3168b8e6ee1608b0
   sidekiq (7.3.9)
-  sidekiq-cron (2.3.1) sha256=96ab3da372289a30dc744c1daa2ae2e85960b2444a6f6ed68df1ff7882c44aac
+  sidekiq-cron (2.4.0) sha256=25595c5aee0c16d13a89466e5108af047fa4cfbf388199b39e1a600ca39472d4
   sigdump (0.2.5) sha256=bb706c1cce70458b285d2c3a57121e801ccb79f68be7f7377692eb40b5437242
   signet (0.19.0) sha256=537f3939f57f141f691e6069a97ec40f34fadafc4c7e5ba94edb06cf4350dd31
   simple_po_parser (1.1.6) sha256=122687d44d3de516a0e69e2f383a4180f5015e8c5ed5a7f2258f2b376f64cbf3
-  simplecov (0.22.0) sha256=fe2622c7834ff23b98066bb0a854284b2729a569ac659f82621fc22ef36213a5
-  simplecov-cobertura (3.1.0) sha256=6d7f38aa32c965ca2174b2e5bd88cb17138eaf629518854976ac50e628925dc5
-  simplecov-html (0.12.3) sha256=4b1aad33259ffba8b29c6876c12db70e5750cb9df829486e4c6e5da4fa0aa07b
+  simplecov (1.3.0) sha256=d9886307863c1ead47657dcbed869bfffd82318808b09014d8f0ff77dcfe7492
+  simplecov-cobertura (4.0.0) sha256=e4fb3159b1ecea545b44f5452a8611305323e78ad23eae8aed35924d072e01ea
   simplecov-lcov (0.8.0) sha256=0115f31cb7ef5ec4334f5d9382c67fd43de2e5270e21b65bfc693da82dd713c1
   simplecov_json_formatter (0.1.4) sha256=529418fbe8de1713ac2b2d612aa3daa56d316975d307244399fa4838c601b428
   simpleidn (0.2.3) sha256=08ce96f03fa1605286be22651ba0fc9c0b2d6272c9b27a260bc88be05b0d2c29
@@ -3597,7 +3628,7 @@ CHECKSUMS
   timeout (0.6.1) sha256=78f57368a7e7bbadec56971f78a3f5ecbcfb59b7fcbb0a3ed6ddc08a5094accb
   timfel-krb5-auth (0.8.3) sha256=ab388c9d747fa3cd95baf2cc1c03253e372d8c680adcc543670f4f099854bb80
   tins (1.31.1) sha256=51c4a347c25c630d310cbc2c040ffb84e266c8227f2ade881f1130ee4f9fbecf
-  toml-rb (4.1.0) sha256=14456ec4549e4703881bf04b83a56f3264ef99884880092d83c98a2058d95846
+  toml-rb (4.2.1) sha256=e6c40e27905e86a7d38cc252eb4bc12d72c61576c826a358390c30f5de0b9dbb
   tomlrb (1.3.0) sha256=68666bf53fa70ba686a48a7435ce7e086f5227c58c4c993bd9792f4760f2a503
   toon-ruby (0.1.1) sha256=c0395be95161f3fe2487888b4172cc6ecafdbbbb9aa2a580a0dc2d7563458428
   tpm-key_attestation (0.14.1) sha256=7fd4e4653a7afd0a386632ddfb05d10ecfdd47678299c5e69165bc9ae111193f
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix b/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
index 018095032d9b..dc3640c0deac 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
@@ -9,10 +9,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15akjgqzvzqqv85cn1dx1igi7vkp7jj8fpbszq32ry5xvm5aj11j";
+      sha256 = "0wlimhbd57rmf22g2vg714ygm1jymba1i0mkv3qqq4ls247cfkxk";
       type = "gem";
     };
-    version = "2.0.34";
+    version = "2.0.35";
   };
   action_dispatch-draw_all = {
     dependencies = [ "actionpack" ];
@@ -1496,6 +1496,7 @@ src: {
   };
   danger = {
     dependencies = [
+      "base64"
       "claide"
       "claide-plugins"
       "colored2"
@@ -1505,23 +1506,21 @@ src: {
       "git"
       "kramdown"
       "kramdown-parser-gfm"
-      "no_proxy_fix"
       "octokit"
+      "pstore"
       "terminal-table"
     ];
     groups = [
-      "danger"
-      "default"
       "development"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "104x4p9rmk8frf4l858p171vjaif7mqgxspx61d26c0hfg355ra3";
+      sha256 = "1dq60p7746izpcwpfp3zlmv3ryzwdsbrwr654bfpmwp9v07qf6ya";
       type = "gem";
     };
-    version = "9.4.2";
+    version = "9.6.1";
   };
   danger-gitlab = {
     dependencies = [
@@ -1529,17 +1528,16 @@ src: {
       "gitlab"
     ];
     groups = [
-      "danger"
       "development"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1a530kx5s5rbx5yx3jqay56lkksqh0yj468hcpg16faiyv8dfza9";
+      sha256 = "033w7rrm6sdp3f5fha4x6ycd657gliq61p4sb2zxqkk3imvpxvm1";
       type = "gem";
     };
-    version = "8.0.0";
+    version = "10.0.0";
   };
   database_cleaner-active_record = {
     dependencies = [
@@ -1638,10 +1636,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1shy6rlipg6q5f42z1h77hagdax4269k2p3qjzg4n5r6lxfp1azr";
+      sha256 = "01fdj3c39whf7xhpb93c0pabihrw849d50s91xczp3pj0hvrxldd";
       type = "gem";
     };
-    version = "2.1.0";
+    version = "2.2.0";
   };
   derailed_benchmarks = {
     dependencies = [
@@ -1677,10 +1675,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qhq76kly6jmdlhip16dzcyaa181h719zm3vnqdwzdbm6arbnnf5";
+      sha256 = "14y9gcdb5wz8mii123rzhykj95svslhq25wmc9lrm48riljvw6dp";
       type = "gem";
     };
-    version = "0.5.4";
+    version = "0.5.5";
   };
   device_detector = {
     groups = [ "default" ];
@@ -1733,10 +1731,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1d5day3h573faxsy24h9pbidjm04hs4ql8qxi1wdmrwsbcxs5qq9";
+      sha256 = "11i06910z2sjjr1r7s1mdd86s77ar6gvn5523mszlbhb3ny0xxw2";
       type = "gem";
     };
-    version = "6.4.0";
+    version = "6.4.1";
   };
   diff-lcs = {
     groups = [
@@ -1782,21 +1780,6 @@ src: {
     };
     version = "0.6.5";
   };
-  docile = {
-    groups = [
-      "coverage"
-      "default"
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1lxqxgq71rqwj1lpl9q1mbhhhhhhdkkj7my341f2889pwayk85sz";
-      type = "gem";
-    };
-    version = "1.4.0";
-  };
   domain_name = {
     dependencies = [ "unf" ];
     groups = [ "default" ];
@@ -1814,10 +1797,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dk37d3fcg34g4ii5cmycf4a5yz76crl5z4164ggasyb7lxhbbgd";
+      sha256 = "02yrqnzjj5b7gq3qa4k8iajw2kwr7h3fh21ds15ljd6ibcij1lg6";
       type = "gem";
     };
-    version = "5.9.0";
+    version = "5.9.3";
   };
   doorkeeper-device_authorization_grant = {
     dependencies = [ "doorkeeper" ];
@@ -1840,10 +1823,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1cvyxkx8rf8qj3a9dl2dqg014an570gcs35hfiqhw2p6pckzg2gn";
+      sha256 = "00pv5v0zk2wxg2bh3zwwirmljqbyfypnk6ff2qmyzprg7rbyb0hk";
       type = "gem";
     };
-    version = "1.9.0";
+    version = "1.10.5";
   };
   dotenv = {
     groups = [ "default" ];
@@ -1880,6 +1863,24 @@ src: {
     };
     version = "1.0.0";
   };
+  dry-configurable = {
+    dependencies = [
+      "dry-core"
+      "zeitwerk"
+    ];
+    groups = [
+      "default"
+      "development"
+      "test"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1kkk3fs22ndslgihxwm6rwr0y03rvccljmhz6vpm65q87iginpg3";
+      type = "gem";
+    };
+    version = "1.4.0";
+  };
   dry-core = {
     dependencies = [
       "concurrent-ruby"
@@ -2285,10 +2286,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0y7j6yzv07zggic6g0p2v1ivnvkzsbqjnfdl4215qqb6cxz290hq";
+      sha256 = "0vmb5wpiz7mf2r6vjvhvfp38rrfvqjzmv7m3max0s6v28j641d4v";
       type = "gem";
     };
-    version = "2.14.3";
+    version = "2.14.4";
   };
   faraday-follow_redirects = {
     dependencies = [ "faraday" ];
@@ -2584,10 +2585,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jpc1vkwvdg4nn69fw2xy6bv9fqmzibgxc0i6b5fp24k5xbv04vv";
+      sha256 = "105s0mipgw9kl04f3j6hp8hcjk1wcpnk86acp9j4wr0hybpv8xr1";
       type = "gem";
     };
-    version = "3.33.3";
+    version = "3.33.4";
   };
   fog-core = {
     dependencies = [
@@ -2857,18 +2858,18 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0qgfh3y16f34y9764xlq8m26yafmv4h4gld6cnnnrwpq8w4gz4aj";
+      sha256 = "0rdgh1q747kfhn9l4frdwhpjaaz99zqkfgjd40fjb1az0rwq2l51";
       type = "gem";
     };
-    version = "19.2.0";
+    version = "19.4.0";
   };
   gitlab = {
     dependencies = [
+      "base64"
       "httparty"
       "terminal-table"
     ];
     groups = [
-      "danger"
       "default"
       "development"
       "test"
@@ -2876,10 +2877,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ycnjjk1im5a82k02avix7c5c87vrkl87gsghgq29g2x34z5wr1z";
+      sha256 = "19b3c3b6ffxwp28svmbq3pzd0akbcl56rs1526m0gbpml5kgiqaa";
       type = "gem";
     };
-    version = "4.19.0";
+    version = "6.1.0";
   };
   gitlab-active-context = {
     dependencies = [
@@ -2934,6 +2935,21 @@ src: {
     };
     version = "0.0.1";
   };
+  gitlab-banzai = {
+    dependencies = [
+      "activesupport"
+      "html-pipeline"
+      "nokogiri"
+      "re2"
+    ];
+    groups = [ "monorepo" ];
+    platforms = [ ];
+    source = {
+      path = "${src}/gems/gitlab-banzai";
+      type = "path";
+    };
+    version = "0.1.0";
+  };
   gitlab-bitbucket = {
     dependencies = [
       "activesupport"
@@ -3006,10 +3022,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0zdnq4xc1n0d8mvsarh96g7x6f5jlgy42bwkidfzdfr56z0yzb6d";
+      sha256 = "07jpqwg30zfj91dkgn8grwiqn30ffxla07nk6zgshsyjwwy3xja6";
       type = "gem";
     };
-    version = "1.53.0";
+    version = "1.54.0";
   };
   gitlab-configs = {
     dependencies = [ "activesupport" ];
@@ -3138,10 +3154,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wg79dzmxhqlqnx2lijfa9d9r514chk7bkqvv1hgcmnxhrn3gi3d";
+      sha256 = "0n7a980f9xha5yj6n734nq8836b78c9q7n2qdhhw5kydfwlw5sfn";
       type = "gem";
     };
-    version = "1.2.0";
+    version = "2.1.0";
   };
   gitlab-glfm-markdown = {
     dependencies = [ "rb_sys" ];
@@ -3149,10 +3165,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "09mlh4441z8dl1h89aakm5imvpmr5sd66mqal5rzdg1cqjq2b5ic";
+      sha256 = "0imfwy8prk6awkfvx5kvm7jgibi6nd419449ixh6wkck194kr1ah";
       type = "gem";
     };
-    version = "0.0.43";
+    version = "0.0.45";
   };
   gitlab-grape-openapi = {
     dependencies = [
@@ -3164,10 +3180,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1s4ng0956hkjpbm4fif414zgd9zfaa6bf6s3v6pg4rxm267v11c0";
+      sha256 = "007bd0cyhw5wp28ky22rf1lf0hq9qiaasq4v7ald8nigx9634ppf";
       type = "gem";
     };
-    version = "0.5.0";
+    version = "0.8.0";
   };
   gitlab-housekeeper = {
     dependencies = [
@@ -3246,15 +3262,16 @@ src: {
       "pg_query"
       "prometheus-client-mmap"
       "redis"
+      "thrift"
     ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "162bdk0lr1p76pxawx32n6mx7wmsrca7wk0zf48njfmraid3mhn1";
+      sha256 = "02kzxqqhyxg207br0z77p6m806xknh9wgnzb7gnxpj3ljnw9d38l";
       type = "gem";
     };
-    version = "5.0.1";
+    version = "5.5.0";
   };
   gitlab-license = {
     groups = [ "default" ];
@@ -3300,6 +3317,19 @@ src: {
     };
     version = "2.2.0";
   };
+  gitlab-mfe = {
+    dependencies = [
+      "activesupport"
+      "gitlab-utils"
+    ];
+    groups = [ "monorepo" ];
+    platforms = [ ];
+    source = {
+      path = "${src}/gems/gitlab-mfe";
+      type = "path";
+    };
+    version = "0.1.0";
+  };
   gitlab-net-dns = {
     dependencies = [ "logger" ];
     groups = [ "default" ];
@@ -3317,10 +3347,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1bss7iyf0vks80m5q2njijxlj39h0nim7n5cpnc28kiy23lfj9p9";
+      sha256 = "1fk0kq2h9ylf07q2jpkww79b7x6li7ignadzx92wn5a9xrvjgj1s";
       type = "gem";
     };
-    version = "0.105.2";
+    version = "0.137.0";
   };
   gitlab-policy-store = {
     dependencies = [ "gitlab-glaz" ];
@@ -3394,6 +3424,15 @@ src: {
     };
     version = "0.1.0";
   };
+  gitlab-safe_string_conversion = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      path = "${src}/gems/gitlab-safe_string_conversion";
+      type = "path";
+    };
+    version = "0.1.0";
+  };
   gitlab-schema-validation = {
     dependencies = [
       "diffy"
@@ -3436,10 +3475,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1z2rh6s782d9xs3vwiv4i2arsi2aa0pkd80vilqqb05n9yn3nhb1";
+      sha256 = "0hdikl196n02bwh6vx4dlqwbwi7bxw6nh24yycjijjxkfydp4kcf";
       type = "gem";
     };
-    version = "0.45.0";
+    version = "0.46.0";
   };
   gitlab-security_report_schemas = {
     dependencies = [
@@ -3570,6 +3609,7 @@ src: {
     dependencies = [
       "activesupport"
       "amatch"
+      "csv"
       "fog-google"
       "gitlab"
       "http"
@@ -3588,10 +3628,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "19fxynmkfzag49akmilvgm82d8nnh0959q9iz3d4d63lrxbjsk69";
+      sha256 = "0mi4d1n1jrylmsixj819chjlkcy89spvmja7lq1xxma6834z1bwf";
       type = "gem";
     };
-    version = "3.21.4";
+    version = "3.22.1";
   };
   gitlab_query_language = {
     dependencies = [ "rb_sys" ];
@@ -3599,10 +3639,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "14mgjmn3v0ffysgms17rby0n6v3l0dkid9hiy8avw6sp17p01iyf";
+      sha256 = "0fsdpdb7scadaqimng4k7p78a7wh27cw50wnfywhb4ywn65bjkr9";
       type = "gem";
     };
-    version = "0.35.0";
+    version = "0.41.0";
   };
   globalid = {
     dependencies = [ "activesupport" ];
@@ -3652,10 +3692,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0s1jz6ymk0vpkl38ywdg5q5pczqxkskmrnzaz4qlcykcjj9iwysv";
+      sha256 = "1z7w7f2kiyvyh5cy8ny6g98j9n53fb5ndb1wwak3w0irxzldd0jx";
       type = "gem";
     };
-    version = "0.40.0";
+    version = "0.41.0";
   };
   google-apis-cloudresourcemanager_v1 = {
     dependencies = [ "google-apis-core" ];
@@ -3700,10 +3740,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16f2ylvlyby4vzxn03ajqd4bnd6gcz5gxqs4gdi5jq47yi5ncfcn";
+      sha256 = "06k9b5ngj6kskyrsmvb04f2p12vvb7bhz1cirwjna42ldgc10g3g";
       type = "gem";
     };
-    version = "0.91.0";
+    version = "0.107.0";
   };
   google-apis-core = {
     dependencies = [
@@ -4064,6 +4104,7 @@ src: {
   grape = {
     dependencies = [
       "activesupport"
+      "dry-configurable"
       "dry-types"
       "mustermann-grape"
       "rack"
@@ -4077,10 +4118,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1v3akcpm7wq13jy2p31igc2xqj2k9qs7h2r7hsx4j7gih0z6fn9x";
+      sha256 = "150vvdrvrxbpc7xwl0jlwr5m2hir6w51yy73lbfa9r84b7sp5024";
       type = "gem";
     };
-    version = "2.4.0";
+    version = "3.2.1";
   };
   grape-entity = {
     dependencies = [ "activesupport" ];
@@ -4581,19 +4622,17 @@ src: {
       "multi_xml"
     ];
     groups = [
-      "danger"
       "default"
       "development"
-      "monorepo"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0f4wv9zvv2j57ck19xrladm5s5sn45g3xlqg78qa8jhcm9a6mjlg";
+      sha256 = "1lh0bbdpq5axqblwsw5qqdk43sd6zkfl0qg56kcbzmbhr8lwz5aw";
       type = "gem";
     };
-    version = "0.24.2";
+    version = "0.24.3";
   };
   httpclient = {
     dependencies = [ "mutex_m" ];
@@ -4796,10 +4835,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1scfyldkrv03acgfriwbh0f3g81jam2pr8nqbfj8g5zawnrgpa1x";
+      sha256 = "0pwlqdmxxv8apa4x802s30w8b7smj11n3wv3z4hjkhbm1ga7xhiq";
       type = "gem";
     };
-    version = "3.2.0";
+    version = "3.2.2";
   };
   jmespath = {
     groups = [ "default" ];
@@ -4842,19 +4881,17 @@ src: {
   };
   json = {
     groups = [
-      "danger"
       "default"
       "development"
-      "monorepo"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1kw39sqnr0lprwsd2h0zx1ic96skhqf88i14xv7c8drcicqvvqg7";
+      sha256 = "0shwgjqbj856mb6m9kgkpy08nhym2gdvc2yaprlimfmky9y3n78z";
       type = "gem";
     };
-    version = "2.19.2";
+    version = "2.21.2";
   };
   json-jwt = {
     dependencies = [
@@ -4999,10 +5036,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "12ynwxgbqwfi8azp1d7sjnzw0ng6r7pzix74dl3frch4jxbxqy5x";
+      sha256 = "19hicmwzckwjrdjzl7xmvmrp5slm9b95rfipxbdysggvl2g3lman";
       type = "gem";
     };
-    version = "0.4.1";
+    version = "0.5.0";
   };
   knapsack = {
     dependencies = [ "rake" ];
@@ -5922,19 +5959,6 @@ src: {
     };
     version = "0.2.0";
   };
-  no_proxy_fix = {
-    groups = [
-      "default"
-      "development"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "006dmdb640v1kq0sll3dnlwj1b0kpf3i1p27ygyffv8lpcqlr6sf";
-      type = "gem";
-    };
-    version = "0.1.2";
-  };
   nokogiri = {
     dependencies = [
       "mini_portile2"
@@ -7638,6 +7662,20 @@ src: {
     };
     version = "0.7.0";
   };
+  pstore = {
+    groups = [
+      "default"
+      "development"
+      "test"
+    ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "06icf1n6z7snygcq51zdm1zdz20cpkd4qw76s6b9wmv65h7lv403";
+      type = "gem";
+    };
+    version = "0.2.1";
+  };
   public_suffix = {
     groups = [
       "danger"
@@ -9024,10 +9062,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1kymrjdpbmn4yaml3aaqyj1dzj8gqmm9h030dc2rj5mvja7fpi28";
+      sha256 = "111r4xdcf6ihdnrs6wkfc6nqdzrjq0z69x9sf83r7ri6fffip796";
       type = "gem";
     };
-    version = "6.0.2";
+    version = "7.0.0";
   };
   sass-embedded = {
     dependencies = [
@@ -9231,10 +9269,10 @@ src: {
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
   sigdump = {
     groups = [
@@ -9282,23 +9320,17 @@ src: {
     version = "1.1.6";
   };
   simplecov = {
-    dependencies = [
-      "docile"
-      "simplecov-html"
-      "simplecov_json_formatter"
-    ];
     groups = [
-      "coverage"
       "development"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "198kcbrjxhhzca19yrdcd6jjj9sb51aaic3b0sc3pwjghg3j49py";
+      sha256 = "14klzvf7gzzhv0a91c08i0qq5zgzkf3fvjvxcm3ss7iwhq3n726r";
       type = "gem";
     };
-    version = "0.22.0";
+    version = "1.3.0";
   };
   simplecov-cobertura = {
     dependencies = [
@@ -9306,32 +9338,16 @@ src: {
       "simplecov"
     ];
     groups = [
-      "coverage"
-      "development"
-      "test"
-    ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1iaxj8lfcl5cfr4qa64mcapqw4qprf4bvrdjfhhwlrf96am3hzvd";
-      type = "gem";
-    };
-    version = "3.1.0";
-  };
-  simplecov-html = {
-    groups = [
-      "coverage"
-      "default"
       "development"
       "test"
     ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0yx01bxa8pbf9ip4hagqkp5m0mqfnwnw2xk8kjraiywz4lrss6jb";
+      sha256 = "1sh15q3lv4imxn5awgnjibkj6lrh2632ligm8idm9spcn5ck3yz4";
       type = "gem";
     };
-    version = "0.12.3";
+    version = "4.0.0";
   };
   simplecov-lcov = {
     groups = [
@@ -10002,14 +10018,17 @@ src: {
       "citrus"
       "racc"
     ];
-    groups = [ "default" ];
+    groups = [
+      "default"
+      "monorepo"
+    ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0ijqv5c212n9hcnhk028i2cyyr1jdyjq6jzh3f406iwyak26wi8l";
+      sha256 = "1fwx1gggac0c75ca69n8fqawcwidq55ynln2ik9sg1jyj0khxi76";
       type = "gem";
     };
-    version = "4.1.0";
+    version = "4.2.1";
   };
   tomlrb = {
     groups = [ "default" ];
