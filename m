From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/59] stereotool: use Qt6 kdialog
Date: Sat, 02 Aug 2025 07:02:18 +0000
Message-ID: <430298.patch.5e3ed2553b05@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/5e3ed2553b05bd6860b1449e8576eadc7a159c66
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stereotool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stereotool/package.nix b/pkgs/by-name/st/stereotool/package.nix
index e76be7a5629c..ae514189b79b 100644
--- a/pkgs/by-name/st/stereotool/package.nix
+++ b/pkgs/by-name/st/stereotool/package.nix
@@ -8,7 +8,7 @@
   alsa-lib,
   bzip2,
   zlib,
-  libsForQt5,
+  kdePackages,
   libgcc,
   makeWrapper,
   copyDesktopItems,
@@ -162,9 +162,9 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     install -Dm755 alsa $out/bin/stereo_tool_gui
-    wrapProgram $out/bin/stereo_tool_gui --prefix PATH : ${lib.makeBinPath [ libsForQt5.kdialog ]}
+    wrapProgram $out/bin/stereo_tool_gui --prefix PATH : ${lib.makeBinPath [ kdePackages.kdialog ]}
     install -Dm755 jack $out/bin/stereo_tool_gui_jack
-    wrapProgram $out/bin/stereo_tool_gui_jack --prefix PATH : ${lib.makeBinPath [ libsForQt5.kdialog ]}
+    wrapProgram $out/bin/stereo_tool_gui_jack --prefix PATH : ${lib.makeBinPath [ kdePackages.kdialog ]}
     install -Dm755 cmd $out/bin/stereo_tool_cmd
     mkdir -p $out/share/icons/hicolor/48x48/apps
     cp stereo-tool-icon.png $out/share/icons/hicolor/48x48/apps/stereo-tool-icon.png
