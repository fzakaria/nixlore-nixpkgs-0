From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/35] anki: fix for Yarn 4.14
Date: Sun, 26 Apr 2026 17:17:07 +0000
Message-ID: <513745.patch.d99337c5443f@nixpkgs.nixlore.dev>
In-Reply-To: <513745@nixpkgs.nixlore.dev>
References: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745/commits/d99337c5443f56f5f4ce9f17d2c36564b7746c22
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/package.nix              |  9 ++++++---
 .../an/anki/patches/yarn-4.14-support.patch   | 19 +++++++++++++++++++
 2 files changed, 25 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/an/anki/patches/yarn-4.14-support.patch

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index 90901a70c01c..9909f92a97b8 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -42,7 +42,7 @@ let
 
   srcHash = "sha256-vpAWrZAXqm775sn1I5unPb8L9cqaRqPrVEc4A8SxPOk=";
   cargoHash = "sha256-qcB+r9VzBz6ACZaXPL26MOxxtb/h2OIuxyc54vUgfPM=";
-  yarnHash = "sha256-EmKeHORr/+qsDzAwtearMi7qodcCgjeAQcy+79HL7Vg=";
+  yarnHash = "sha256-wi8e9B0EtRMoyH6KhRBNDHM/ffJ+/0Y4f4AZ7eUcXmA=";
   pythonDeps =
     with python3Packages;
     [
@@ -154,14 +154,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ./patches/skip-formatting-python-code.patch
     # Used in with-addons.nix
     ./patches/allow-setting-addons-folder.patch
+
+    # Remove after upstream updates to Yarn 4.14
+    # https://github.com/ankitects/anki/blob/main/package.json#L99
+    ./patches/yarn-4.14-support.patch
   ];
 
   inherit cargoDeps;
 
   missingHashes = ./missing-hashes.json;
   yarnOfflineCache = yarn-berry.fetchYarnBerryDeps {
-    inherit (finalAttrs) missingHashes;
-    yarnLock = "${finalAttrs.src}/yarn.lock";
+    inherit (finalAttrs) src missingHashes patches;
     hash = yarnHash;
   };
 
diff --git a/pkgs/by-name/an/anki/patches/yarn-4.14-support.patch b/pkgs/by-name/an/anki/patches/yarn-4.14-support.patch
new file mode 100644
index 000000000000..c45ad0430e5e
--- /dev/null
+++ b/pkgs/by-name/an/anki/patches/yarn-4.14-support.patch
@@ -0,0 +1,19 @@
+diff --git a/.yarnrc.yml b/.yarnrc.yml
+--- a/.yarnrc.yml
++++ b/.yarnrc.yml
+@@ -1,2 +1,4 @@
+ nodeLinker: node-modules
+ enableScripts: false
++approvedGitRepositories:
++  - "**"
+diff --git a/yarn.lock b/yarn.lock
+--- a/yarn.lock
++++ b/yarn.lock
+@@ -2,6 +2,6 @@
+ # Manual changes might be lost - proceed with caution!
+ 
+ __metadata:
+-  version: 8
++  version: 9
+   cacheKey: 10c0
+ 
