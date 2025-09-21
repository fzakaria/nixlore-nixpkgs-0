From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] stuntrally: install desktop files
Date: Sun, 21 Sep 2025 20:38:57 +0000
Message-ID: <445054.patch.d0ca39ce8b91@nixpkgs.nixlore.dev>
In-Reply-To: <445054@nixpkgs.nixlore.dev>
References: <445054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445054/commits/d0ca39ce8b913e14cfbf93d8ba7bc55c17ceb383
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/st/stuntrally/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/stuntrally/package.nix b/pkgs/by-name/st/stuntrally/package.nix
index fe08e88d83e1..5bbe921d5529 100644
--- a/pkgs/by-name/st/stuntrally/package.nix
+++ b/pkgs/by-name/st/stuntrally/package.nix
@@ -87,6 +87,9 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r data $share_dir/data
     cp -r ${finalAttrs.tracks} $share_dir/data/tracks
 
+    install -Dm644 -t $out/share/icons/hicolor/512x512/apps data/gui/{stuntrally,sr-editor}.png
+    install -Dm644 -t $out/share/applications dist/{stuntrally3,sr-editor3}.desktop
+
     for binary in sr-editor3 sr-translator stuntrally3
     do
       install -Dm755 -t $out/bin bin/Release/$binary
