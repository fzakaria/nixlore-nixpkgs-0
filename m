From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueman: Fix double wrapping
Date: Sun, 12 Jul 2026 15:05:26 +0000
Message-ID: <541073.patch.1e51f5cb1d5e@nixpkgs.nixlore.dev>
In-Reply-To: <541073@nixpkgs.nixlore.dev>
References: <541073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541073/commits/1e51f5cb1d5efd803d6e10082722593d55e583c8
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blueman/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bl/blueman/package.nix b/pkgs/by-name/bl/blueman/package.nix
index ade77c4c9872..04c99c31bff2 100644
--- a/pkgs/by-name/bl/blueman/package.nix
+++ b/pkgs/by-name/bl/blueman/package.nix
@@ -76,6 +76,8 @@ stdenv.mkDerivation rec {
     (lib.enableFeature withPulseAudio "pulseaudio")
   ];
 
+  dontWrapGApps = true;
+
   makeWrapperArgs = [
     "--prefix PATH ':' ${
       lib.makeBinPath [
@@ -85,6 +87,7 @@ stdenv.mkDerivation rec {
       ]
     }"
     "--suffix PATH ':' ${lib.makeBinPath [ xdg-utils ]}"
+    "\${gappsWrapperArgs[@]}"
   ];
 
   postFixup = ''
