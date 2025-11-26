From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapserver: fix mapscript library reference on Darwin
Date: Wed, 26 Nov 2025 09:55:45 +0000
Message-ID: <465204.patch.a6b73eb41012@nixpkgs.nixlore.dev>
In-Reply-To: <465204@nixpkgs.nixlore.dev>
References: <465204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465204/commits/a6b73eb410123d1e9d2b4cf6d50ab312b4ecdabe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix

```
    from . import _mapscript
ImportError:
dlopen(/nix/store/av8n3hrg1rs2akhi7b3x3rhn2ksap9fd-mapserver-8.4.1/lib/python3.13/site-packages/mapscript/_mapscript.so,
0x0002): Library not loaded: @rpath/libmapserver.2.dylib
  Referenced from: <9D2B480C-B82F-3E1F-93A8-E72C4A175236>
/nix/store/av8n3hrg1rs2akhi7b3x3rhn2ksap9fd-mapserver-8.4.1/lib/python3.13/site-packages/mapscript/_mapscript.so
  Reason: no LC_RPATH's found
```

(cherry picked from commit f1165f8e40fd9e74dac7233140dc9cfb21758084)
---
 pkgs/by-name/ma/mapserver/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ma/mapserver/package.nix b/pkgs/by-name/ma/mapserver/package.nix
index b1aa0a4a7b56..d57a6a1eb2ee 100644
--- a/pkgs/by-name/ma/mapserver/package.nix
+++ b/pkgs/by-name/ma/mapserver/package.nix
@@ -88,6 +88,12 @@ stdenv.mkDerivation rec {
     cp -r src/mapscript/python/mapscript $out/${python3.sitePackages}
   '';
 
+  # Fix mapscript library reference on Darwin
+  postFixup = lib.optionalString (withPython && stdenv.hostPlatform.isDarwin) ''
+    install_name_tool -change "@rpath/libmapserver.2.dylib" "$out/lib/libmapserver.2.dylib" \
+      $out/${python3.sitePackages}/mapscript/_mapscript.so
+  '';
+
   pythonImportsCheck = [ "mapscript" ];
 
   meta = {
