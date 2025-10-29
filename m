From: "vlad" <vlad@vladevpayne.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisparr 2.0.0.1282 -> 3.0.1.1319
Date: Wed, 29 Oct 2025 02:15:04 +0000
Message-ID: <456648.patch.662a7334c51f@nixpkgs.nixlore.dev>
In-Reply-To: <456648@nixpkgs.nixlore.dev>
References: <456648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456648/commits/662a7334c51f7f1abd09f96d203fb129e294ab93
X-GitHub-Login: Eviepayne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr/package.nix | 10 +++++-----
 pkgs/by-name/wh/whisparr/update.sh   |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wh/whisparr/package.nix b/pkgs/by-name/wh/whisparr/package.nix
index 82ee0911960c..827d197c9edf 100644
--- a/pkgs/by-name/wh/whisparr/package.nix
+++ b/pkgs/by-name/wh/whisparr/package.nix
@@ -29,16 +29,16 @@ let
     ."${system}" or (throw "Unsupported system: ${system}");
   hash =
     {
-      arm64-linux-hash = "sha256-AGERhD8EiTkaXw7GWVaWPFVuQkclSarNOGMgs+6zxfI=";
-      arm64-osx-hash = "sha256-AUZoAAEmgrb1A7OKLc7QOliGTgctD9MuM9rqNWQ3ySM=";
-      x64-linux-hash = "sha256-ZRbV1nxAIiHUL8DzmlAJRcFOnl5t8+ur3zXhw29mUfk=";
-      x64-osx-hash = "sha256-WfR0x89wQNAiLYX1Dg5AsEuiqHSX9IhhxEOoVuPjRH8=";
+      arm64-linux-hash = "sha256-J0YTkb7okYRK0mEqP75i4opdg3SwBhjZA6gKbWGQgOs=";
+      arm64-osx-hash = "sha256-cjgZMGdvd/0ZgRvXn16KrN9Xkz/b6F/YYUY2DPiquqE=";
+      x64-linux-hash = "sha256-xPDtIeb5I6Pyc0D1b3WIF9L5oTuuT9cHdgiKC2Gmd5k=";
+      x64-osx-hash = "sha256-niW7hGs46VKMXXV5pW63KN/w/dOC31riKkEKmU4twWE=";
     }
     ."${arch}-${os}-hash";
 in
 stdenv.mkDerivation rec {
   pname = "whisparr";
-  version = "2.0.0.1282";
+  version = "3.0.1.1319";
 
   src = fetchurl {
     name = "${pname}-${arch}-${os}-${version}.tar.gz";
diff --git a/pkgs/by-name/wh/whisparr/update.sh b/pkgs/by-name/wh/whisparr/update.sh
index 0ef19ea4d8ad..49084e7663ad 100755
--- a/pkgs/by-name/wh/whisparr/update.sh
+++ b/pkgs/by-name/wh/whisparr/update.sh
@@ -22,7 +22,7 @@ updateHash()
   hashKey="${system}-hash"
 
   echo "Updating the hash for the \`${system}\` system..."
-  url="https://whisparr.servarr.com/v1/update/nightly/updatefile?runtime=netcore&version=${version}&arch=${arch}&os=${os}"
+  url="https://whisparr.servarr.com/v1/update/eros/updatefile?runtime=netcore&version=${version}&arch=${arch}&os=${os}"
   hash=$(nix-prefetch-url --type sha256 --name "whisparr-$system-$version.tar.gz" "$url")
   sriHash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$hash")"
 
@@ -36,7 +36,7 @@ echo "Current version: \`$currentVersion\`."
 
 echo "Fetching the latest version..."
 latestVersion=$(
-  curl -s "https://whisparr.servarr.com/v1/update/nightly/changes?runtime=netcore&os=linux" |
+  curl -s "https://whisparr.servarr.com/v1/update/eros/changes?runtime=netcore&os=linux" |
   jq -r .[0].version
 )
 
