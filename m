From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: fix PWA functionality
Date: Sat, 13 Sep 2025 12:37:22 +0000
Message-ID: <442611.patch.912daf25f6e2@nixpkgs.nixlore.dev>
In-Reply-To: <442611@nixpkgs.nixlore.dev>
References: <442611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442611/commits/912daf25f6e267c8b59b3bf79f38cac300a8d4e4
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsoft-edge/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 360ddbba288f..9622b9deba4b 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -262,6 +262,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postInstall = ''
+    (cd $out/bin && ln -s microsoft-edge microsoft-edge-stable)
+  '';
+
   passthru.updateScript = ./update.py;
 
   meta = {
