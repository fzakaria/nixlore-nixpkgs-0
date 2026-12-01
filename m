From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] webdev: fix update script
Date: Tue, 01 Dec 2026 06:35:29 +0000
Message-ID: <595966.patch.7164ebb86a9c@nixpkgs.nixlore.dev>
In-Reply-To: <595966@nixpkgs.nixlore.dev>
References: <595966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595966/commits/7164ebb86a9c1298c796b0201ef66fde7cdf8888
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webdev/package.nix | 4 ++--
 pkgs/by-name/we/webdev/update.nix  | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/we/webdev/package.nix b/pkgs/by-name/we/webdev/package.nix
index 249923ca674a..6e501a015110 100644
--- a/pkgs/by-name/we/webdev/package.nix
+++ b/pkgs/by-name/we/webdev/package.nix
@@ -34,11 +34,11 @@ buildDartApplication (finalAttrs: {
 
   doInstallCheck = true;
 
-  # Remove the dev_dependencies section.
+  # Remove dev_dependencies and dependency_overrides sections.
   # Relative path overrides in the monorepo break the Nix build which expects
   # all dependencies to be resolved via the lockfile.
   preBuild = ''
-    yq -i 'del(.dev_dependencies)' pubspec.yaml
+    yq -i 'del(.dev_dependencies) | del(.dependency_overrides)' pubspec.yaml
   '';
 
   passthru = {
diff --git a/pkgs/by-name/we/webdev/update.nix b/pkgs/by-name/we/webdev/update.nix
index c1a8824a46f5..bba34a6170bd 100644
--- a/pkgs/by-name/we/webdev/update.nix
+++ b/pkgs/by-name/we/webdev/update.nix
@@ -9,7 +9,7 @@
 let
   name = "update-webdev";
   packageName = "webdev";
-  packageDir = toString ./.;
+  packageDir = ./.;
 in
 writeShellApplication {
   inherit name;
@@ -25,7 +25,7 @@ writeShellApplication {
 
     main() {
       old_version="''${UPDATE_NIX_OLD_VERSION:-$(get_version)}"
-      nix-update "$pname" --version stable --version-regex "$pname-v([0-9.]+(:?\\+[0-9]+)?)"
+      nix-update "$pname" --version stable --version-regex "$pname-v([0-9.]+(?:\\+[0-9]+)?)"
       new_version=$(get_version)
       if [[ "$new_version" == "$old_version" ]]; then
         exit 0
@@ -47,8 +47,8 @@ writeShellApplication {
       chmod -R +w "$tmp_dir"
       cd "$tmp_dir"
 
-      # Remove dev_dependencies as in the nix build
-      yq -i 'del(.dev_dependencies)' pubspec.yaml
+      # Remove monorepo-only sections as in the nix build
+      yq -i 'del(.dev_dependencies) | del(.dependency_overrides)' pubspec.yaml
 
       # Generate lockfile because it's not included in the source
       if ! test -f pubspec.lock; then
