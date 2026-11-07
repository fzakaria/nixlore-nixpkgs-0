From: "Sergio Idarraga Aguirre" <sergioidarraga2110@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jaspr_cli: fix build and update script
Date: Sat, 07 Nov 2026 04:46:22 +0000
Message-ID: <584272.patch.89e9fe9c28dd@nixpkgs.nixlore.dev>
In-Reply-To: <584272@nixpkgs.nixlore.dev>
References: <584272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584272/commits/89e9fe9c28dd572f2ae89350911f40c6b7162fbe
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`__structuredAttrs = true` breaks buildDartApplication: the builder passes the
pubspec lock file via `passAsFile`, but under structured attrs Nix exports
attributes through a JSON file instead of individual environment variables, so
`$pubspecLockFilePath` is empty and preConfigure runs `ln -sf "" pubspec.lock`,
failing with "failed to create symbolic link". Drop the flag (and the unused
strictDeps) like every other Dart package in nixpkgs.

Also anchor the update script's version regex. Unanchored, it extracted 0.24.0
out of the pre-release tag jaspr_cli-v0.24.0-beta.0 and tried to fetch the
non-existent jaspr_cli-v0.24.0 tag.
---
 pkgs/by-name/ja/jaspr_cli/package.nix | 3 ---
 pkgs/by-name/ja/jaspr_cli/update.nix  | 4 +++-
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ja/jaspr_cli/package.nix b/pkgs/by-name/ja/jaspr_cli/package.nix
index 6074c540bfe9..4d0de72601e1 100644
--- a/pkgs/by-name/ja/jaspr_cli/package.nix
+++ b/pkgs/by-name/ja/jaspr_cli/package.nix
@@ -12,9 +12,6 @@ buildDartApplication (finalAttrs: {
   pname = "jaspr_cli";
   version = "0.23.0";
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
   # Fetch the whole monorepo
   src = fetchFromGitHub {
     owner = "schultek";
diff --git a/pkgs/by-name/ja/jaspr_cli/update.nix b/pkgs/by-name/ja/jaspr_cli/update.nix
index 8ad4ead0a7ae..98987873ec67 100644
--- a/pkgs/by-name/ja/jaspr_cli/update.nix
+++ b/pkgs/by-name/ja/jaspr_cli/update.nix
@@ -25,7 +25,9 @@ writeShellApplication {
 
     main() {
       old_version="''${UPDATE_NIX_OLD_VERSION:-$(get_version)}"
-      nix-update "$pname" --version stable --version-regex "$pname-v([0-9.]+(:?\\+[0-9]+)?)"
+      # Anchor the regex so pre-release tags such as jaspr_cli-v0.24.0-beta.0
+      # are not mistaken for the stable release 0.24.0.
+      nix-update "$pname" --version stable --version-regex "$pname-v([0-9]+\\.[0-9]+\\.[0-9]+(\\+[0-9]+)?)$"
       new_version=$(get_version)
       if [[ "$new_version" == "$old_version" ]]; then
         exit 0
