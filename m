From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mplayer: enable strictDeps and structuredAttrs
Date: Sat, 30 May 2026 17:38:31 +0000
Message-ID: <526049.patch.35685c55e8dd@nixpkgs.nixlore.dev>
In-Reply-To: <526049@nixpkgs.nixlore.dev>
References: <526049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526049/commits/35685c55e8dd0bb8a4c49a9f182c862d25e42b4c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mplayer/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
index e4801c2f8935..b54747b99a42 100644
--- a/pkgs/applications/video/mplayer/default.nix
+++ b/pkgs/applications/video/mplayer/default.nix
@@ -137,6 +137,9 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     pkg-config
     yasm
+  ]
+  ++ lib.optionals cacaSupport [
+    libcaca # caca-config
   ];
   buildInputs = [
     freetype
@@ -176,6 +179,8 @@ stdenv.mkDerivation {
   ++ lib.optional bs2bSupport libbs2b
   ++ lib.optional v4lSupport libv4l;
 
+  strictDeps = true;
+
   configurePlatforms = [ ];
   configureFlags = [
     (lib.enableFeature true "freetype")
@@ -278,6 +283,8 @@ stdenv.mkDerivation {
     fi
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Movie player that supports many video formats";
     homepage = "http://mplayerhq.hu";
