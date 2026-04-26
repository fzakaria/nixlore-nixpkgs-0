From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yarn-berry: add `yarnBerryCheckVersionHook`
Date: Sun, 26 Apr 2026 16:34:17 +0000
Message-ID: <513733.patch.f81c2c1b0fe6@nixpkgs.nixlore.dev>
In-Reply-To: <513733@nixpkgs.nixlore.dev>
References: <513733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513733/commits/f81c2c1b0fe6085e4a7ed727c9046c023cbe32e6
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-berry/package.nix          |  4 ++++
 .../yarn-berry-check-version-hook.nix           | 16 ++++++++++++++++
 .../yarn-berry/yarn-berry-check-version-hook.sh | 17 +++++++++++++++++
 3 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.nix
 create mode 100644 pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.sh

diff --git a/pkgs/by-name/ya/yarn-berry/package.nix b/pkgs/by-name/ya/yarn-berry/package.nix
index 63842ffe98ac..cea367e84e04 100644
--- a/pkgs/by-name/ya/yarn-berry/package.nix
+++ b/pkgs/by-name/ya/yarn-berry/package.nix
@@ -55,6 +55,10 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = ./update.sh;
 
+    yarnBerryCheckVersionHook = callPackage ./yarn-berry-check-version-hook.nix {
+      yarnVersion = finalAttrs.version;
+    };
+
     tests = {
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
diff --git a/pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.nix b/pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.nix
new file mode 100644
index 000000000000..e68314d67e69
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.nix
@@ -0,0 +1,16 @@
+{
+  makeSetupHook,
+  jq,
+  yarnVersion,
+}:
+
+makeSetupHook {
+  name = "yarn-berry-check-version-hook";
+  substitutions = {
+    inherit yarnVersion;
+    jq = "${jq}/bin/jq";
+  };
+  meta = {
+    description = "Check if the version in package.json matches the available version of Yarn";
+  };
+} ./yarn-berry-check-version-hook.sh
diff --git a/pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.sh b/pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.sh
new file mode 100644
index 000000000000..a554b372412a
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.sh
@@ -0,0 +1,17 @@
+yarnBerryCheckVersionHook() {
+  if [[ -z "$yarnBerryCheckVersionHookPackageJson" ]]; then
+    yarnBerryCheckVersionHookPackageJson="package.json"
+  fi
+
+  YARN_VERSION="@yarnVersion@"
+  PACKAGE_MANAGER=$(@jq@ -r .packageManager $yarnBerryCheckVersionHookPackageJson)
+  echo "Yarn version is $YARN_VERSION"
+  echo "Package manager in package.json is $PACKAGE_MANAGER"
+
+  if [[ "$PACKAGE_MANAGER" != "yarn@$YARN_VERSION" ]]; then
+    echo "The value for package manager in package.json doesn't match the version of Yarn that has been provided in this builder"
+    exit 1
+  fi
+}
+
+preConfigureHooks+=(yarnBerryCheckVersionHook)
