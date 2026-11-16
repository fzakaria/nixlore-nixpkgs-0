From: "Matthias Ahouansou" <matthias@ahouansou.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.cut: make ffmpeg binary available
Date: Mon, 16 Nov 2026 16:25:39 +0000
Message-ID: <589084.patch.06edf36947f3@nixpkgs.nixlore.dev>
In-Reply-To: <589084@nixpkgs.nixlore.dev>
References: <589084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589084/commits/06edf36947f3b8801ec226ebc5d3dddd9e0f8f5f
X-GitHub-Login: Kladki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/cut.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mp/mpv/scripts/cut.nix b/pkgs/by-name/mp/mpv/scripts/cut.nix
index d5d59b14bea6..960cb29647fc 100644
--- a/pkgs/by-name/mp/mpv/scripts/cut.nix
+++ b/pkgs/by-name/mp/mpv/scripts/cut.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  ffmpeg,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -21,6 +22,9 @@ stdenvNoCC.mkDerivation {
   installPhase = ''
     runHook preInstall
 
+    # Make ffmpeg binary available to script
+    substituteInPlace main.lua --replace-fail "\"ffmpeg\"" "\"${lib.getExe ffmpeg}\""
+
     install -Dm644 main.lua $out/share/mpv/scripts/cut.lua
     install -Dm644 utils $out/share/mpv/scripts/cut/utils
 
