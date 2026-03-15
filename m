From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] open-relay: use installFonts hook and declare outputs
Date: Sun, 15 Mar 2026 11:02:21 +0000
Message-ID: <500040.patch.ed4e46148b83@nixpkgs.nixlore.dev>
In-Reply-To: <500040@nixpkgs.nixlore.dev>
References: <500040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500040/commits/ed4e46148b83c995f9ed93f761f47de7bbbe57dc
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
