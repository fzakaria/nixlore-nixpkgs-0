From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aseprite: 1.3.17.2 -> 1.3.18.1
Date: Sat, 25 Jul 2026 14:58:39 +0000
Message-ID: <545631.patch.df7e7b33f764@nixpkgs.nixlore.dev>
In-Reply-To: <545631@nixpkgs.nixlore.dev>
References: <545631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545631/commits/df7e7b33f764ae4e543290b31dec2f3031f7d8ec
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/aseprite/package.nix | 26 +++++++++++++------------
 pkgs/by-name/as/aseprite/update.sh   | 29 ++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+), 12 deletions(-)
 create mode 100755 pkgs/by-name/as/aseprite/update.sh

diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
index 320119581331..39d79cd41f4c 100644
--- a/pkgs/by-name/as/aseprite/package.nix
+++ b/pkgs/by-name/as/aseprite/package.nix
@@ -32,29 +32,29 @@
   zlib,
 }:
 
-let
-  asepriteStrings = fetchFromGitHub {
-    owner = "aseprite";
-    repo = "strings";
-    rev = "0f49265d7e7aea4b862b7d1e670ed969e8a469b8";
-    hash = "sha256-S3YkWA5ECvyyqGvojDhIZci04CTjbJzTQiJ5FZsB4lU=";
-  };
-in
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "aseprite";
-  version = "1.3.17.2";
+  version = "1.3.18.1";
 
   src = fetchFromGitHub {
     owner = "aseprite";
     repo = "aseprite";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-+rLrk/c3WLqNhXQ7J0eeqZ3h4PsbZad61Cxw0RubWgk=";
+    hash = "sha256-uItjmYg21Ph2QIYFKm0N6kVwJtedH0aVKm8hSbQcJIM=";
+  };
+
+  asepriteStrings = fetchFromGitHub {
+    owner = "aseprite";
+    repo = "strings";
+    rev = "417074f649f359f98511fc87a707c276d87f5739";
+    hash = "sha256-5bB7yK4eJHhkUwGYtIFYdFXpRrBt69VBbTh7EmPFI08=";
   };
 
-  # Translation files are copied without overwriting existing ones to preserve the potentially more up-to-date English file from the main source.
+  # Translation files are copied without overwriting existing ones to preserve
+  # the potentially more up-to-date English file from the main source.
   postUnpack = ''
-    cp --no-clobber ${asepriteStrings}/* "$sourceRoot/data/strings"
+    cp --no-clobber ${finalAttrs.asepriteStrings}/* "$sourceRoot/data/strings"
   '';
 
   nativeBuildInputs = [
@@ -175,6 +175,8 @@ clangStdenv.mkDerivation (finalAttrs: {
     rmdir "$out/bin" 2>/dev/null || true
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     homepage = "https://www.aseprite.org/";
     description = "Animated sprite editor & pixel art tool";
diff --git a/pkgs/by-name/as/aseprite/update.sh b/pkgs/by-name/as/aseprite/update.sh
new file mode 100755
index 000000000000..78df3dc03500
--- /dev/null
+++ b/pkgs/by-name/as/aseprite/update.sh
@@ -0,0 +1,29 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq nix nix-update
+
+set -euo pipefail
+
+curl_github() {
+  curl -fsSL -H 'Accept: application/vnd.github+json' ${GITHUB_TOKEN:+--user ":$GITHUB_TOKEN"} "$@"
+}
+
+nix-update aseprite
+
+version=$(nix eval --raw --file . aseprite.version)
+release_date=$(
+  curl_github "https://api.github.com/repos/aseprite/aseprite/releases/tags/v$version" \
+  | jq --exit-status --raw-output '.published_at'
+)
+
+strings_rev=$(
+  curl_github "https://api.github.com/repos/aseprite/strings/commits?until=$release_date&per_page=1" \
+  | jq --exit-status --raw-output '.[0].sha'
+)
+
+current_strings_rev=$(nix eval --raw --file . aseprite.asepriteStrings.rev)
+if [[ $strings_rev != "$current_strings_rev" ]]; then
+  update-source-version aseprite \
+    --source-key=asepriteStrings \
+    --rev="$strings_rev" \
+    --ignore-same-version
+fi
