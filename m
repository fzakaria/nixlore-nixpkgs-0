From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ftl-profile-editor: run install hooks
Date: Mon, 13 Oct 2025 14:18:08 +0000
Message-ID: <451682.patch.a8f528967755@nixpkgs.nixlore.dev>
In-Reply-To: <451682@nixpkgs.nixlore.dev>
References: <451682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451682/commits/a8f5289677556ef8e0a367e505a0661ab2a4b56f
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ft/ftl-profile-editor/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ft/ftl-profile-editor/package.nix b/pkgs/by-name/ft/ftl-profile-editor/package.nix
index 81e04e485212..bd43a12b6715 100644
--- a/pkgs/by-name/ft/ftl-profile-editor/package.nix
+++ b/pkgs/by-name/ft/ftl-profile-editor/package.nix
@@ -23,11 +23,15 @@ maven.buildMavenPackage {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/share/FTLProfileEditor
     install -Dm644 target/FTLProfileEditor.jar $out/share/FTLProfileEditor
 
     makeWrapper ${lib.getExe' jre "java"} $out/bin/FTLProfileEditor \
       --add-flags "-jar $out/share/FTLProfileEditor/FTLProfileEditor.jar"
+
+    runHook postInstall
   '';
 
   meta = {
