From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/42] rclone-ui: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:43 +0000
Message-ID: <574150.patch.5b36d76de035@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/5b36d76de035a9738279a5baa7c2ecf28e274e48
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/rc/rclone-ui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rc/rclone-ui/package.nix b/pkgs/by-name/rc/rclone-ui/package.nix
index e550b6f35a7b..3012b7466cbe 100644
--- a/pkgs/by-name/rc/rclone-ui/package.nix
+++ b/pkgs/by-name/rc/rclone-ui/package.nix
@@ -73,6 +73,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     wrapProgram $out/bin/rclone-ui \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libappindicator ]}
+
+    install -Dm644 src-tauri/flatpak.metainfo.xml $out/share/metainfo/com.rcloneui.RcloneUI.metainfo.xml
   '';
 
   checkFlags = [
