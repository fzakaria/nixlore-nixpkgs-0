From: "Pedro V. Pinho" <pvpedrinho06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cemu: fix desktop entry installation
Date: Tue, 24 Nov 2026 02:45:23 +0000
Message-ID: <592389.patch.1286c93016cf@nixpkgs.nixlore.dev>
In-Reply-To: <592389@nixpkgs.nixlore.dev>
References: <592389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592389/commits/1286c93016cfb8783b98c2b9287303bf85399142
X-GitHub-Login: pedropinho60
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cemu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
index 945ef6381efc..1b8200bfe85a 100644
--- a/pkgs/by-name/ce/cemu/package.nix
+++ b/pkgs/by-name/ce/cemu/package.nix
@@ -149,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 ../bin/Cemu_release $out/bin/Cemu
     ln -s $out/bin/Cemu $out/bin/cemu
 
-    mkdir -p $out/share/applications
+    install -Dm644 ../dist/linux/info.cemu.Cemu.desktop $out/share/applications/info.cemu.Cemu.desktop
 
     install -Dm644 ../dist/linux/info.cemu.Cemu.metainfo.xml -t $out/share/metainfo
     install -Dm644 ../src/resource/logo_icon.png $out/share/icons/hicolor/128x128/apps/info.cemu.Cemu.png
