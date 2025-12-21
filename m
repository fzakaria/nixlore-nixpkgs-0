From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] draupnir: modernize
Date: Sun, 21 Dec 2025 15:58:53 +0000
Message-ID: <472990.patch.1c6136fed2bc@nixpkgs.nixlore.dev>
In-Reply-To: <472990@nixpkgs.nixlore.dev>
References: <472990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472990/commits/1c6136fed2bcc126c2976f9095e0a9954218408d
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 54c7fdceff7ee33a2e164aeb47d7b5a520c6ff2e)
---
 pkgs/by-name/dr/draupnir/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
index 4b9b7715cdb7..0a0dfdc05d16 100644
--- a/pkgs/by-name/dr/draupnir/package.nix
+++ b/pkgs/by-name/dr/draupnir/package.nix
@@ -20,14 +20,14 @@ let
   nodeSources = srcOnly nodejs;
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "draupnir";
   version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "the-draupnir-project";
     repo = "Draupnir";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-I9DYiNxD95pzHVsgZ/hJwHfrsVqE/eBALNiePVNDpy0=";
   };
 
@@ -42,13 +42,13 @@ stdenv.mkDerivation rec {
   ++ lib.optional stdenv.hostPlatform.isDarwin cctools.libtool;
 
   offlineCache = fetchYarnDeps {
-    inherit src;
+    inherit (finalAttrs) src;
     hash = "sha256-kTdJ6zKNjH5CxcM9EvXzbz2Phrp5xI0+pvNwMLRmLgQ=";
   };
 
   preBuild = ''
     # install proper version info
-    echo "${version}-nix" > version.txt
+    echo "${finalAttrs.version}-nix" > version.txt
 
     # makes network requests
     sed -i 's/corepack //g' package.json
@@ -118,4 +118,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ RorySys ];
     mainProgram = "draupnir";
   };
-}
+})
