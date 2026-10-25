From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] losslesscut: remove no-op wrapper env ELECTRON_IS_DEV
Date: Sun, 25 Oct 2026 13:36:34 +0000
Message-ID: <578801.patch.21831f15bb5c@nixpkgs.nixlore.dev>
In-Reply-To: <578801@nixpkgs.nixlore.dev>
References: <578801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578801/commits/21831f15bb5cdf8ede4e2f8c8f0a240260ebad71
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
index c443af753580..f8470d4d10b6 100644
--- a/pkgs/by-name/lo/losslesscut/package.nix
+++ b/pkgs/by-name/lo/losslesscut/package.nix
@@ -219,7 +219,6 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s -t $out/share/losslesscut/ ${lib.getExe' ffmpeg-headless "ffmpeg"} ${lib.getExe' ffmpeg-headless "ffprobe"}
 
     makeWrapper ${lib.getExe electron} $out/bin/losslesscut \
-      --set-default ELECTRON_IS_DEV 0 \
       --add-flags $out/share/losslesscut/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
 
