From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpdcron: enable strictDeps, structuredAttrs
Date: Mon, 30 Nov 2026 14:53:06 +0000
Message-ID: <595601.patch.75525968dc6b@nixpkgs.nixlore.dev>
In-Reply-To: <595601@nixpkgs.nixlore.dev>
References: <595601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595601/commits/75525968dc6bd0d4b6aa6f251cac1d869e7b148b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpdcron/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpdcron/package.nix b/pkgs/by-name/mp/mpdcron/package.nix
index d158d4a91f75..9e7819832222 100644
--- a/pkgs/by-name/mp/mpdcron/package.nix
+++ b/pkgs/by-name/mp/mpdcron/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    libnotify # notify-send
   ];
   buildInputs = [
     libtool
@@ -48,9 +49,10 @@ stdenv.mkDerivation {
     curl
     sqlite
     gemEnv.wrappedRuby
-    libnotify
   ];
 
+  strictDeps = true;
+
   configureFlags = [
     "--enable-gmodule"
     "--with-standard-modules=all"
@@ -58,6 +60,8 @@ stdenv.mkDerivation {
 
   passthru.updateScript = bundlerUpdateScript "mpdcron";
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Cron like daemon for mpd";
     homepage = "http://alip.github.io/mpdcron/";
