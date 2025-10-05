From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.musescore: adapt test to 4.6.0 and beyond
Date: Sun, 05 Oct 2025 09:53:56 +0000
Message-ID: <448796.patch.21008a6b5270@nixpkgs.nixlore.dev>
In-Reply-To: <448796@nixpkgs.nixlore.dev>
References: <448796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448796/commits/21008a6b5270ae4142741e9c0908a7596df67902
X-GitHub-Login: Aras14HD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/musescore.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/musescore.nix b/nixos/tests/musescore.nix
index 832fac93e7cb..a0497bd81f5d 100644
--- a/nixos/tests/musescore.nix
+++ b/nixos/tests/musescore.nix
@@ -5,9 +5,15 @@ let
   customMuseScoreConfig = hostPkgs.writeText "MuseScore4.ini" ''
     [application]
     hasCompletedFirstLaunchSetup=true
+    welcomeDialogLastShownIndex=0
+    welcomeDialogLastShownVersion=${hostPkgs.musescore.version}
+    welcomeDialogShowOnStartup=false
 
     [project]
     preferredScoreCreationMode=1
+
+    [tours]
+    lastShownTours=",project_opened/input-by-duration"
   '';
 in
 {
@@ -66,7 +72,7 @@ in
 
       machine.sleep(2)
 
-      machine.send_key("tab")
+      machine.send_key("right")
       # Type the beginning of https://de.wikipedia.org/wiki/Alle_meine_Entchen
       machine.send_chars("cdef6gg5aaaa7g")
       machine.sleep(1)
@@ -79,15 +85,14 @@ in
       # Wait until the Print dialogue appears.
       machine.wait_for_window("Print")
 
-      machine.screenshot("MuseScore4")
+      machine.screenshot("MuseScore3")
       machine.send_key("alt-p")
-      machine.sleep(1)
-
-      machine.screenshot("MuseScore5")
 
       # Wait until PDF is exported
       machine.wait_for_file('"/root/Untitled score.pdf"')
 
+      machine.screenshot("MuseScore4")
+
       ## Check that it contains the title of the score
       machine.succeed('pdfgrep "Untitled score" "/root/Untitled score.pdf"')
       machine.copy_from_vm("/root/Untitled score.pdf")
