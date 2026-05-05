From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/93] airwin2rack: remove superflous usage of pname
Date: Tue, 05 May 2026 18:03:49 +0000
Message-ID: <516961.patch.39e81c374dc6@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/39e81c374dc6d13f2df5fe8d4fb393314fd6d5e3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwin2rack/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index 1c330993fd43..177465f733cb 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -47,11 +47,10 @@ let
   };
 
   vcvRackSdk = srcOnly vcv-rack;
-  pname = "airwin2rack";
   version = "2.13.0-unstable-2026-01-19";
 in
 stdenv.mkDerivation {
-  inherit pname;
+  pname = "airwin2rack";
   inherit version;
 
   src = fetchFromGitHub {
@@ -159,17 +158,17 @@ stdenv.mkDerivation {
     install -Dm755 "awcons-products/Airwindows Consolidated" $out/bin/Airwindows\ Consolidated
 
     ${lib.optionalString enableVCVRack ''
-      mkdir ../${pname}
+      mkdir ../airwin2rack
       strip -s plugin.so
-      mv plugin.so ../${pname}
+      mv plugin.so ../airwin2rack
       cd ..
-      mv LICENSE.md ${pname}
-      mv README.md ${pname}
-      mv plugin.json ${pname}
-      mv res ${pname}
-      tar -c ${pname} | zstd -19 -o "${pname}-${version}-lin-x64.vcvplugin"
+      mv LICENSE.md airwin2rack
+      mv README.md airwin2rack
+      mv plugin.json airwin2rack
+      mv res airwin2rack
+      tar -c airwin2rack | zstd -19 -o "airwin2rack-${version}-lin-x64.vcvplugin"
       # got the directory from arch wiki
-      install -Dm755 "${pname}-${version}-lin-x64.vcvplugin" $out/usr/lib/vcvrack/plugins
+      install -Dm755 "airwin2rack-${version}-lin-x64.vcvplugin" $out/usr/lib/vcvrack/plugins
     ''}
 
     runHook postInstall
