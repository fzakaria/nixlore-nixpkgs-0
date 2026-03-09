From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grayjay: merge with upstream
Date: Mon, 09 Mar 2026 13:06:15 +0000
Message-ID: <498220.patch.7dcbd2e62138@nixpkgs.nixlore.dev>
In-Reply-To: <498220@nixpkgs.nixlore.dev>
References: <498220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498220/commits/7dcbd2e62138399bfcc9707ad8edfed43a681e17
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index c3a24ae3ccd7..a868aee98004 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -58,13 +58,13 @@ let
     fetchSubmodules = true;
     fetchLFS = true;
   };
-  getLibrary =
-    pkg: libnm:
-    "${lib.getLib pkg}/lib/lib${libnm}${pkg.drvAttrs.stdenv.hostPlatform.extensions.sharedLibrary}";
   justcefNative = fetchurl {
     url = "https://static.grayjay.app/justcef/1/JustCefNative-linux-x64.zip";
     hash = "sha256-LXOp+QZZcWBd8eP+BpK++AMBo9303+aIDEEYNVWekhE=";
   };
+  getLibrary =
+    pkg: libnm:
+    "${lib.getLib pkg}/lib/lib${libnm}${pkg.drvAttrs.stdenv.hostPlatform.extensions.sharedLibrary}";
 in
 buildDotnetModule (finalAttrs: {
   pname = "grayjay";
@@ -142,7 +142,6 @@ buildDotnetModule (finalAttrs: {
     rm -r Grayjay.ClientServer/wwwroot/web
     cp -r ${grayjay-frontend} Grayjay.ClientServer/wwwroot/web
 
-
     mkdir -p JustCef/obj/justcef/net8.0/1/linux-x64
     cp ${justcefNative} \
       JustCef/obj/justcef/net8.0/1/linux-x64/JustCefNative-linux-x64.zip
@@ -160,8 +159,8 @@ buildDotnetModule (finalAttrs: {
     ln -s ${getLibrary libsodium "sodium"} $out/lib/grayjay/libsodium.so
     ln -s ${getLibrary sqlite "sqlite3"} $out/lib/grayjay/libe_sqlite3.so
 
-    # CEF is still vendored for now
-    chmod +x $out/lib/grayjay/cef/dotcefnative
+    # Explicitly fetched and copied over in preBuild
+    chmod +x $out/lib/grayjay/cef/justcefnative
 
     mkdir -p $out/share/icons/hicolor/scalable/apps
     ln -s $out/lib/grayjay/grayjay.png $out/share/icons/hicolor/scalable/apps/grayjay.png
