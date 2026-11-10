From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] navidromePlugins.buildGoPlugin: run go tests
Date: Tue, 10 Nov 2026 12:49:54 +0000
Message-ID: <586076.patch.d5e9e6dcedf9@nixpkgs.nixlore.dev>
In-Reply-To: <586076@nixpkgs.nixlore.dev>
References: <586076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586076/commits/d5e9e6dcedf977c124b1ba0e569f3a74c3b88790
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: GitHub Copilot:gpt-5.6-sol
---
 .../navidrome/plugins/apple-music/package.nix |  2 ++
 .../na/navidrome/plugins/build-go-plugin.nix  | 20 ++++++++++++++++++-
 .../plugins/discord-rich-presence/package.nix |  2 ++
 .../listenbrainz-daily-playlist/package.nix   |  2 ++
 4 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/navidrome/plugins/apple-music/package.nix b/pkgs/by-name/na/navidrome/plugins/apple-music/package.nix
index 0f0d1bab4efa..707c266b4ad1 100644
--- a/pkgs/by-name/na/navidrome/plugins/apple-music/package.nix
+++ b/pkgs/by-name/na/navidrome/plugins/apple-music/package.nix
@@ -18,6 +18,8 @@ buildNavidromeGoPlugin (finalAttrs: {
 
   vendorHash = "sha256-G1B6W8ZKoLuNwvOt3z5vSKcQmF2574j41A0lC+u39uI=";
 
+  doCheck = true;
+
   meta = {
     changelog = "https://github.com/navidrome/apple-music-plugin/releases/tag/v${finalAttrs.version}";
     description = "Fetches artist metadata from Apple Music using free iTunes/Apple Music endpoints";
diff --git a/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
index 6f99fff58fcc..9f9e104bd2f8 100644
--- a/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
+++ b/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
@@ -1,4 +1,5 @@
 {
+  buildPackages,
   buildGoModule,
   lib,
   navidrome,
@@ -22,16 +23,33 @@ lib.extendMkDerivation {
       src,
       vendorHash,
       bundleName ? finalAttrs.pname,
+      doCheck ? false,
       meta,
       passthru ? { },
       ...
     }@args:
+    let
+      nativeTests = buildPackages.buildGoModule {
+        inherit
+          pname
+          version
+          src
+          vendorHash
+          ;
+        doCheck = true;
+        # We don't really care about the output of this build, but if dontBuild
+        # is true tests are skipped as buildPhase contains getGoDirs()
+        dontBuild = false;
+        installPhase = "mkdir -p $out";
+      };
+    in
     {
       __structuredAttrs = true;
 
       nativeBuildInputs = [
         navidromePluginInstallHook
-      ];
+      ]
+      ++ lib.optional doCheck nativeTests;
 
       ldflags = [ "-buildmode=c-shared" ];
 
diff --git a/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix b/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix
index 1b0ccf9b7547..2a210b348355 100644
--- a/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix
+++ b/pkgs/by-name/na/navidrome/plugins/discord-rich-presence/package.nix
@@ -16,6 +16,8 @@ buildNavidromeGoPlugin (finalAttrs: {
 
   vendorHash = "sha256-5ZlqyUa+UcLCBdLQaYAlb818Y8sOENjIFfb2hpRsbpQ=";
 
+  doCheck = true;
+
   meta = {
     changelog = "https://github.com/navidrome/discord-rich-presence-plugin/releases/tag/v${finalAttrs.version}";
     description = "Displays your currently playing track in your Discord status";
diff --git a/pkgs/by-name/na/navidrome/plugins/listenbrainz-daily-playlist/package.nix b/pkgs/by-name/na/navidrome/plugins/listenbrainz-daily-playlist/package.nix
index 4ccb07d0f8c9..bfb13f94cca4 100644
--- a/pkgs/by-name/na/navidrome/plugins/listenbrainz-daily-playlist/package.nix
+++ b/pkgs/by-name/na/navidrome/plugins/listenbrainz-daily-playlist/package.nix
@@ -16,6 +16,8 @@ buildNavidromeGoPlugin (finalAttrs: {
 
   vendorHash = "sha256-wvRQjLom1ZmDabsPwin5uiR8ggSDWBrEvaFljuUd/bo=";
 
+  doCheck = true;
+
   meta = {
     changelog = "https://github.com/kgarner7/navidrome-listenbrainz-daily-playlist/releases/tag/v${finalAttrs.version}";
     description = "fetch daily/weekly playlists from ListenBrainz";
