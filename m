From: "oidro" <31112680+oidro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: add `StartupNotify=false` to umpv.desktop
Date: Mon, 15 Sep 2025 20:16:37 +0000
Message-ID: <443261.patch.14841895e581@nixpkgs.nixlore.dev>
In-Reply-To: <443261@nixpkgs.nixlore.dev>
References: <443261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443261/commits/14841895e581672be04a0e71f19242464f21f6bc
X-GitHub-Login: oidro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 336d1a1136a9..6eeb4c40a1ad 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -253,6 +253,7 @@ stdenv.mkDerivation (finalAttrs: {
     sed -e '/Icon=/ ! s|mpv|umpv|g; s|^Exec=.*|Exec=umpv %U|' \
       mpv.desktop > umpv.desktop
     printf "NoDisplay=true\n" >> umpv.desktop
+    printf "StartupNotify=false\n" >> umpv.desktop
     popd
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
