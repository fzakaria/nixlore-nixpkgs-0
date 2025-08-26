From: "Curious" <Curious@curious.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] remove buildPhase
Date: Tue, 26 Aug 2025 17:15:45 +0000
Message-ID: <437189.patch.a4b1eef174f5@nixpkgs.nixlore.dev>
In-Reply-To: <437189@nixpkgs.nixlore.dev>
References: <437189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437189/commits/a4b1eef174f57e3589a00ebd4f164eed4de8540f
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-wanxiang/package.nix | 24 -----------------------
 1 file changed, 24 deletions(-)

diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
index ee4f4c1d55e9..56be0089b224 100644
--- a/pkgs/by-name/ri/rime-wanxiang/package.nix
+++ b/pkgs/by-name/ri/rime-wanxiang/package.nix
@@ -2,8 +2,6 @@
   lib,
   fetchFromGitHub,
   stdenvNoCC,
-  librime,
-  rime-data,
   nix-update-script,
 }:
 
@@ -18,28 +16,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-tCQ2mPOw7meA7ex7e4BgVco86MNNtxsSC9L6oaVebo4=";
   };
 
-  nativeBuildInputs = [
-    librime
-  ];
-
-  buildInputs = [
-    rime-data
-  ];
-
-  dontConfigure = true;
-
-  buildPhase = ''
-    runHook preBuild
-
-    for s in *.schema.yaml; do
-        rime_deployer --compile "$s" . ${rime-data}/share/rime-data ./build
-    done
-
-    rm build/*.txt
-
-    runHook postBuild
-  '';
-
   installPhase = ''
     runHook preInstall
 
