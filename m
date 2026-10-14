From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/42] deadlock-mod-manager: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:20 +0000
Message-ID: <574150.patch.5736f2cce262@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/5736f2cce26246965fc1208e9ad50d0cc59e8b96
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/de/deadlock-mod-manager/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/de/deadlock-mod-manager/package.nix b/pkgs/by-name/de/deadlock-mod-manager/package.nix
index eeeb6f28e492..cedd39c6777e 100644
--- a/pkgs/by-name/de/deadlock-mod-manager/package.nix
+++ b/pkgs/by-name/de/deadlock-mod-manager/package.nix
@@ -109,6 +109,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     )
   '';
 
+  postInstall = ''
+    install -Dm644 apps/desktop/src-tauri/dev.stormix.deadlock-mod-manager.metainfo.xml -t $out/share/metainfo
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       desktopName = "deadlock-mod-manager";
