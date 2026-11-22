From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: run pre/post check hooks
Date: Sun, 22 Nov 2026 03:54:12 +0000
Message-ID: <591578.patch.e8f930cecf22@nixpkgs.nixlore.dev>
In-Reply-To: <591578@nixpkgs.nixlore.dev>
References: <591578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591578/commits/e8f930cecf223f5621229f952ba5958f171fb8fa
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 78e88d9af700..f8db6c9e694c 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -1059,7 +1059,9 @@ stdenv.mkDerivation (
           ++ optional buildSwscale "libswscale";
       in
       ''
+        runHook preCheck
         ${ldLibraryPathEnv}="${lib.concatStringsSep ":" libsToLink}" make check -j$NIX_BUILD_CORES
+        runHook postCheck
       '';
 
     outputs =
