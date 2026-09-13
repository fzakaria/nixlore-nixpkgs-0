From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-relay: use installFonts hook and declare outputs
Date: Sun, 13 Sep 2026 03:48:45 +0000
Message-ID: <562764.patch.aa18ebaf8cf9@nixpkgs.nixlore.dev>
In-Reply-To: <562764@nixpkgs.nixlore.dev>
References: <562764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562764/commits/aa18ebaf8cf903688b5a1ca17d26c680384913cf
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/open-relay/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/open-relay/default.nix b/pkgs/data/fonts/open-relay/default.nix
index b8dc21f6c84c..e2750734dd36 100644
--- a/pkgs/data/fonts/open-relay/default.nix
+++ b/pkgs/data/fonts/open-relay/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 let
@@ -19,16 +20,23 @@ let
         hash = "sha256-2vgpzbiNuGd8p8fnvt8OTY28bVnoKtFj0TXjaOBFids=";
       };
 
+      outputs = [
+        "out"
+        "doc"
+      ];
+
       installPhase = ''
         runHook preInstall
 
-
-        install -D -m444 -t "$out/share/fonts/truetype" "${directory}/"*.ttf
         install -D -m644 -t "$out/share/doc/${finalAttrs.pname}-${finalAttrs.version}" "${directory}/OFL.txt"
 
         runHook postInstall
       '';
 
+      nativeBuildInputs = [
+        installFonts
+      ];
+
       meta = {
         homepage = "https://www.kreativekorp.com/software/fonts/index.shtml";
         description = "Free and open source fonts from Kreative Software";
