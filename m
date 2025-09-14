From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetchNextcloudApp: move to nextcloud sub-directory
Date: Sun, 14 Sep 2025 13:49:13 +0000
Message-ID: <442910.patch.078730139087@nixpkgs.nixlore.dev>
In-Reply-To: <442910@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910/commits/078730139087327c3eff5306ae5dc191791ee82c
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fetchnextcloudapp/default.nix             | 54 -------------------
 .../build-support/fetchnextcloudapp/tests.nix | 22 --------
 .../nextcloud/fetchnextcloudapp/default.nix   | 54 +++++++++++++++++++
 .../nextcloud/fetchnextcloudapp/tests.nix     | 22 ++++++++
 pkgs/test/default.nix                         |  2 +-
 pkgs/top-level/all-packages.nix               |  2 +-
 6 files changed, 78 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/build-support/fetchnextcloudapp/default.nix
 delete mode 100644 pkgs/build-support/fetchnextcloudapp/tests.nix
 create mode 100644 pkgs/build-support/nextcloud/fetchnextcloudapp/default.nix
 create mode 100644 pkgs/build-support/nextcloud/fetchnextcloudapp/tests.nix

diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
deleted file mode 100644
index f24b4e44c07f..000000000000
--- a/pkgs/build-support/fetchnextcloudapp/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  fetchurl,
-  fetchzip,
-  applyPatches,
-  lib,
-  ...
-}:
-{
-  name ?
-    if appName == null || appVersion == null then null else "nextcloud-app-${appName}-${appVersion}",
-  url,
-  hash ? "",
-  sha256 ? "",
-  sha512 ? "",
-  appName ? null,
-  appVersion ? null,
-  license,
-  patches ? [ ],
-  description ? null,
-  longDescription ? description,
-  homepage ? null,
-  maintainers ? [ ],
-  teams ? [ ],
-  unpack ? false, # whether to use fetchzip rather than fetchurl
-}:
-applyPatches {
-  ${if name == null then null else "name"} = name;
-  inherit patches;
-
-  src = (if unpack then fetchzip else fetchurl) {
-    inherit url;
-    ${if hash == "" then null else "hash"} = hash;
-    ${if sha256 == "" then null else "sha256"} = sha256;
-    ${if sha512 == "" then null else "sha512"} = sha512;
-
-    meta = {
-      license = lib.licenses.${license};
-      ${if description == null then null else "description"} = description;
-      ${if longDescription == null then null else "longDescription"} = longDescription;
-      ${if homepage == null then null else "homepage"} = homepage;
-      inherit maintainers teams;
-      sourceProvenance = with lib.sourceTypes; [
-        fromSource
-        binaryBytecode # vendored deps, compiled vue templates, etc
-      ];
-    };
-  };
-  prePatch = ''
-    if [ ! -f ./appinfo/info.xml ]; then
-      echo "appinfo/info.xml doesn't exist in $out, aborting!"
-      exit 1
-    fi
-  '';
-}
diff --git a/pkgs/build-support/fetchnextcloudapp/tests.nix b/pkgs/build-support/fetchnextcloudapp/tests.nix
deleted file mode 100644
index 38f3db68e106..000000000000
--- a/pkgs/build-support/fetchnextcloudapp/tests.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  testers,
-  fetchNextcloudApp,
-  ...
-}:
-
-{
-  simple-sha512 = testers.invalidateFetcherByDrvHash fetchNextcloudApp {
-    appName = "phonetrack";
-    appVersion = "0.8.2";
-    license = "agpl3Plus";
-    sha512 = "f67902d1b48def9a244383a39d7bec95bb4215054963a9751f99dae9bd2f2740c02d2ef97b3b76d69a36fa95f8a9374dd049440b195f4dad2f0c4bca645de228";
-    url = "https://github.com/julien-nc/phonetrack/releases/download/v0.8.2/phonetrack-0.8.2.tar.gz";
-  };
-  simple-sha256 = testers.invalidateFetcherByDrvHash fetchNextcloudApp {
-    appName = "phonetrack";
-    appVersion = "0.8.2";
-    license = "agpl3Plus";
-    sha256 = "7c4252186e0ff8e0b97fc3d30131eeadd51bd2f9cc6aa321eb0c1c541f9572c0";
-    url = "https://github.com/julien-nc/phonetrack/releases/download/v0.8.2/phonetrack-0.8.2.tar.gz";
-  };
-}
diff --git a/pkgs/build-support/nextcloud/fetchnextcloudapp/default.nix b/pkgs/build-support/nextcloud/fetchnextcloudapp/default.nix
new file mode 100644
index 000000000000..f24b4e44c07f
--- /dev/null
+++ b/pkgs/build-support/nextcloud/fetchnextcloudapp/default.nix
@@ -0,0 +1,54 @@
+{
+  fetchurl,
+  fetchzip,
+  applyPatches,
+  lib,
+  ...
+}:
+{
+  name ?
+    if appName == null || appVersion == null then null else "nextcloud-app-${appName}-${appVersion}",
+  url,
+  hash ? "",
+  sha256 ? "",
+  sha512 ? "",
+  appName ? null,
+  appVersion ? null,
+  license,
+  patches ? [ ],
+  description ? null,
+  longDescription ? description,
+  homepage ? null,
+  maintainers ? [ ],
+  teams ? [ ],
+  unpack ? false, # whether to use fetchzip rather than fetchurl
+}:
+applyPatches {
+  ${if name == null then null else "name"} = name;
+  inherit patches;
+
+  src = (if unpack then fetchzip else fetchurl) {
+    inherit url;
+    ${if hash == "" then null else "hash"} = hash;
+    ${if sha256 == "" then null else "sha256"} = sha256;
+    ${if sha512 == "" then null else "sha512"} = sha512;
+
+    meta = {
+      license = lib.licenses.${license};
+      ${if description == null then null else "description"} = description;
+      ${if longDescription == null then null else "longDescription"} = longDescription;
+      ${if homepage == null then null else "homepage"} = homepage;
+      inherit maintainers teams;
+      sourceProvenance = with lib.sourceTypes; [
+        fromSource
+        binaryBytecode # vendored deps, compiled vue templates, etc
+      ];
+    };
+  };
+  prePatch = ''
+    if [ ! -f ./appinfo/info.xml ]; then
+      echo "appinfo/info.xml doesn't exist in $out, aborting!"
+      exit 1
+    fi
+  '';
+}
diff --git a/pkgs/build-support/nextcloud/fetchnextcloudapp/tests.nix b/pkgs/build-support/nextcloud/fetchnextcloudapp/tests.nix
new file mode 100644
index 000000000000..38f3db68e106
--- /dev/null
+++ b/pkgs/build-support/nextcloud/fetchnextcloudapp/tests.nix
@@ -0,0 +1,22 @@
+{
+  testers,
+  fetchNextcloudApp,
+  ...
+}:
+
+{
+  simple-sha512 = testers.invalidateFetcherByDrvHash fetchNextcloudApp {
+    appName = "phonetrack";
+    appVersion = "0.8.2";
+    license = "agpl3Plus";
+    sha512 = "f67902d1b48def9a244383a39d7bec95bb4215054963a9751f99dae9bd2f2740c02d2ef97b3b76d69a36fa95f8a9374dd049440b195f4dad2f0c4bca645de228";
+    url = "https://github.com/julien-nc/phonetrack/releases/download/v0.8.2/phonetrack-0.8.2.tar.gz";
+  };
+  simple-sha256 = testers.invalidateFetcherByDrvHash fetchNextcloudApp {
+    appName = "phonetrack";
+    appVersion = "0.8.2";
+    license = "agpl3Plus";
+    sha256 = "7c4252186e0ff8e0b97fc3d30131eeadd51bd2f9cc6aa321eb0c1c541f9572c0";
+    url = "https://github.com/julien-nc/phonetrack/releases/download/v0.8.2/phonetrack-0.8.2.tar.gz";
+  };
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 4c613135e977..ff11f5b73fce 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -149,7 +149,7 @@ in
   fetchzip = recurseIntoAttrs (callPackages ../build-support/fetchzip/tests.nix { });
   fetchgit = recurseIntoAttrs (callPackages ../build-support/fetchgit/tests.nix { });
   fetchNextcloudApp = recurseIntoAttrs (
-    callPackages ../build-support/fetchnextcloudapp/tests.nix { }
+    callPackages ../build-support/nextcloud/fetchnextcloudapp/tests.nix { }
   );
   fetchFromBitbucket = recurseIntoAttrs (callPackages ../build-support/fetchbitbucket/tests.nix { });
   fetchFromGitHub = recurseIntoAttrs (callPackages ../build-support/fetchgithub/tests.nix { });
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0bcb0283f88f..4aff2c96127a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -576,7 +576,7 @@ with pkgs;
     tests = pkgs.tests.fetchFirefoxAddon;
   };
 
-  fetchNextcloudApp = callPackage ../build-support/fetchnextcloudapp { };
+  fetchNextcloudApp = callPackage ../build-support/nextcloud/fetchnextcloudapp { };
 
   # `fetchurl' downloads a file from the network.
   fetchurl =
