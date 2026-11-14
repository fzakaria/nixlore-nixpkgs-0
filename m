From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: 19.5.4 -> 19.5.5
Date: Sat, 14 Nov 2026 09:54:58 +0000
Message-ID: <588049.patch.aedb1d2be38f@nixpkgs.nixlore.dev>
In-Reply-To: <588049@nixpkgs.nixlore.dev>
References: <588049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588049/commits/aedb1d2be38fb1f2bcd73dea24cb594264ddeb80
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/gitlab-org/gitlab/-/blob/v19.5.5-ee/CHANGELOG.md

(cherry picked from commit eb54bab7dd08b7dd29b2160f3929036c4722f8c8)
---
 pkgs/by-name/gi/gitaly/package.nix              |  4 ++--
 pkgs/by-name/gi/gitlab-pages/package.nix        |  4 ++--
 pkgs/by-name/gi/gitlab/data.json                | 14 +++++++-------
 .../gi/gitlab/gitlab-workhorse/default.nix      |  4 ++--
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile          |  2 +-
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock     | 17 ++++++++---------
 pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix       | 17 +++++++----------
 7 files changed, 29 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/gi/gitaly/package.nix b/pkgs/by-name/gi/gitaly/package.nix
index 7b57245d82b0..94416a252dc4 100644
--- a/pkgs/by-name/gi/gitaly/package.nix
+++ b/pkgs/by-name/gi/gitaly/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "19.5.4";
+  version = "19.5.5";
   package_version = "v${lib.versions.major version}";
   gitaly_package = "gitlab.com/gitlab-org/gitaly/${package_version}";
 
@@ -21,7 +21,7 @@ let
       owner = "gitlab-org";
       repo = "gitaly";
       rev = "v${version}";
-      hash = "sha256-BLxEVHKmHR2yM/LoHK8o33IwfFsb5niy1SKJwI8UYhA=";
+      hash = "sha256-fl8XICZIXfyZPHozlhvyQiU2qxWFdB2wSJP+zK4yZdk=";
     };
 
     vendorHash = "sha256-oQwSX0FZ38ahGoaPf3cEL/lkkbXictNP4ZK0AEojfjY=";
diff --git a/pkgs/by-name/gi/gitlab-pages/package.nix b/pkgs/by-name/gi/gitlab-pages/package.nix
index 35da096b2ceb..3dd3eaf5088d 100644
--- a/pkgs/by-name/gi/gitlab-pages/package.nix
+++ b/pkgs/by-name/gi/gitlab-pages/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-pages";
-  version = "19.5.4";
+  version = "19.5.5";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-pages";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rAjg3jNT93lt981zI6lXA167ZyHNRUMsm3PpfnefFII=";
+    hash = "sha256-HeoqUrQDZY1mTc0wusDhydCRLHZ4cJ5Jd5x6GEAkzxE=";
   };
 
   vendorHash = "sha256-oOTts4+u+bGGldUtXofoSqUY1XjLb+TjrsIL5tDNeic=";
diff --git a/pkgs/by-name/gi/gitlab/data.json b/pkgs/by-name/gi/gitlab/data.json
index aa747710e6bb..211be52c89c2 100644
--- a/pkgs/by-name/gi/gitlab/data.json
+++ b/pkgs/by-name/gi/gitlab/data.json
@@ -1,17 +1,17 @@
 {
-  "version": "19.5.4",
-  "repo_hash": "sha256-uxn4WleWuaLbfdnY6cUFBs49W2Pyt5nVGojTrWpZA3c=",
+  "version": "19.5.5",
+  "repo_hash": "sha256-wePe17Gj99BgueQ3pBUkMSMMNdqBQSoOk5TprpzPXHs=",
   "yarn_hash": "sha256-Rr5LDzycTsW/zBlk3esuzPnHeK42KcK4ZIFGY/n2bt0=",
   "frontend_islands_yarn_hash": "sha256-EvGQin+5DqqIgM36jlVkVI49WcJzVvceYnkSS9ybfcY=",
   "owner": "gitlab-org",
   "repo": "gitlab",
-  "rev": "v19.5.4-ee",
+  "rev": "v19.5.5-ee",
   "passthru": {
-    "GITALY_SERVER_VERSION": "19.5.4",
-    "GITLAB_KAS_VERSION": "19.5.4",
-    "GITLAB_PAGES_VERSION": "19.5.4",
+    "GITALY_SERVER_VERSION": "19.5.5",
+    "GITLAB_KAS_VERSION": "19.5.5",
+    "GITLAB_PAGES_VERSION": "19.5.5",
     "GITLAB_SHELL_VERSION": "14.58.0",
     "GITLAB_ELASTICSEARCH_INDEXER_VERSION": "5.14.17",
-    "GITLAB_WORKHORSE_VERSION": "19.5.4"
+    "GITLAB_WORKHORSE_VERSION": "19.5.5"
   }
 }
diff --git a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
index 5ffb66e337c7..6756621f27f1 100644
--- a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
@@ -10,7 +10,7 @@ in
 buildGoModule (finalAttrs: {
   pname = "gitlab-workhorse";
 
-  version = "19.5.4";
+  version = "19.5.5";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/workhorse";
 
-  vendorHash = "sha256-Z/B9E46grKr4Ei2+wHFGTc7xQ10du8wg6bfn4MTVT58=";
+  vendorHash = "sha256-CeKCuEREgW1Pjo2HHpUNKN2L/DJBbp35pRJiEbNrrPc=";
   buildInputs = [ git ];
   ldflags = [ "-X main.Version=${finalAttrs.version}" ];
   doCheck = false;
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
index 6676ceddefbb..84e338c6308b 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
@@ -687,7 +687,7 @@ gem 'gitaly', '~> 19.4.0', feature_category: :gitaly
 gem 'gitlab-kas-grpc', '~> 19.4.0-rc1', feature_category: :deployment_management
 
 # Knowledge Graph GRPC protocol definitions
-gem 'gitlab-orbit-proto', '~> 0.137.0', feature_category: :knowledge_graph
+gem 'gitlab-orbit-proto', '~> 0.156.0', feature_category: :knowledge_graph
 
 gem 'grpc', '~> 1.81.0', feature_category: :shared # rubocop:todo Gemfile/MissingFeatureCategory -- https://gitlab.com/gitlab-org/gitlab/-/issues/581839
 
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
index f4ae1d13d6b6..8e4e3cdb9548 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
@@ -961,7 +961,7 @@ GEM
       wikicloth (= 0.8.1)
     gitlab-net-dns (0.15.0)
       logger
-    gitlab-orbit-proto (0.137.0)
+    gitlab-orbit-proto (0.156.0)
       grpc (~> 1.0)
     gitlab-rspec-metrics-exporter (0.2.0)
       logger (>= 1.4, < 2.0)
@@ -1525,9 +1525,8 @@ GEM
       plist (~> 3.1)
       train-core
       wmi-lite (~> 1.0)
-    oj (3.17.6)
+    oj (3.17.8)
       bigdecimal (>= 3.0)
-      ostruct (>= 0.2)
     oj-introspect (0.9.0)
       oj (>= 3.16.16)
     omniauth (2.1.4)
@@ -1829,9 +1828,9 @@ GEM
       matrix (~> 0.4.2)
       prawn (>= 0.11.1, < 3)
       rexml (>= 3.3.9, < 4)
-    premailer (1.23.0)
+    premailer (1.27.0)
       addressable
-      css_parser (>= 1.12.0)
+      css_parser (>= 1.19.0)
       htmlentities (>= 4.0.0)
     premailer-rails (1.12.0)
       actionmailer (>= 3)
@@ -2595,7 +2594,7 @@ DEPENDENCIES
   gitlab-markup (~> 2.2.0)
   gitlab-mfe!
   gitlab-net-dns (~> 0.15.0)
-  gitlab-orbit-proto (~> 0.137.0)
+  gitlab-orbit-proto (~> 0.156.0)
   gitlab-policy-store!
   gitlab-rspec!
   gitlab-rspec-metrics-exporter (~> 0.2.0)
@@ -3120,7 +3119,7 @@ CHECKSUMS
   gitlab-markup (2.2.0) sha256=a6f494202983262961e8a68f95018a8f971aaa60f396552337e0fb910f6e68d7
   gitlab-mfe (0.1.0)
   gitlab-net-dns (0.15.0) sha256=d229aae205055b86b2ad166981257eb589ce6d6a146aa79b3ea2b1e5d9741f46
-  gitlab-orbit-proto (0.137.0) sha256=3ac82777ee4915cb45eabf29fbe289d4f4b3d2e17c5e29f0018efa04059e60ba
+  gitlab-orbit-proto (0.156.0) sha256=8698543385380bc4bafb885d71a8d1bb3f31a966bd6f3d54c6c36006672be1ba
   gitlab-policy-store (0.1.0)
   gitlab-rspec (0.1.0)
   gitlab-rspec-metrics-exporter (0.2.0) sha256=9d05ee0437d30cc59d78437e795916e13746f070ea2423e88e9325e96bd09c63
@@ -3332,7 +3331,7 @@ CHECKSUMS
   observer (0.1.2) sha256=d8a3107131ba661138d748e7be3dbafc0d82e732fffba9fccb3d7829880950ac
   octokit (9.2.0) sha256=4fa47ff35ce654127edf2c836ab9269bcc8829f5542dc1e86871f697ce7f4316
   ohai (19.1.40) sha256=ea9ace2ebac2a193061315c39e49f63f3304b8ae56ecbd3daa005149d195ed7b
-  oj (3.17.6) sha256=f511257e01a12030c3ceb8023cd2e96fca924ea9c741f57ea366816f1fd8e68c
+  oj (3.17.8) sha256=6a2d9b93ef289cba6abf8c33173c72920d8dac2799bd89f73c3539947a730306
   oj-introspect (0.9.0) sha256=b7af4974654e8733902bb7707ec96155c1c577d0ba2564eb1d72cd091546834f
   omniauth (2.1.4) sha256=42a05b0496f0d22e1dd85d42aaf602f064e36bb47a6826a27ab55e5ba608763c
   omniauth-alicloud (3.0.0) sha256=9c5c4f3abb40d774b946015f177d503fbde99b2b57c0858284c25cc39369013e
@@ -3438,7 +3437,7 @@ CHECKSUMS
   pp (0.6.3) sha256=2951d514450b93ccfeb1df7d021cae0da16e0a7f95ee1e2273719669d0ab9df6
   prawn (2.5.0) sha256=f4e20e3b4f30bf5b9ae37dad15eb421831594553aa930b2391b0fa0a99c43cb6
   prawn-svg (0.37.0) sha256=271bdd032c066777b2e76fe971b570e24cb6f4890d5658588106e8aa5b6e2830
-  premailer (1.23.0) sha256=f0d7f6ba299559c96ddf982aa5263f85e5617c86437c8d8ffff120813b2d7efb
+  premailer (1.27.0) sha256=0fe2348cd82738855c482b31c915a06ecb1d3ad004578c19042905196ddbd1e7
   premailer-rails (1.12.0) sha256=c13815d161b9bc7f7d3d81396b0bb0a61a90fa9bd89931548bf4e537c7710400
   prettyprint (0.2.0) sha256=2bc9e15581a94742064a3cc8b0fb9d45aae3d03a1baa6ef80922627a0766f193
   prime (0.1.3) sha256=baf031c50d6ce923594913befc8ac86a3251bffb9d6a5e8b03687962054e53e3
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix b/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
index dc3640c0deac..86e0f1c9c1b5 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
@@ -3347,10 +3347,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1fk0kq2h9ylf07q2jpkww79b7x6li7ignadzx92wn5a9xrvjgj1s";
+      sha256 = "1fp15dkhcq63qra3svxxcslk2gxvs6l72pc8zfxc82rqhlrm9646";
       type = "gem";
     };
-    version = "0.137.0";
+    version = "0.156.0";
   };
   gitlab-policy-store = {
     dependencies = [ "gitlab-glaz" ];
@@ -6116,10 +6116,7 @@ src: {
     version = "19.1.40";
   };
   oj = {
-    dependencies = [
-      "bigdecimal"
-      "ostruct"
-    ];
+    dependencies = [ "bigdecimal" ];
     groups = [
       "default"
       "monorepo"
@@ -6127,10 +6124,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1376v0gnz0b6ldzgahf7m5795jkgx793q0mqrv1k085105z2a4gm";
+      sha256 = "01h3fdx98f9m7kvqkgcr4yn8s3cjf8y1fcwcpxmbm718xy9rnbba";
       type = "gem";
     };
-    version = "3.17.6";
+    version = "3.17.8";
   };
   oj-introspect = {
     dependencies = [ "oj" ];
@@ -7494,10 +7491,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yvy5lxq287izy7qsz23hry63rc57wkaaalqvxnwjncm56xgdmzh";
+      sha256 = "1ryivdnij1990hcqqmq4s0x1vjvfl0awjc9b91f8af17v2639qhg";
       type = "gem";
     };
-    version = "1.23.0";
+    version = "1.27.0";
   };
   premailer-rails = {
     dependencies = [
