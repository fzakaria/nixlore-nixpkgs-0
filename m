From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] graphite: patch cef-rs to stop checking for exact cef version
Date: Sun, 26 Apr 2026 18:04:18 +0000
Message-ID: <513755.patch.ed11b643dfd7@nixpkgs.nixlore.dev>
In-Reply-To: <513755@nixpkgs.nixlore.dev>
References: <513755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513755/commits/ed11b643dfd7e155068e44a69652475e757bf054
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we could never update cef-binary.
---
 pkgs/by-name/gr/graphite/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
index b57a4e36a153..70d24c571f5b 100644
--- a/pkgs/by-name/gr/graphite/package.nix
+++ b/pkgs/by-name/gr/graphite/package.nix
@@ -82,14 +82,6 @@ let
       mv ./include $out/
 
       cat ./CREDITS.html | ${xz}/bin/xz -9 -e -c > $out/CREDITS.html.xz
-
-      echo '${
-        builtins.toJSON {
-          type = "minimal";
-          name = builtins.baseNameOf finalAttrs.src.url;
-          sha1 = "";
-        }
-      }' > $out/archive.json
     '';
   });
 in
@@ -130,6 +122,11 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir branding
     cp -r ${branding}/* branding
     cp $src/.branding branding/.branding
+
+    substituteInPlace $cargoDepsCopy/*/cef-dll-sys-*/build.rs \
+      --replace-fail \
+        'download_cef::check_archive_json(&package_version, &path.to_string_lossy())?;' \
+        ""
   '';
 
   postConfigure = ''
