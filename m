From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] libxcb-errors: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:57 +0000
Message-ID: <498095.patch.b6fcb66e6ee2@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/b6fcb66e6ee22e315c26dcef6acd795ec37a94f1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxcb-errors/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxcb-errors/package.nix b/pkgs/by-name/li/libxcb-errors/package.nix
index 3d99837da508..2f4f5b4dfe2c 100644
--- a/pkgs/by-name/li/libxcb-errors/package.nix
+++ b/pkgs/by-name/li/libxcb-errors/package.nix
@@ -40,13 +40,13 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [ libxcb ];
 
   passthru = {
-    updateScript = writeScript "update-${finalAttrs.pname}" ''
+    updateScript = writeScript "update-libxcb-errors" ''
       #!/usr/bin/env nix-shell
       #!nix-shell -i bash -p common-updater-scripts
       version="$(list-directory-versions --pname xcb-util-errors \
         --url https://xorg.freedesktop.org/releases/individual/lib/ \
         | sort -V | tail -n1)"
-      update-source-version ${finalAttrs.pname} "$version"
+      update-source-version libxcb-errors "$version"
     '';
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
