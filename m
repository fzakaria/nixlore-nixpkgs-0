From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] ytmdesktop: fix
Date: Mon, 28 Sep 2026 12:53:29 +0000
Message-ID: <567863.patch.683d24b5cfdc@nixpkgs.nixlore.dev>
In-Reply-To: <567863@nixpkgs.nixlore.dev>
References: <567863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567863/commits/683d24b5cfdc830208f7d597eb614df5c9dac4c6
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytmdesktop/package.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
index fc54444e2da3..f6cd1f87a431 100644
--- a/pkgs/by-name/yt/ytmdesktop/package.nix
+++ b/pkgs/by-name/yt/ytmdesktop/package.nix
@@ -57,10 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     # instead of running git during the build process
     # use the .COMMIT file generated in the fetcher FOD
     ./git-rev-parse.patch
-
-    # Remove after upstream updates to Yarn 4.14
-    # https://github.com/ytmdesktop/ytmdesktop/blob/v2.0.11/package.json#L77
-    ./yarn-4.14-support.patch
   ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
@@ -75,12 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes patches;
-    hash = "";
-    # <<<<<<< HEAD
-    #     hash = "sha256-oDouMkHjvENQrGBHfgGC/+ZBRJSAdXR+f2Fb0fkM9Sw=";
-    # =======
-    #     hash = "sha256-G/ASfWCR9euEs76TWV3DUbvwVjpb73gjdPngAiDHL+w=";
-    # >>>>>>> upstream/master
+    hash = "sha256-18H8hlhMPwBptTd2oBY2pjLgAnxG9QNzcjmney4EaMc=";
   };
 
   nativeBuildInputs = [
