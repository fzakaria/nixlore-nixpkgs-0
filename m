From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: remove ffmpeg-headless from frontend propagatedBuildInputs
Date: Tue, 28 Jul 2026 22:41:20 +0000
Message-ID: <546853.patch.d67db5916d9e@nixpkgs.nixlore.dev>
In-Reply-To: <546853@nixpkgs.nixlore.dev>
References: <546853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546853/commits/d67db5916d9e43df5814cf00f2be6ce67aee9cd7
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only way open-webui calls to ffmpeg is through pydub, which already
encloses the necessary tool.
---
 pkgs/by-name/op/open-webui/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index a3dff0d45db2..68fee5e38585 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -5,7 +5,6 @@
   python3Packages,
   nixosTests,
   fetchurl,
-  ffmpeg-headless,
 }:
 let
   pname = "open-webui";
@@ -41,10 +40,6 @@ let
         --replace-fail "npm run pyodide:fetch && vite build" "vite build"
     '';
 
-    propagatedBuildInputs = [
-      ffmpeg-headless
-    ];
-
     env.CYPRESS_INSTALL_BINARY = "0"; # disallow cypress from downloading binaries in sandbox
     env.ONNXRUNTIME_NODE_INSTALL_CUDA = "skip";
     env.NODE_OPTIONS = "--max-old-space-size=8192";
