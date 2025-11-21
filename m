From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] draupnir: modernize
Date: Fri, 21 Nov 2025 03:37:21 +0000
Message-ID: <463630.patch.54c7fdceff7e@nixpkgs.nixlore.dev>
In-Reply-To: <463630@nixpkgs.nixlore.dev>
References: <463630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463630/commits/54c7fdceff7ee33a2e164aeb47d7b5a520c6ff2e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/draupnir/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
index b2264759b1d9..0a0dfdc05d16 100644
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
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Moderation tool for Matrix";
     homepage = "https://github.com/the-draupnir-project/Draupnir";
     longDescription = ''
@@ -114,8 +114,8 @@ stdenv.mkDerivation rec {
       A Synapse module is also available to apply the same rulesets the bot
       uses across an entire homeserver.
     '';
-    license = licenses.afl3;
-    maintainers = with maintainers; [ RorySys ];
+    license = lib.licenses.afl3;
+    maintainers = with lib.maintainers; [ RorySys ];
     mainProgram = "draupnir";
   };
-}
+})
