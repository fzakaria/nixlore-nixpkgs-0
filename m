From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] data/fonts/open-relay: use installFonts
Date: Mon, 18 May 2026 15:52:11 +0000
Message-ID: <521626.patch.318f67fcf0a5@nixpkgs.nixlore.dev>
In-Reply-To: <521626@nixpkgs.nixlore.dev>
References: <521626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521626/commits/318f67fcf0a58542726eed1c2b6cf25425a8dcb3
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/open-relay/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/data/fonts/open-relay/default.nix b/pkgs/data/fonts/open-relay/default.nix
index caeb085fa28c..db897c3c1ab4 100644
--- a/pkgs/data/fonts/open-relay/default.nix
+++ b/pkgs/data/fonts/open-relay/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 let
@@ -19,14 +20,11 @@ let
         hash = "sha256-UI3JP/5Os7xWB07dwlEpWuDMG1awpsOr0itmZpxGtyg=";
       };
 
-      installPhase = ''
-        runHook preInstall
+      sourceRoot = "${finalAttrs.src.name}/${directory}";
+      nativeBuildInputs = [ installFonts ];
 
-
-        install -D -m444 -t "$out/share/fonts/truetype" "${directory}/"*.ttf
-        install -D -m644 -t "$out/share/doc/${finalAttrs.pname}-${finalAttrs.version}" "${directory}/OFL.txt"
-
-        runHook postInstall
+      postInstall = ''
+        install -D -m644 -t "$out/share/doc/${finalAttrs.pname}-${finalAttrs.version}" OFL.txt
       '';
 
       meta = {
