From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: 19.5.8 -> 19.5.9
Date: Thu, 26 Nov 2026 08:13:53 +0000
Message-ID: <593486.patch.ba77cea15ad2@nixpkgs.nixlore.dev>
In-Reply-To: <593486@nixpkgs.nixlore.dev>
References: <593486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593486/commits/ba77cea15ad28a0533699d7d451013fe41006cd5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/gitlab-org/gitlab/-/blob/v19.5.9-ee/CHANGELOG.md

(cherry picked from commit c5986b8fd298d6249ed8379bf7855820d7ff6bbe)
---
 pkgs/by-name/gi/gitaly/package.nix                 |  4 ++--
 pkgs/by-name/gi/gitlab-pages/package.nix           |  4 ++--
 pkgs/by-name/gi/gitlab/data.json                   | 14 +++++++-------
 .../by-name/gi/gitlab/gitlab-workhorse/default.nix |  2 +-
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile             |  2 +-
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock        | 10 +++++-----
 pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix          |  8 ++++----
 7 files changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/gi/gitaly/package.nix b/pkgs/by-name/gi/gitaly/package.nix
index c8b308368c7b..3ae5557f2c8b 100644
--- a/pkgs/by-name/gi/gitaly/package.nix
+++ b/pkgs/by-name/gi/gitaly/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "19.5.8";
+  version = "19.5.9";
   package_version = "v${lib.versions.major version}";
   gitaly_package = "gitlab.com/gitlab-org/gitaly/${package_version}";
 
@@ -21,7 +21,7 @@ let
       owner = "gitlab-org";
       repo = "gitaly";
       rev = "v${version}";
-      hash = "sha256-0k3Ga8ZMTpuB5gx2KyaXk3ZoT0OAUVDlI+UWlL3cr1Q=";
+      hash = "sha256-DTG/Oqu/SX6Bvd+vqGIUwYHf5eKHnp8J+0mhAArdPO0=";
     };
 
     vendorHash = "sha256-oQwSX0FZ38ahGoaPf3cEL/lkkbXictNP4ZK0AEojfjY=";
diff --git a/pkgs/by-name/gi/gitlab-pages/package.nix b/pkgs/by-name/gi/gitlab-pages/package.nix
index 7824b2a74e18..d429d43465df 100644
--- a/pkgs/by-name/gi/gitlab-pages/package.nix
+++ b/pkgs/by-name/gi/gitlab-pages/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-pages";
-  version = "19.5.8";
+  version = "19.5.9";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-pages";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3nn0cx9N8Odj+i/3jgS4D4siPtWcyOLjx21/sRbl3qM=";
+    hash = "sha256-REYTnNZHULLMury+Q8nJPL8ObLStl4mdperran8fHzY=";
   };
 
   vendorHash = "sha256-oOTts4+u+bGGldUtXofoSqUY1XjLb+TjrsIL5tDNeic=";
diff --git a/pkgs/by-name/gi/gitlab/data.json b/pkgs/by-name/gi/gitlab/data.json
index 0db737e9601b..82bafcabcfe3 100644
--- a/pkgs/by-name/gi/gitlab/data.json
+++ b/pkgs/by-name/gi/gitlab/data.json
@@ -1,17 +1,17 @@
 {
-  "version": "19.5.8",
-  "repo_hash": "sha256-naarTV13suUljwAfwqMq0d0xpdD1+kDfsOiDgEwyPeg=",
+  "version": "19.5.9",
+  "repo_hash": "sha256-acVbWIRhxxqvwBIlHvbiHzoo1/ftZqDcECcoe1DXLs0=",
   "yarn_hash": "sha256-Rr5LDzycTsW/zBlk3esuzPnHeK42KcK4ZIFGY/n2bt0=",
   "frontend_islands_yarn_hash": "sha256-EvGQin+5DqqIgM36jlVkVI49WcJzVvceYnkSS9ybfcY=",
   "owner": "gitlab-org",
   "repo": "gitlab",
-  "rev": "v19.5.8-ee",
+  "rev": "v19.5.9-ee",
   "passthru": {
-    "GITALY_SERVER_VERSION": "19.5.8",
-    "GITLAB_KAS_VERSION": "19.5.8",
-    "GITLAB_PAGES_VERSION": "19.5.8",
+    "GITALY_SERVER_VERSION": "19.5.9",
+    "GITLAB_KAS_VERSION": "19.5.9",
+    "GITLAB_PAGES_VERSION": "19.5.9",
     "GITLAB_SHELL_VERSION": "14.58.0",
     "GITLAB_ELASTICSEARCH_INDEXER_VERSION": "5.14.17",
-    "GITLAB_WORKHORSE_VERSION": "19.5.8"
+    "GITLAB_WORKHORSE_VERSION": "19.5.9"
   }
 }
diff --git a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
index beb48a66c493..4a0068f24ee8 100644
--- a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
@@ -10,7 +10,7 @@ in
 buildGoModule (finalAttrs: {
   pname = "gitlab-workhorse";
 
-  version = "19.5.8";
+  version = "19.5.9";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
index 84e338c6308b..9cf90ff7c151 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile
@@ -151,7 +151,7 @@ gem 'browser', '~> 5.3.1', feature_category: :shared # rubocop:todo Gemfile/Miss
 gem 'ohai', '~> 19.1.16', feature_category: :product_analytics
 
 # GPG
-gem 'gpgme', '~> 2.0.24', feature_category: :source_code_management
+gem 'gpgme', '~> 2.0.27', feature_category: :source_code_management
 
 # LDAP Auth
 # GitLab fork with several improvements to original library. For full list of changes
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
index 8a604936ce6d..22726453298d 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
@@ -867,7 +867,7 @@ GEM
     git (1.19.1)
       addressable (~> 2.8)
       rchardet (~> 1.8)
-    gitaly (19.4.0)
+    gitaly (19.4.2)
       grpc (~> 1.0)
     gitlab (6.1.0)
       base64
@@ -1134,7 +1134,7 @@ GEM
       multi_json (~> 1.11)
       os (>= 0.9, < 2.0)
       signet (>= 0.16, < 2.a)
-    gpgme (2.0.26)
+    gpgme (2.0.27)
       mini_portile2 (~> 2.7)
     grape (3.2.1)
       activesupport (>= 7.2)
@@ -2631,7 +2631,7 @@ DEPENDENCIES
   google-cloud-storage (~> 1.62.0)
   google-protobuf (>= 3.25, < 5.0)
   googleauth (~> 1.14)
-  gpgme (~> 2.0.24)
+  gpgme (~> 2.0.27)
   grape (~> 3.2)
   grape-entity (~> 1.1.0)
   grape-path-helpers (~> 2.1)
@@ -3078,7 +3078,7 @@ CHECKSUMS
   gettext (3.5.2) sha256=ada02c59aa7e9f56bd2522faedaed16421dd2f3ddb5fe28628c0be5abcbf3c74
   gettext_i18n_rails (1.13.0) sha256=d4a4739d928b6ce52a2d694d33a831dcb06c7c8e197b3172fc73dfaa20ac8ee6
   git (1.19.1) sha256=b0a422d9f6517353c48a330d6114de4db9e0c82dbe7202964a1d9f1fbc827d70
-  gitaly (19.4.0) sha256=a1508179065f85251d204d3e37f14fe92b252fe42d3b4293856e1e727080af65
+  gitaly (19.4.2) sha256=a3b1324ccc05aaacab2d078278384ca8434a78d6559dc8906b580efa7e61aeaa
   gitlab (6.1.0) sha256=4ae1f866a1f5ae07aa1125e86c0a656b2ad0fe1d78d5ad91b8bc3b67d66063a5
   gitlab-active-context (0.0.1)
   gitlab-backup-cli (0.0.1)
@@ -3180,7 +3180,7 @@ CHECKSUMS
   googleapis-common-protos (1.7.0) sha256=b684c0b9e1800c6bb89ad64e0dcabb377a01a31ff7aec1bfebd26c183b2c9241
   googleapis-common-protos-types (1.23.0) sha256=992e740a523794d9fc5f29a504465d8fc737aaa16c930fe7228e3346860faf0a
   googleauth (1.14.0) sha256=62e7de11791890c3d3dc70582dfd9ab5516530e4e4f56d96451fd62c76475149
-  gpgme (2.0.26) sha256=1aebfd2eb83b745341e6f416f318597568af5ad4d7d1f55bfab4f1078123abaa
+  gpgme (2.0.27) sha256=4f04231de4ba1c9557a340e08acbdbf7aa1ddda4ba965f4a99e2fe351a08b01f
   grape (3.2.1) sha256=448072f55904e5a4dca2e3781f0a373942514be65402cafb6177f5bc73db1b94
   grape-entity (1.1.0) sha256=ab6a1004e57791834e8497d5e85a3c101b72144d8ca31462a26e6d0a380c3d89
   grape-path-helpers (2.1.0) sha256=908155cdc6e33fbca28bd44b4e1467d904fe36b45ef61bee62b7bfa28f5c7726
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix b/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
index 2480ee9e89cf..eb8b381faede 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
@@ -2858,10 +2858,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0rdgh1q747kfhn9l4frdwhpjaaz99zqkfgjd40fjb1az0rwq2l51";
+      sha256 = "1amfc5zgl3jqdf8ci7amsrw4lhx89hw7i0h75nmsrah5ri635cd3";
       type = "gem";
     };
-    version = "19.4.0";
+    version = "19.4.2";
   };
   gitlab = {
     dependencies = [
@@ -4096,10 +4096,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1amb4f0hgwdlz9dzblfpsidays3mb4cg65plwr0m6x1vp0pgvsqs";
+      sha256 = "07xh10d3bzp2k555z5mslkfivappvg5qmq20ldbra75swhfj612g";
       type = "gem";
     };
-    version = "2.0.26";
+    version = "2.0.27";
   };
   grape = {
     dependencies = [
