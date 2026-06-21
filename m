From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pgadmin4: 9.14 -> 9.15
Date: Sun, 21 Jun 2026 09:40:20 +0000
Message-ID: <533864.patch.74f64be82815@nixpkgs.nixlore.dev>
In-Reply-To: <533864@nixpkgs.nixlore.dev>
References: <533864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533864/commits/74f64be82815979d27910dfcc4103ef2f8aa4e12
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pgadmin-org/pgadmin4/compare/REL-9_14...REL-9_15
Changelog: https://www.pgadmin.org/docs/pgadmin4/9.15/release_notes_9_15.html

This update requires at least yarn 4.15. It includes a patch to
increase the version manifest, which is needed for yarn 4.16.

Bith yarn versions are not yet updated in nixpkgs, but the
current version 4.14 leads to a build failure during linking.

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/pg/pgadmin4/package.nix          | 10 +++-----
 pkgs/by-name/pg/pgadmin4/update.sh            |  2 ++
 .../pg/pgadmin4/yarn-4.14-support.patch       | 25 -------------------
 .../pg/pgadmin4/yarn-4.16-support.patch       | 12 +++++++++
 4 files changed, 18 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/pg/pgadmin4/yarn-4.14-support.patch
 create mode 100644 pkgs/by-name/pg/pgadmin4/yarn-4.16-support.patch

diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
index 5c15cf400ab3..079972b259f0 100644
--- a/pkgs/by-name/pg/pgadmin4/package.nix
+++ b/pkgs/by-name/pg/pgadmin4/package.nix
@@ -15,18 +15,17 @@
 
 let
   pname = "pgadmin";
-  version = "9.14";
-  yarnHash = "sha256-mJa5L8N40JWogQ8/LllSdX/uJHMzKULCow9+e5gFe/A=";
+  version = "9.15";
+  yarnHash = "sha256-ey3JyQy4L6R6UqzRTT9qY9Z6Se62UGrX75hpNEOQxTU=";
 
   src = fetchFromGitHub {
     owner = "pgadmin-org";
     repo = "pgadmin4";
     rev = "REL-${lib.versions.major version}_${lib.versions.minor version}";
-    hash = "sha256-NQe1ZN8jQEJE5qSpL5MjgLwWLGrGXCIHaCd8zLpsx3s=";
+    hash = "sha256-a8DacMPXgDP633T0zRX45vHTrkb+2ys74XPErLPMz3E=";
   };
 
-  # Remove after https://github.com/pgadmin-org/pgadmin4/commit/79e490c5fa6031af7baa83f04f751bdc790dc408 is released
-  yarnPatch = ./yarn-4.14-support.patch;
+  yarnPatch = ./yarn-4.16-support.patch;
 
   # keep the scope, as it is used throughout the derivation and tests
   # this also makes potential future overrides easier
@@ -66,7 +65,6 @@ pythonPackages.buildPythonApplication rec {
     ./expose-setup.py.patch
     # check for permission of /etc/pgadmin/config_system and don't fail
     ./check-system-config-dir.patch
-
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/pg/pgadmin4/update.sh b/pkgs/by-name/pg/pgadmin4/update.sh
index 3f66e5b9848b..04aac8097c6b 100755
--- a/pkgs/by-name/pg/pgadmin4/update.sh
+++ b/pkgs/by-name/pg/pgadmin4/update.sh
@@ -42,6 +42,8 @@ wget -c $url
 tar -xzf "pgadmin4-$newest_version.tar.gz"
 cd "pgadmin4-$newest_version/web"
 
+git apply ${scriptDir}/yarn-4.16-support.patch
+
 printf "Will now generate the hash. This will download the packages to the nix store and also take some time\n"
 yarn-berry-fetcher missing-hashes yarn.lock > missing-hashes.json
 if [[ $(wc -l <missing-hashes.json) -ge 2 ]]; then
diff --git a/pkgs/by-name/pg/pgadmin4/yarn-4.14-support.patch b/pkgs/by-name/pg/pgadmin4/yarn-4.14-support.patch
deleted file mode 100644
index 62b859642205..000000000000
--- a/pkgs/by-name/pg/pgadmin4/yarn-4.14-support.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/.yarnrc.yml b/.yarnrc.yml
---- a/.yarnrc.yml
-+++ b/.yarnrc.yml
-@@ -1,5 +1,10 @@
-+approvedGitRepositories:
-+  - "**"
-+
- checksumBehavior: update
- 
-+enableScripts: true
-+
- logFilters:
-   - code: YN0013
-     level: discard
-diff --git a/yarn.lock b/yarn.lock
---- a/yarn.lock
-+++ b/yarn.lock
-@@ -2,6 +2,6 @@
- # Manual changes might be lost - proceed with caution!
- 
- __metadata:
--  version: 8
-+  version: 9
-   cacheKey: 10c0
- 
diff --git a/pkgs/by-name/pg/pgadmin4/yarn-4.16-support.patch b/pkgs/by-name/pg/pgadmin4/yarn-4.16-support.patch
new file mode 100644
index 000000000000..9a8fc3ec6582
--- /dev/null
+++ b/pkgs/by-name/pg/pgadmin4/yarn-4.16-support.patch
@@ -0,0 +1,12 @@
+diff --git a/yarn.lock b/yarn.lock
+--- a/yarn.lock
++++ b/yarn.lock
+@@ -2,7 +2,7 @@
+ # Manual changes might be lost - proceed with caution!
+ 
+ __metadata:
+-  version: 9
++  version: 10
+   cacheKey: 10c0
+ 
+ "@adobe/css-tools@npm:^4.4.0":
