From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-pipe-viewer: 0.5.6 -> 0.5.8
Date: Sat, 14 Mar 2026 01:32:26 +0000
Message-ID: <499726.patch.30b141fe26da@nixpkgs.nixlore.dev>
In-Reply-To: <499726@nixpkgs.nixlore.dev>
References: <499726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499726/commits/30b141fe26da404f682e030a1c8060c36c2e3f9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/pipe-viewer/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/pipe-viewer/default.nix b/pkgs/applications/video/pipe-viewer/default.nix
index f9b64030344b..d39b87532508 100644
--- a/pkgs/applications/video/pipe-viewer/default.nix
+++ b/pkgs/applications/video/pipe-viewer/default.nix
@@ -25,6 +25,8 @@ let
       FilePath
       GetoptLong
       HTTPMessage
+      IOCompress
+      IOCompressBrotli
       JSON
       JSONXS
       LWPProtocolHttps
@@ -43,13 +45,13 @@ let
 in
 buildPerlModule rec {
   pname = "pipe-viewer";
-  version = "0.5.6";
+  version = "0.5.8";
 
   src = fetchFromGitHub {
     owner = "trizen";
     repo = "pipe-viewer";
-    rev = version;
-    hash = "sha256-ZcO07zDMXSFOWIC0XHqeqjgPJXzWWh8G2szTkvF8OjM=";
+    tag = version;
+    hash = "sha256-24y/4NfGAyGkn9kUnuEoibkzUPBkgabE/Jp7NUNIHco=";
   };
 
   nativeBuildInputs = [ makeWrapper ] ++ lib.optionals withGtk3 [ wrapGAppsHook3 ];
@@ -81,6 +83,7 @@ buildPerlModule rec {
 
   postFixup = ''
     wrapProgram "$out/bin/pipe-viewer" \
+      --prefix PERL5LIB : "$PERL5LIB" \
       --prefix PATH : "${
         lib.makeBinPath [
           ffmpeg
@@ -93,6 +96,7 @@ buildPerlModule rec {
   + lib.optionalString withGtk3 ''
     # make xdg-open overrideable at runtime
     wrapProgram "$out/bin/gtk-pipe-viewer" ''${gappsWrapperArgs[@]} \
+      --prefix PERL5LIB : "$PERL5LIB" \
       --prefix PATH : "${
         lib.makeBinPath [
           ffmpeg
