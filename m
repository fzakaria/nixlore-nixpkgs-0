From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itsycal: 0.15.10 -> 0.15.12
Date: Thu, 23 Apr 2026 12:39:02 +0000
Message-ID: <512761.patch.b52547f3e496@nixpkgs.nixlore.dev>
In-Reply-To: <512761@nixpkgs.nixlore.dev>
References: <512761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512761/commits/b52547f3e496c3cc2f1132283efb2a9aa3a252db
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itsycal/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/it/itsycal/package.nix b/pkgs/by-name/it/itsycal/package.nix
index f5e0c161ab44..41bac816c8cb 100644
--- a/pkgs/by-name/it/itsycal/package.nix
+++ b/pkgs/by-name/it/itsycal/package.nix
@@ -6,18 +6,19 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "itsycal";
-  version = "0.15.10";
+  version = "0.15.12";
 
   src = fetchzip {
     url = "https://itsycal.s3.amazonaws.com/Itsycal-${finalAttrs.version}.zip";
-    hash = "sha256-6+E/4SbRIChJMc2VDMNYongsAWRtcFxtIj6lvTiexrU=";
+    hash = "sha256-2Xu1ZQnNl0o2/AYOIjxZPDnc0TxMXrqKej7CCZEVV9I=";
+    stripRoot = false;
   };
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p "$out/Applications/Itsycal.app"
-    cp -R . "$out/Applications/Itsycal.app"
+    mkdir -p "$out/Applications"
+    cp -R Itsycal.app "$out/Applications/"
 
     runHook postInstall
   '';
