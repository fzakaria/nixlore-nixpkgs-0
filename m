From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bilibili: remove the libva library path workaround
Date: Sat, 03 Oct 2026 10:11:51 +0000
Message-ID: <569737.patch.a8edbd6c924b@nixpkgs.nixlore.dev>
In-Reply-To: <569737@nixpkgs.nixlore.dev>
References: <569737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569737/commits/a8edbd6c924bdeed602aac5f3b3f72822f9b80e8
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source-built Electron runtime now provides libva through its own
RUNPATH. Remove the duplicate application wrapper path, retaining the
video-decoding feature flags.
---
 pkgs/by-name/bi/bilibili/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
index 47350cbe7fc3..fead97b911f3 100644
--- a/pkgs/by-name/bi/bilibili/package.nix
+++ b/pkgs/by-name/bi/bilibili/package.nix
@@ -4,7 +4,6 @@
   fetchurl,
   electron,
   dpkg,
-  libva,
   makeWrapper,
   commandLineArgs ? "",
 }:
@@ -42,7 +41,6 @@ stdenv.mkDerivation {
     cp -r opt/apps/io.github.msojocs.bilibili/files/bin/app $out/opt
     makeWrapper ${lib.getExe electron} $out/bin/bilibili \
       --argv0 "bilibili" \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libva ]} \
       --add-flags "$out/opt/app.asar" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
