From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitlab-workhorse: migrate to by-name
Date: Tue, 09 Jun 2026 20:02:20 +0000
Message-ID: <530062.patch.be001b20efb3@nixpkgs.nixlore.dev>
In-Reply-To: <530062@nixpkgs.nixlore.dev>
References: <530062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530062/commits/be001b20efb3669cbfbceced5fc6a22b442b5811
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5

gitlab-workhorse: switch to finalAttrs, add strictDeps and structuredAttrs, use tag and SRI hash

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/gi/gitlab-workhorse/package.nix  | 33 +++++++++++++++++
 .../gi/gitlab/gitlab-workhorse/default.nix    | 37 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 33 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/gi/gitlab-workhorse/package.nix
 delete mode 100644 pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix

diff --git a/pkgs/by-name/gi/gitlab-workhorse/package.nix b/pkgs/by-name/gi/gitlab-workhorse/package.nix
new file mode 100644
index 000000000000..b954843d4fd7
--- /dev/null
+++ b/pkgs/by-name/gi/gitlab-workhorse/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  git,
+  buildGoModule,
+  gitlab,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gitlab-workhorse";
+
+  version = gitlab.passthru.GITLAB_WORKHORSE_VERSION;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # nixpkgs-update: no auto update
+  src = gitlab.src;
+
+  sourceRoot = "${finalAttrs.src.name}/workhorse";
+
+  vendorHash = "sha256-6/50YxOW3NK5qzy0ALERCMK3JpLJflnw8ePAvNXANxQ=";
+  buildInputs = [ git ];
+  ldflags = [ "-X main.Version=${finalAttrs.version}" ];
+  doCheck = false;
+  proxyVendor = true;
+
+  meta = {
+    homepage = "http://www.gitlab.com/";
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.gitlab ];
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix b/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
deleted file mode 100644
index 6aa8bbbc513a..000000000000
--- a/pkgs/by-name/gi/gitlab/gitlab-workhorse/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  git,
-  buildGoModule,
-}:
-let
-  data = lib.importJSON ../data.json;
-in
-buildGoModule (finalAttrs: {
-  pname = "gitlab-workhorse";
-
-  version = "18.11.7";
-
-  # nixpkgs-update: no auto update
-  src = fetchFromGitLab {
-    owner = data.owner;
-    repo = data.repo;
-    rev = data.rev;
-    sha256 = data.repo_hash;
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/workhorse";
-
-  vendorHash = "sha256-X1+neA2g61BR1VRKXzeqNath0+SYXRbU4vzEg1KD2sY=";
-  buildInputs = [ git ];
-  ldflags = [ "-X main.Version=${finalAttrs.version}" ];
-  doCheck = false;
-  prodyVendor = true;
-
-  meta = {
-    homepage = "http://www.gitlab.com/";
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.gitlab ];
-    license = lib.licenses.mit;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a552d5bc492e..bb4d847bafdb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2054,8 +2054,6 @@ with pkgs;
     gitlabEnterprise = true;
   };
 
-  gitlab-workhorse = callPackage ../by-name/gi/gitlab/gitlab-workhorse { };
-
   gmrender-resurrect = callPackage ../tools/networking/gmrender-resurrect {
     inherit (gst_all_1)
       gstreamer
