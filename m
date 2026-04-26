From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yarn-berry: add `yarnBerryCheckVersionHook`
Date: Sun, 26 Apr 2026 15:17:20 +0000
Message-ID: <513717.patch.f26ef268858f@nixpkgs.nixlore.dev>
In-Reply-To: <513717@nixpkgs.nixlore.dev>
References: <513717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513717/commits/f26ef268858fc7da69f6f6723ed76addb6d05a43
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-berry/package.nix          |  2 ++
 .../yarn-berry-check-version-hook.nix           | 10 ++++++++++
 .../yarn-berry/yarn-berry-check-version-hook.sh | 17 +++++++++++++++++
 3 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.nix
 create mode 100644 pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.sh

diff --git a/pkgs/by-name/ya/yarn-berry/package.nix b/pkgs/by-name/ya/yarn-berry/package.nix
index 63842ffe98ac..e83a2793d2cd 100644
--- a/pkgs/by-name/ya/yarn-berry/package.nix
+++ b/pkgs/by-name/ya/yarn-berry/package.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = ./update.sh;
 
+    yarnBerryCheckVersionHook = callPackage ./yarn-berry-check-version-hook.nix { };
+
     tests = {
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
diff --git a/pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.nix b/pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.nix
new file mode 100644
index 000000000000..ee24d462fd0d
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.nix
@@ -0,0 +1,10 @@
+{
+  makeSetupHook,
+}:
+
+makeSetupHook {
+  name = "yarn-berry-check-version-hook";
+  meta = {
+    description = "Check if the version in package.json matches the available version of Yarn";
+  };
+} ./yarn-berry-check-version-hook.sh
diff --git a/pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.sh b/pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.sh
new file mode 100644
index 000000000000..edffa7b9be12
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry/yarn-berry-check-version-hook.sh
@@ -0,0 +1,17 @@
+yarnBerryCheckVersionHook() {
+  if [[ -z "$yarnBerryCheckVersionHookPackageJson" ]]; then
+    yarnBerryCheckVersionHookPackageJson="package.json"
+  fi
+
+  YARN_VERSION=$(yarn -v)
+  PACKAGE_MANAGER=$(node -p "require(\"./$yarnBerryCheckVersionHookPackageJson\").packageManager")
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
