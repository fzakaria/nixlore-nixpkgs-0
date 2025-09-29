From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] orthorobot: split out build phase commands
Date: Mon, 29 Sep 2025 16:45:14 +0000
Message-ID: <447230.patch.32f21bc9f2b2@nixpkgs.nixlore.dev>
In-Reply-To: <447230@nixpkgs.nixlore.dev>
References: <447230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447230/commits/32f21bc9f2b2cb7f56a658ea0cbfaef3e912547d
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/or/orthorobot/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orthorobot/package.nix b/pkgs/by-name/or/orthorobot/package.nix
index f9a9cb3287c5..39fe0f7f0113 100644
--- a/pkgs/by-name/or/orthorobot/package.nix
+++ b/pkgs/by-name/or/orthorobot/package.nix
@@ -58,10 +58,15 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  installPhase = ''
-    runHook preInstall
+  buildPhase = ''
+    runHook preBuild
     zip -9 -r orthorobot.love ./*
     strip-nondeterminism --type zip orthorobot.love
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
     install -Dm444 -t $out/share/games/lovegames/ orthorobot.love
     makeWrapper ${love}/bin/love $out/bin/orthorobot \
                 --add-flags $out/share/games/lovegames/orthorobot.love
