From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cabinpkg: use toml11_4
Date: Sat, 13 Sep 2025 17:28:35 +0000
Message-ID: <442681.patch.7dc8fc1d63f4@nixpkgs.nixlore.dev>
In-Reply-To: <442681@nixpkgs.nixlore.dev>
References: <442681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442681/commits/7dc8fc1d63f45fcb43cd920a735933c048df5936
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This replaced the ad-hoc toml11 4.2.0 build with toml11_4 from #442668
---
 pkgs/by-name/ca/cabinpkg/package.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ca/cabinpkg/package.nix b/pkgs/by-name/ca/cabinpkg/package.nix
index 31d35851dcf8..906a4e74e04a 100644
--- a/pkgs/by-name/ca/cabinpkg/package.nix
+++ b/pkgs/by-name/ca/cabinpkg/package.nix
@@ -6,19 +6,10 @@
   libgit2,
   curl,
   fmt,
+  toml11_4,
   nlohmann_json,
   pkg-config,
 }:
-
-let
-  toml11 = fetchFromGitHub rec {
-    owner = "ToruNiina";
-    repo = "toml11";
-    version = "4.2.0";
-    tag = "v${version}";
-    sha256 = "sha256-NUuEgTpq86rDcsQnpG0IsSmgLT0cXhd1y32gT57QPAw=";
-  };
-in
 stdenv.mkDerivation rec {
   pname = "cabinpkg";
   version = "0.11.1";
@@ -40,6 +31,7 @@ stdenv.mkDerivation rec {
     libgit2
     fmt
     tbb_2021
+    toml11_4
     nlohmann_json
     curl
   ];
@@ -51,11 +43,6 @@ stdenv.mkDerivation rec {
        --replace-fail "git -C \$@ reset --hard v4.2.0" ":"
   '';
 
-  preBuild = ''
-    mkdir -p build/DEPS/
-    cp -rf ${toml11} build/DEPS/toml11
-  '';
-
   makeFlags = [
     "RELEASE=1"
     "COMMIT_HASH="
