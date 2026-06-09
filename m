From: "capi1O" <18724661+capi1O@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beeper: rename launcher file to BeeperTexts.desktop to match app id used in DBUS signal
Date: Tue, 09 Jun 2026 13:46:50 +0000
Message-ID: <529945.patch.af716c4028d1@nixpkgs.nixlore.dev>
In-Reply-To: <529945@nixpkgs.nixlore.dev>
References: <529945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529945/commits/af716c4028d1bae380ead1d41ae6ec38e72aee80
X-GitHub-Login: capsudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index 43221a120944..2f9dce783873 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -52,8 +52,9 @@ appimageTools.wrapAppImage {
 
   extraInstallCommands = ''
     install -Dm 644 ${appimageContents}/beepertexts.png $out/share/icons/hicolor/512x512/apps/beepertexts.png
-    install -Dm 644 ${appimageContents}/beepertexts.desktop -t $out/share/applications/
-    substituteInPlace $out/share/applications/beepertexts.desktop --replace-fail "AppRun" "beeper"
+    # name desktop launcher BeeperTexts.desktop to match the ID used by launcher updates (DBUS signals sent using libunity)
+    install -Dm 644 ${appimageContents}/beepertexts.desktop $out/share/applications/BeeperTexts.desktop
+    substituteInPlace $out/share/applications/BeeperTexts.desktop --replace-fail "AppRun" "beeper"
 
     . ${makeWrapper}/nix-support/setup-hook
     wrapProgram $out/bin/beeper \
