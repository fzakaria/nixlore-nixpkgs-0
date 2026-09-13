From: "Georgi Dimitrov" <georgijd92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] panvimdoc: 4.0.1 -> 5.0.0
Date: Sun, 13 Sep 2026 09:37:31 +0000
Message-ID: <562836.patch.9730c3ac72bc@nixpkgs.nixlore.dev>
In-Reply-To: <562836@nixpkgs.nixlore.dev>
References: <562836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562836/commits/9730c3ac72bc885b181fce15795a4a180ad6805b
X-GitHub-Login: geodimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/panvimdoc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/panvimdoc/package.nix b/pkgs/by-name/pa/panvimdoc/package.nix
index 5ce0eabfc22b..e07cc549d9f5 100644
--- a/pkgs/by-name/pa/panvimdoc/package.nix
+++ b/pkgs/by-name/pa/panvimdoc/package.nix
@@ -10,20 +10,20 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "panvimdoc";
-  version = "4.0.1";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "kdheepak";
     repo = "panvimdoc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HmEBPkNELHC7Xy0v730sQWZyPPwFdIBUcELzNtrWwzQ=";
+    hash = "sha256-O1Ufn9TEO6M8dbPa0nxArXdG3Vsi1Q+zA82kTi5wjks";
   };
 
   nativeBuildInputs = [ makeWrapper ];
 
   buildPhase = ''
     runHook preBuild
-    install -Dm444 scripts/* -t $out/share/scripts
+    find scripts -maxdepth 1 -type f -exec install -Dm444 {} -t $out/share/scripts \;
     install -Dm444 lib/* -t $out/share/lib
     install -Dm755 panvimdoc.sh -t $out/share
     runHook postBuild
