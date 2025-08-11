From: "Straying" <dingdang66686@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bilibili: Improve user experience.
Date: Mon, 11 Aug 2025 14:42:43 +0000
Message-ID: <432832.patch.e8ae7508cae9@nixpkgs.nixlore.dev>
In-Reply-To: <432832@nixpkgs.nixlore.dev>
References: <432832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432832/commits/e8ae7508cae97e01dc22a813c19dc04c891cbf00
X-GitHub-Login: dingdang66686
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Enable hardware video decode.
- Improve wayland experience.
- Set default environment variables for Electron.
---
 pkgs/by-name/bi/bilibili/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
index c9cea1640a1e..47350cbe7fc3 100644
--- a/pkgs/by-name/bi/bilibili/package.nix
+++ b/pkgs/by-name/bi/bilibili/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   electron,
   dpkg,
+  libva,
   makeWrapper,
   commandLineArgs ? "",
 }:
@@ -37,11 +38,16 @@ stdenv.mkDerivation {
 
     mkdir -p $out/bin
     cp -r usr/share $out/share
-    sed -i "s|Exec=.*|Exec=$out/bin/bilibili|" $out/share/applications/*.desktop
+    substituteInPlace $out/share/applications/*.desktop --replace-fail "/opt/apps/io.github.msojocs.bilibili/files/bin//bin/bilibili" "$out/bin/bilibili"
     cp -r opt/apps/io.github.msojocs.bilibili/files/bin/app $out/opt
     makeWrapper ${lib.getExe electron} $out/bin/bilibili \
       --argv0 "bilibili" \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libva ]} \
       --add-flags "$out/opt/app.asar" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --set-default ELECTRON_IS_DEV 0 \
+      --add-flags "--enable-features=AcceleratedVideoDecodeLinuxGL,AcceleratedVideoDecodeLinuxZeroCopyGL" \
       --add-flags ${lib.escapeShellArg commandLineArgs}
 
     runHook postInstall
