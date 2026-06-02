From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playerctl: unbreak on darwin
Date: Tue, 02 Jun 2026 21:46:06 +0000
Message-ID: <527306.patch.baa15d55fd48@nixpkgs.nixlore.dev>
In-Reply-To: <527306@nixpkgs.nixlore.dev>
References: <527306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527306/commits/baa15d55fd4835f0cfbc3b78e99c53418003c18c
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/playerctl/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/playerctl/package.nix b/pkgs/by-name/pl/playerctl/package.nix
index e5844afbbe90..b51be7163eab 100644
--- a/pkgs/by-name/pl/playerctl/package.nix
+++ b/pkgs/by-name/pl/playerctl/package.nix
@@ -25,6 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-OiGKUnsKX0ihDRceZoNkcZcEAnz17h2j2QUOSVcxQEY=";
   };
 
+  # macOS's ld64 has no --version-script, so translate the data/playerctl.syms
+  # filter to an -exported_symbols_list to keep the same symbols exported on darwin
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    printf '%s\n' '_Playerctl*' '_PLAYERCTL*' '_playerctl_*' '_pctl_*' > data/playerctl.syms
+    substituteInPlace playerctl/meson.build \
+      --replace-fail '--version-script' '-exported_symbols_list'
+  '';
+
   nativeBuildInputs = [
     docbook_xsl
     gobject-introspection
@@ -49,8 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/acrisci/playerctl";
     license = lib.licenses.lgpl3;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ puffnfresh ];
-    broken = stdenv.hostPlatform.isDarwin;
+    maintainers = with lib.maintainers; [
+      puffnfresh
+      anish
+    ];
     mainProgram = "playerctl";
   };
 })
