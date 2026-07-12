From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/77] ocis_5-bin: drop `x86_64-darwin` from update script
Date: Sun, 12 Jul 2026 19:58:51 +0000
Message-ID: <541166.patch.28a7b26e3a05@nixpkgs.nixlore.dev>
In-Reply-To: <541166@nixpkgs.nixlore.dev>
References: <541166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541166/commits/28a7b26e3a055b089a7c30ad292e537467eb48cc
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocis_5-bin/package.nix | 3 +--
 pkgs/by-name/oc/ocis_5-bin/update.py   | 1 -
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocis_5-bin/package.nix b/pkgs/by-name/oc/ocis_5-bin/package.nix
index 2453d3df8c00..00e35dfab40c 100644
--- a/pkgs/by-name/oc/ocis_5-bin/package.nix
+++ b/pkgs/by-name/oc/ocis_5-bin/package.nix
@@ -30,7 +30,6 @@ let
       hash_amd64-linux = "sha256-tmUfDKLO35qCs1hauJQKhJhcnMhqOpcqDFtAggMFhLE=";
       hash_arm64-linux = "sha256-ggRDW1cnTHMQKvOvCDH3eptH3O3PgYaondlzOGHTjio=";
       hash_arm-linux = "sha256-uMLRow1NeHufSI5B4k5qSIfH3lTxg+WxzLxgdedAz40=";
-      hash_amd64-darwin = "sha256-LZ6n/f2MdbFaPnBCoJqZZ7HQiLG3Z6ZoatgFsxaFvMc=";
       hash_arm64-darwin = "sha256-k5X2ZInFS/HlToOZPX23TRJqlx/XM1ZG++Xr4BHn8SY=";
     }
     ."hash_${arch}-${os}";
@@ -73,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.intersectLists lib.platforms.linux (
         lib.platforms.arm ++ lib.platforms.aarch64 ++ lib.platforms.x86
       ))
-      ++ (lib.intersectLists lib.platforms.darwin (lib.platforms.aarch64 ++ lib.platforms.x86_64));
+      ++ lib.platforms.darwin;
 
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     mainProgram = "ocis";
diff --git a/pkgs/by-name/oc/ocis_5-bin/update.py b/pkgs/by-name/oc/ocis_5-bin/update.py
index c2f717cb41d5..8436e735b6cb 100755
--- a/pkgs/by-name/oc/ocis_5-bin/update.py
+++ b/pkgs/by-name/oc/ocis_5-bin/update.py
@@ -251,7 +251,6 @@ def main():
 
     systems = [
         ("darwin", "arm64", "aarch64-darwin"),
-        ("darwin", "amd64", "x86_64-darwin"),
         ("linux", "arm64", "aarch64-linux"),
         ("linux", "arm", "armv7l-linux"),
         ("linux", "amd64", "x86_64-linux"),
