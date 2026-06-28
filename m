From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamspeak6-client: fix libstdc++.so.6 not being found
Date: Sun, 28 Jun 2026 10:08:32 +0000
Message-ID: <536248.patch.2be8477ec429@nixpkgs.nixlore.dev>
In-Reply-To: <536248@nixpkgs.nixlore.dev>
References: <536248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536248/commits/2be8477ec429e381582522670593949dc3e8845e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teamspeak6-client/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index 9f8d649b504c..3eaafa1a4201 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -109,6 +109,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     makeWrapper $out/share/teamspeak6-client/TeamSpeak $out/bin/TeamSpeak \
       --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
+          gcc-unwrapped.lib
           udev
           libGL
           libpulseaudio
