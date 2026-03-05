From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apkeditor: 1.4.5 -> 1.4.7
Date: Thu, 05 Mar 2026 18:03:11 +0000
Message-ID: <496955.patch.8da57cf5ab99@nixpkgs.nixlore.dev>
In-Reply-To: <496955@nixpkgs.nixlore.dev>
References: <496955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496955/commits/8da57cf5ab9953ebe15c939b915ea170ed7c7107
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apkeditor/arsclib/default.nix | 6 +++---
 pkgs/by-name/ap/apkeditor/package.nix         | 4 ++--
 pkgs/by-name/ap/apkeditor/update.sh           | 5 +++++
 3 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ap/apkeditor/arsclib/default.nix b/pkgs/by-name/ap/apkeditor/arsclib/default.nix
index 56625eb1af31..3391acbd77b3 100644
--- a/pkgs/by-name/ap/apkeditor/arsclib/default.nix
+++ b/pkgs/by-name/ap/apkeditor/arsclib/default.nix
@@ -9,7 +9,7 @@ let
   self = REAndroidLibrary {
     pname = "arsclib";
     # 1.3.8 is not new enough for APKEditor because of API changes
-    version = "1.3.8-unstable-2025-09-23";
+    version = "1.3.8-unstable-2026-02-27";
     projectName = "ARSCLib";
 
     src = fetchFromGitHub {
@@ -18,8 +18,8 @@ let
       # This is the latest commit at the time of packaging.
       # It can be changed to a stable release ("V${version}")
       # if it is compatible with APKEditor.
-      rev = "7238433395dea6f7d0fce3139f1659063ac31f42";
-      hash = "sha256-93eskC/qdkkNAZFYqSzoFxhmWgzTvDyZmZxOvwELGCs=";
+      rev = "b34f2e36d29077400e5b9f24fef9af3a3d9e8100";
+      hash = "sha256-FhIZ9O1af8UcmcDcEWewMNBDr5Knd3BZL5PqEltCqxE=";
     };
 
     mitmCache = gradle.fetchDeps {
diff --git a/pkgs/by-name/ap/apkeditor/package.nix b/pkgs/by-name/ap/apkeditor/package.nix
index 8647e87359d1..e470735467ef 100644
--- a/pkgs/by-name/ap/apkeditor/package.nix
+++ b/pkgs/by-name/ap/apkeditor/package.nix
@@ -55,7 +55,7 @@ let
   apkeditor =
     let
       pname = "apkeditor";
-      version = "1.4.5";
+      version = "1.4.7";
       projectName = "APKEditor";
     in
     REAndroidLibrary {
@@ -71,7 +71,7 @@ let
         owner = "REAndroid";
         repo = "APKEditor";
         tag = "V${version}";
-        hash = "sha256-yuNMyEnxTjHPSBPWVD8b+f612hWGGayZHKHxtWtxXDg=";
+        hash = "sha256-xvb/shZj39yxejoXF8Sruylyj4843SeAc0AIiM5s1rs=";
       };
 
       patches = [
diff --git a/pkgs/by-name/ap/apkeditor/update.sh b/pkgs/by-name/ap/apkeditor/update.sh
index 45b43b916690..e1a2a4696b60 100755
--- a/pkgs/by-name/ap/apkeditor/update.sh
+++ b/pkgs/by-name/ap/apkeditor/update.sh
@@ -39,6 +39,11 @@ update() {
   if (( use_last_commit )); then
     local repo_info="$(github_api "/repos/$owner/$repo/commits?per_page=1" | jq ".[0]")"
     local new_rev="$(echo "$repo_info" | jq -r .sha)"
+    local old_rev="$(nixpkgs_attr "$1.src.rev")"
+    if [[ "$new_rev" == "$old_rev" ]]; then
+      echo "Already up to date (rev $new_rev)" >&2
+      return
+    fi
     local date="$(echo "$repo_info" | jq -r .commit.author.date)"
     date="$(date -u -d "$date" +%Y-%m-%d)"
     local new_version="${old_version%%-unstable*}-unstable-$(date -u -d "$date" +%Y-%m-%d)"
