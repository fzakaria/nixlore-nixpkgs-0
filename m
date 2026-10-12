From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab: 19.4.1 -> 19.4.2
Date: Mon, 12 Oct 2026 12:34:43 +0000
Message-ID: <573181.patch.a552c432f244@nixpkgs.nixlore.dev>
In-Reply-To: <573181@nixpkgs.nixlore.dev>
References: <573181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573181/commits/a552c432f244a3278a598c1f57ba56096969ba3a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.gitlab.com/releases/patches/patch-release-gitlab-19-4-2-released
(cherry picked from commit 5a7c846b27f980bfab9d8dedc96b8a30b23a7a47)
---
 pkgs/by-name/gi/gitaly/package.nix                 |  4 ++--
 .../gi/gitlab-container-registry/package.nix       |  6 +++---
 pkgs/by-name/gi/gitlab-pages/package.nix           |  4 ++--
 pkgs/by-name/gi/gitlab/data.json                   | 14 +++++++-------
 .../by-name/gi/gitlab/gitlab-workhorse/default.nix |  2 +-
 pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock        |  4 ++--
 pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix          |  4 ++--
 7 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/gi/gitaly/package.nix b/pkgs/by-name/gi/gitaly/package.nix
index d51a6b1271fe..16c786c40c69 100644
--- a/pkgs/by-name/gi/gitaly/package.nix
+++ b/pkgs/by-name/gi/gitaly/package.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  version = "19.4.1";
+  version = "19.4.2";
   package_version = "v${lib.versions.major version}";
   gitaly_package = "gitlab.com/gitlab-org/gitaly/${package_version}";
 
@@ -21,7 +21,7 @@ let
       owner = "gitlab-org";
       repo = "gitaly";
       rev = "v${version}";
-      hash = "sha256-2xArkb/miy3owszBuNUuVtlbhqb7GsoboFRV+7NPNzc=";
+      hash = "sha256-Va5IVLsiGGEtSLZu/9l+SL/qlHRlrxAD+XUfzYJb9fE=";
     };
 
     vendorHash = "sha256-AJY9faSWodni/dDX3qsMNsGE5YadOHqFKusIDcIsGvs=";
diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
index 2d30f14a458f..0d7b8bee8190 100644
--- a/pkgs/by-name/gi/gitlab-container-registry/package.nix
+++ b/pkgs/by-name/gi/gitlab-container-registry/package.nix
@@ -6,7 +6,7 @@
 
 buildGo125Module rec {
   pname = "gitlab-container-registry";
-  version = "4.41.0";
+  version = "4.42.0";
   rev = "v${version}-gitlab";
 
   # nixpkgs-update: no auto update
@@ -14,10 +14,10 @@ buildGo125Module rec {
     owner = "gitlab-org";
     repo = "container-registry";
     inherit rev;
-    hash = "sha256-i/bC+vZxm4jMFwVvtOUk+Q5IX25vYtr5x6Ejc3kqk/8=";
+    hash = "sha256-PUyQRdDD+0YeHGqol5E7hg9rYZIWIV+APGdmJnlbwtg=";
   };
 
-  vendorHash = "sha256-AFJqc3Fdk6mYSacA2VWFY9TCl7DEcsL7VkpRodlwbxQ=";
+  vendorHash = "sha256-RH3x6Zc1S3U4iFxA7rAgYwm1f5lShlBmSvV0IAVo0c4=";
 
   excludedPackages = [
     "devvm/*"
diff --git a/pkgs/by-name/gi/gitlab-pages/package.nix b/pkgs/by-name/gi/gitlab-pages/package.nix
index 3bae13536cde..f9ae12e2dae4 100644
--- a/pkgs/by-name/gi/gitlab-pages/package.nix
+++ b/pkgs/by-name/gi/gitlab-pages/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-pages";
-  version = "19.4.1";
+  version = "19.4.2";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-pages";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+qYqOaLegxkDeVnJJS7VZuQmlU7jJNXOjOBsshbRQp0=";
+    hash = "sha256-LXA6uDfrFmXfuIUMtGvJ3cXehtpj32rUCQmP6etlBVY=";
   };
 
   vendorHash = "sha256-rZV92BEwg5a9Wvnwhn1RXjESnAUE6vx9LpDzwvGW+xA=";
diff --git a/pkgs/by-name/gi/gitlab/data.json b/pkgs/by-name/gi/gitlab/data.json
index 375ba2e1738c..a55d621744e3 100644
--- a/pkgs/by-name/gi/gitlab/data.json
+++ b/pkgs/by-name/gi/gitlab/data.json
@@ -1,17 +1,17 @@
 {
-  "version": "19.4.1",
-  "repo_hash": "sha256-i65b9lgffFmfAAsdkAxD1UFS6RrITS7B/wD89/q6YWs=",
+  "version": "19.4.2",
+  "repo_hash": "sha256-ykC1AGoBt5i70zgj+n+Mzg1t5bqJLehBIagdGlvEQNY=",
   "yarn_hash": "sha256-xhaSqD18YeIMr1wkzvLqQSsJ2F+1yb2H4jU9erkocFQ=",
   "frontend_islands_yarn_hash": "sha256-EvGQin+5DqqIgM36jlVkVI49WcJzVvceYnkSS9ybfcY=",
   "owner": "gitlab-org",
   "repo": "gitlab",
-  "rev": "v19.4.1-ee",
+  "rev": "v19.4.2-ee",
   "passthru": {
-    "GITALY_SERVER_VERSION": "19.4.1",
-    "GITLAB_KAS_VERSION": "19.4.1",
-    "GITLAB_PAGES_VERSION": "19.4.1",
+    "GITALY_SERVER_VERSION": "19.4.2",
+    "GITLAB_KAS_VERSION": "19.4.2",
+    "GITLAB_PAGES_VERSION": "19.4.2",
     "GITLAB_SHELL_VERSION": "14.57.3",
     "GITLAB_ELASTICSEARCH_INDEXER_VERSION": "5.14.14",
-    "GITLAB_WORKHORSE_VERSION": "19.4.1"
+    "GITLAB_WORKHORSE_VERSION": "19.4.2"
   }
 }
diff --git a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
index fcd694137a10..dad723d2460b 100644
--- a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
+++ b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
@@ -10,7 +10,7 @@ in
 buildGoModule (finalAttrs: {
   pname = "gitlab-workhorse";
 
-  version = "19.4.1";
+  version = "19.4.2";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitLab {
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
index 7369d61212dd..8e54f46a576f 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/Gemfile.lock
@@ -861,7 +861,7 @@ GEM
     gitlab-experiment (2.0.0)
       activesupport (>= 3.0)
       request_store (>= 1.0)
-    gitlab-fog-azure-rm (2.5.1)
+    gitlab-fog-azure-rm (2.5.2)
       base64
       faraday (~> 2.0)
       faraday-follow_redirects (~> 0.5.0)
@@ -3052,7 +3052,7 @@ CHECKSUMS
   gitlab-duo-workflow-service-client (0.13)
   gitlab-email_handler (0.1.0)
   gitlab-experiment (2.0.0) sha256=05183dee7ddad1ef183de43c2c330e57a1457f679744c19c61f637e1135d3c76
-  gitlab-fog-azure-rm (2.5.1) sha256=87872a19bc2384ec038115f1047ea6df634b740d80de0e0fcfc8f29b5389fcb6
+  gitlab-fog-azure-rm (2.5.2) sha256=075f28509c83e717f39eaaea44c4c877ded5808e7b06150b37b99876ae50fbed
   gitlab-glaz (1.2.0) sha256=6dc4376c86dd56f660d81bcf75266424949c5a524e462abac514c35e7f4be7f1
   gitlab-glaz (1.2.0-aarch64-linux-gnu) sha256=3e2afad4dcedc1ca5c51afce5e7acaeca6262a92f7177e80333ceeb667faff85
   gitlab-glaz (1.2.0-arm64-darwin) sha256=8bd4267d7c4475e111062297018a387ceb556d7b2dce2408efce697ef98c1810
diff --git a/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix b/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
index 40b19e34be42..7fd13f5942fc 100644
--- a/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
+++ b/pkgs/by-name/gi/gitlab/rubyEnv/gemset.nix
@@ -3110,10 +3110,10 @@ src: {
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1dpwi59rpwn8rw7hxpl01ms4nqyzlrz09w8mh41yr113phcjm1w7";
+      sha256 = "1vgva2p7d65r6w5ia1kvis0dbpkpr3249smakvrigrw3ki82hpq7";
       type = "gem";
     };
-    version = "2.5.1";
+    version = "2.5.2";
   };
   gitlab-glaz = {
     dependencies = [
