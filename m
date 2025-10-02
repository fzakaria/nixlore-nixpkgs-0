From: "Noah Markert" <RamReso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beyond-all-reason: add desktop item
Date: Thu, 02 Oct 2025 17:59:27 +0000
Message-ID: <448043.patch.f26d273cc204@nixpkgs.nixlore.dev>
In-Reply-To: <448043@nixpkgs.nixlore.dev>
References: <448043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448043/commits/f26d273cc20489e9e946db13eb6ff6a48ce35c36
X-GitHub-Login: RamReso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/by-name/be/beyond-all-reason/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/be/beyond-all-reason/package.nix b/pkgs/by-name/be/beyond-all-reason/package.nix
index 65190afee71d..380da7ac703e 100644
--- a/pkgs/by-name/be/beyond-all-reason/package.nix
+++ b/pkgs/by-name/be/beyond-all-reason/package.nix
@@ -12,12 +12,21 @@ let
     url = "https://github.com/beyond-all-reason/BYAR-Chobby/releases/download/v${version}/Beyond-All-Reason-${version}.AppImage";
     hash = "sha256-ZJW5BdxxqyrM2TJTO0SBp4BXt3ILyi77EZx73X8hqJE=";
   };
+  appimageContents = appimageTools.extract { inherit pname version src; };
 in
 appimageTools.wrapType2 {
   inherit pname version src;
 
   extraPkgs = pkgs: [ openal ];
 
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/beyond-all-reason.desktop $out/share/applications/beyond-all-reason.desktop
+    install -m 444 -D ${appimageContents}/beyond-all-reason.png \
+      $out/share/icons/hicolor/256x256/apps/beyond-all-reason.png
+    substituteInPlace $out/share/applications/beyond-all-reason.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=beyond-all-reason'
+  '';
+
   meta = {
     homepage = "https://www.beyondallreason.info/";
     downloadPage = "https://www.beyondallreason.info/download";
