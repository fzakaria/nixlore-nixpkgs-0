From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkminer: drop gtk2
Date: Sat, 19 Sep 2026 09:35:50 +0000
Message-ID: <564854.patch.85f0331e5480@nixpkgs.nixlore.dev>
In-Reply-To: <564854@nixpkgs.nixlore.dev>
References: <564854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564854/commits/85f0331e54804a893577b471df798f7e2f407ef3
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkminer/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/ne/networkminer/package.nix b/pkgs/by-name/ne/networkminer/package.nix
index 32f389a1a400..5ac817883283 100644
--- a/pkgs/by-name/ne/networkminer/package.nix
+++ b/pkgs/by-name/ne/networkminer/package.nix
@@ -4,7 +4,6 @@
   fetchzip,
   dos2unix,
   msbuild,
-  gtk2,
   mono,
   dotnetCorePackages,
 }:
@@ -61,12 +60,7 @@ buildDotnetModule rec {
     cp -r NetworkMiner/bin/Release $out/share/NetworkMiner
     makeWrapper ${lib.getExe mono} $out/bin/NetworkMiner \
       --add-flags "$out/share/NetworkMiner/NetworkMiner.exe" \
-      --add-flags "--noupdatecheck" \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          gtk2
-        ]
-      }
+      --add-flags "--noupdatecheck"
 
     install -D NetworkMiner/NetworkMiner.desktop $out/share/applications/NetworkMiner.desktop
     substituteInPlace $out/share/applications/NetworkMiner.desktop \
