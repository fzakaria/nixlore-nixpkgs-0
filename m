From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/43] rclone-browser: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:58 +0000
Message-ID: <579597.patch.a540703dd416@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/a540703dd416be9aa2c8144346d26b45dd964fe1
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/rc/rclone-browser/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/rc/rclone-browser/package.nix b/pkgs/by-name/rc/rclone-browser/package.nix
index 17c8cce1173f..7e3fa035f65a 100644
--- a/pkgs/by-name/rc/rclone-browser/package.nix
+++ b/pkgs/by-name/rc/rclone-browser/package.nix
@@ -35,6 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ qt5.qtbase ];
 
+  postInstall = ''
+    install -Dm644 ../assets/rclone-browser.appdata.xml $out/share/metainfo/org.kapitainsky.rclone_browser.metainfo.xml
+  '';
+
   meta = {
     changelog = "https://github.com/kapitainsky/RcloneBrowser/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     homepage = "https://github.com/kapitainsky/RcloneBrowser";
