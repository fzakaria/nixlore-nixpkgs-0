From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.beets: fix plugin dependencies
Date: Tue, 14 Jul 2026 09:51:18 +0000
Message-ID: <541746.patch.206650be46b6@nixpkgs.nixlore.dev>
In-Reply-To: <541746@nixpkgs.nixlore.dev>
References: <541746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541746/commits/206650be46b6e20ce5e730a25b62a04fa0d65d28
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the runtime dependencies required by the metasync and tidal plugins.

Assisted-by: Codex (GPT-5)
---
 pkgs/development/python-modules/beets/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 9e6efcc22558..9817e6718439 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -59,6 +59,7 @@
   aacgain,
   beautifulsoup4,
   chromaprint,
+  dbus-python,
   discogs-client,
   ffmpeg,
   flac,
@@ -363,7 +364,10 @@ buildPythonPackage (finalAttrs: {
         mbsubmit = { };
         mbsync = { };
         mbpseudo = { };
-        metasync.testPaths = [ ];
+        metasync = {
+          propagatedBuildInputs = [ dbus-python ];
+          testPaths = [ ];
+        };
         missing.testPaths = [ ];
         mpdstats.propagatedBuildInputs = [ python-mpd2 ];
         mpdupdate = {
@@ -405,7 +409,7 @@ buildPythonPackage (finalAttrs: {
         substitute = {
           testPaths = [ ];
         };
-        tidal = { };
+        tidal.propagatedBuildInputs = [ requests-oauthlib ];
         the = { };
         titlecase.propagatedBuildInputs = [ titlecase ];
         thumbnails = {
