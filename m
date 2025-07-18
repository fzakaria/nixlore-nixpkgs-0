From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] slacky: remove electron from nativeBuildInputs
Date: Fri, 18 Jul 2025 16:51:11 +0000
Message-ID: <426438.patch.1bd7d1f8ca5e@nixpkgs.nixlore.dev>
In-Reply-To: <426438@nixpkgs.nixlore.dev>
References: <426438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426438/commits/1bd7d1f8ca5e9e15c99e0f082859e30e3b9eee2e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slacky/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sl/slacky/package.nix b/pkgs/by-name/sl/slacky/package.nix
index 2bda3eea0dc4..eb23ae427313 100644
--- a/pkgs/by-name/sl/slacky/package.nix
+++ b/pkgs/by-name/sl/slacky/package.nix
@@ -24,17 +24,15 @@ buildNpmPackage (finalAttrs: {
   npmFlags = [ "--legacy-peer-deps" ];
   npmPackFlags = [ "--ignore-scripts" ];
 
-  nativeBuildInputs = [
-    electron
-    copyDesktopItems
-  ];
+  strictDeps = true;
+  nativeBuildInputs = [ copyDesktopItems ];
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
   postInstall = ''
     mkdir -p $out/share/icons
     ln -s $out/lib/node_modules/slacky/build/icons/icon.png $out/share/icons/slacky.png
-    makeWrapper ${electron}/bin/electron $out/bin/slacky \
+    makeWrapper ${lib.getExe electron} $out/bin/slacky \
       --add-flags $out/lib/node_modules/slacky/
   '';
 
