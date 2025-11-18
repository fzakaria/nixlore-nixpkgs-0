From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] google-fonts: add unstable updater
Date: Tue, 18 Nov 2025 20:29:01 +0000
Message-ID: <462998.patch.6db40a22a78f@nixpkgs.nixlore.dev>
In-Reply-To: <462998@nixpkgs.nixlore.dev>
References: <462998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462998/commits/6db40a22a78fe4a2c6ada14bb95cc71fb11e2c6c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-fonts/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/go/google-fonts/package.nix b/pkgs/by-name/go/google-fonts/package.nix
index 4e43b4313c61..dd6b9c40b1e8 100644
--- a/pkgs/by-name/go/google-fonts/package.nix
+++ b/pkgs/by-name/go/google-fonts/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   fonts ? [ ],
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -68,6 +69,10 @@ stdenvNoCC.mkDerivation {
       ''
   );
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     homepage = "https://fonts.google.com";
     description = "Font files available from Google Fonts";
