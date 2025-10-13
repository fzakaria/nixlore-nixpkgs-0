From: "nathan" <nathan0x28A@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mgba: add desktop file
Date: Mon, 13 Oct 2025 08:49:37 +0000
Message-ID: <451601.patch.fd60def6163e@nixpkgs.nixlore.dev>
In-Reply-To: <451601@nixpkgs.nixlore.dev>
References: <451601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451601/commits/fd60def6163e30b8db930f13d5274540f7d85f27
X-GitHub-Login: nathan0x28A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mg/mgba/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
index 3c8c2823445f..468c9c6e3bbb 100644
--- a/pkgs/by-name/mg/mgba/package.nix
+++ b/pkgs/by-name/mg/mgba/package.nix
@@ -82,6 +82,15 @@ stdenv.mkDerivation (finalAttrs: {
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/applications
+    mv $src/res/mgba-qt.desktop $out/share/applications
+
+    runHook postInstall
+  '';
+
   meta = {
     homepage = "https://mgba.io";
     description = "Modern GBA emulator with a focus on accuracy";
