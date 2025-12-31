From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gerrit: Make package definition generic
Date: Wed, 31 Dec 2025 23:30:17 +0000
Message-ID: <475734.patch.3bccf21969d5@nixpkgs.nixlore.dev>
In-Reply-To: <475734@nixpkgs.nixlore.dev>
References: <475734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475734/commits/3bccf21969d56534666c6a9e5d4672be0617a8f7
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Gerrit project usually maintains the last 3 minor releases and there
might be reasons for not using the most recent one, like a breaking
change or a bug. NixOS has only the most recent version packaged at the
moment.

To give people using the NixOS package and module infrastructure some
more flexibility, allow adding multiple Gerrit packages by making the
package definition generic, which takes the hash and the version as
additional arguments, and move the bits specific to version 3.14 to
`3_14.nix`.

Versioned package names follow the scheme `gerrit_y_xx`,
e.g. `gerrit_3_14`, while `gerrit` points to the most recent version
managed by package.nix.

To make sure `passthru.tests` uses the appropriate package, set
`services.gerrit.package` to `finalAttrs.finalPackage` in the generic
package definition.

Use majorMinor version as base string to be matched in the update
script, so that only point releases are considered. Customize the path
to the Nix file containing the version and hash strings which should be
patched. Otherwise it tries to patch generic.nix.

The following command was used to verify new versions are detected and
patched correctly.

    nix-shell maintainers/scripts/update.nix --argstr package gerrit_3_14

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ge/gerrit/3_14.nix    |  6 +++
 pkgs/by-name/ge/gerrit/generic.nix | 68 ++++++++++++++++++++++++++++++
 pkgs/by-name/ge/gerrit/package.nix | 64 +---------------------------
 pkgs/top-level/all-packages.nix    |  2 +
 4 files changed, 78 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/ge/gerrit/3_14.nix
 create mode 100644 pkgs/by-name/ge/gerrit/generic.nix

diff --git a/pkgs/by-name/ge/gerrit/3_14.nix b/pkgs/by-name/ge/gerrit/3_14.nix
new file mode 100644
index 000000000000..def281e86922
--- /dev/null
+++ b/pkgs/by-name/ge/gerrit/3_14.nix
@@ -0,0 +1,6 @@
+{ callPackage }:
+
+callPackage ./generic.nix {
+  version = "3.14.2";
+  hash = "sha256-OuM96W9++2QKD2O2IwkzDjmBaC9Ej/6ReHY/Rwujuno=";
+}
diff --git a/pkgs/by-name/ge/gerrit/generic.nix b/pkgs/by-name/ge/gerrit/generic.nix
new file mode 100644
index 000000000000..a49511c84c43
--- /dev/null
+++ b/pkgs/by-name/ge/gerrit/generic.nix
@@ -0,0 +1,68 @@
+{
+  fetchurl,
+  nix-update-script,
+  hash,
+  lib,
+  nixosTests,
+  stdenvNoCC,
+  version,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "gerrit";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://gerrit-releases.storage.googleapis.com/gerrit-${finalAttrs.version}.war";
+    inherit hash;
+  };
+
+  buildCommand = ''
+    mkdir -p "$out"/webapps/
+    ln -s ${finalAttrs.src} "$out"/webapps/gerrit-${finalAttrs.version}.war
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--url=https://github.com/GerritCodeReview/gerrit"
+        "--version-regex=v(${lib.versions.majorMinor finalAttrs.version}\\.[0-9]+)"
+        "--override-filename=pkgs/by-name/ge/gerrit/${lib.versions.major finalAttrs.version}_${lib.versions.minor finalAttrs.version}.nix"
+      ];
+    };
+    # A list of plugins that are part of the gerrit.war file.
+    # Use `java -jar gerrit.war ls | grep plugins/` to generate that list.
+    plugins = [
+      "codemirror-editor"
+      "commit-message-length-validator"
+      "delete-project"
+      "download-commands"
+      "gitiles"
+      "hooks"
+      "plugin-manager"
+      "replication"
+      "reviewnotes"
+      "singleusergroup"
+      "webhooks"
+    ];
+    tests.gerrit = nixosTests.gerrit.extendNixOS {
+      module = {
+        services.gerrit.package = finalAttrs.finalPackage;
+      };
+    };
+  };
+
+  meta = {
+    homepage = "https://www.gerritcodereview.com/index.md";
+    license = lib.licenses.asl20;
+    description = "Web based code review and repository management for the git version control system";
+    changelog = "https://www.gerritcodereview.com/${lib.versions.majorMinor finalAttrs.version}.html";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    maintainers = with lib.maintainers; [
+      flokli
+      zimbatm
+      felixsinger
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ge/gerrit/package.nix b/pkgs/by-name/ge/gerrit/package.nix
index b2e3c059ecc6..011b6d0b64d3 100644
--- a/pkgs/by-name/ge/gerrit/package.nix
+++ b/pkgs/by-name/ge/gerrit/package.nix
@@ -1,63 +1,3 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  nix-update-script,
-  nixosTests,
-}:
+{ callPackage }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "gerrit";
-  version = "3.14.2";
-
-  src = fetchurl {
-    url = "https://gerrit-releases.storage.googleapis.com/gerrit-${finalAttrs.version}.war";
-    hash = "sha256-OuM96W9++2QKD2O2IwkzDjmBaC9Ej/6ReHY/Rwujuno=";
-  };
-
-  buildCommand = ''
-    mkdir -p "$out"/webapps/
-    ln -s ${finalAttrs.src} "$out"/webapps/gerrit-${finalAttrs.version}.war
-  '';
-
-  passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--url=https://github.com/GerritCodeReview/gerrit"
-        "--version-regex=v([0-9\\.]+)"
-      ];
-    };
-    # A list of plugins that are part of the gerrit.war file.
-    # Use `java -jar gerrit.war ls | grep plugins/` to generate that list.
-    plugins = [
-      "codemirror-editor"
-      "commit-message-length-validator"
-      "delete-project"
-      "download-commands"
-      "gitiles"
-      "hooks"
-      "plugin-manager"
-      "replication"
-      "reviewnotes"
-      "singleusergroup"
-      "webhooks"
-    ];
-    tests = {
-      inherit (nixosTests) gerrit;
-    };
-  };
-
-  meta = {
-    homepage = "https://www.gerritcodereview.com/index.md";
-    license = lib.licenses.asl20;
-    description = "Web based code review and repository management for the git version control system";
-    changelog = "https://www.gerritcodereview.com/${lib.versions.majorMinor finalAttrs.version}.html";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    maintainers = with lib.maintainers; [
-      flokli
-      zimbatm
-      felixsinger
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
+callPackage ./3_14.nix { }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43d8564f9e2a..144423e86ea5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1078,6 +1078,8 @@ with pkgs;
 
   forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix { };
 
+  gerrit_3_14 = callPackage ../by-name/ge/gerrit/3_14.nix { };
+
   github-cli = gh;
 
   git-credential-aol = callPackage ../by-name/gi/git-credential-email/git-credential-aol { };
