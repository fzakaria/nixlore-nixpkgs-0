From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] redo: keep phases adjustable with hooks
Date: Thu, 04 Jun 2026 10:18:18 +0000
Message-ID: <527910.patch.ce4754c1e343@nixpkgs.nixlore.dev>
In-Reply-To: <527910@nixpkgs.nixlore.dev>
References: <527910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527910/commits/ce4754c1e343504586afc43a859aedef1a32f43a
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redo/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/re/redo/package.nix b/pkgs/by-name/re/redo/package.nix
index c47c0afb4500..cd523ef086cf 100644
--- a/pkgs/by-name/re/redo/package.nix
+++ b/pkgs/by-name/re/redo/package.nix
@@ -21,11 +21,15 @@ stdenv.mkDerivation {
   ];
 
   buildPhase = ''
+    runHook preBuild
     package/compile
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
     package/export $out/
+    runHook postInstall
   '';
 
   meta = {
