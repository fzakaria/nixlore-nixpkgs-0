From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] libwindowswm: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:52 +0000
Message-ID: <498095.patch.775a2ee48484@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/775a2ee484848aa39e9efaaa1515000da89cb58a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwindowswm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libwindowswm/package.nix b/pkgs/by-name/li/libwindowswm/package.nix
index f195e4bbd76b..e35ff1fa83be 100644
--- a/pkgs/by-name/li/libwindowswm/package.nix
+++ b/pkgs/by-name/li/libwindowswm/package.nix
@@ -33,13 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
   ) "--enable-malloc0returnsnull";
 
   passthru = {
-    updateScript = writeScript "update-${finalAttrs.pname}" ''
+    updateScript = writeScript "update-libwindowswm" ''
       #!/usr/bin/env nix-shell
       #!nix-shell -i bash -p common-updater-scripts
       version="$(list-directory-versions --pname libWindowsWM \
         --url https://xorg.freedesktop.org/releases/individual/lib/ \
         | sort -V | tail -n1)"
-      update-source-version ${finalAttrs.pname} "$version"
+      update-source-version libwindowswm "$version"
     '';
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
