From: "hayao" <shun819.mail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fflinuxprint: 1.1.3-4 -> 1.1.4-3
Date: Thu, 12 Feb 2026 18:47:43 +0000
Message-ID: <489879.patch.511e01f40561@nixpkgs.nixlore.dev>
In-Reply-To: <489879@nixpkgs.nixlore.dev>
References: <489879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489879/commits/511e01f4056183b7fc2354a7f26ab3da94272c33
X-GitHub-Login: Hayao0819
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/fflinuxprint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ff/fflinuxprint/package.nix b/pkgs/by-name/ff/fflinuxprint/package.nix
index c0781e71a909..ac55c789c44a 100644
--- a/pkgs/by-name/ff/fflinuxprint/package.nix
+++ b/pkgs/by-name/ff/fflinuxprint/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fflinuxprint";
-  version = "1.1.3-4";
+  version = "1.1.4-3";
 
   src = fetchurl {
     url = "https://support-fb.fujifilm.com/driver_downloads/fflinuxprint_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-Q0qB4gvEWa10KGt6SngVqraxFePxIQ62nTrFZ44vyrU=";
+    hash = "sha256-oi6p4e9Uigz0TbEcmloDhv3qU98Ou1qqdorGY3942uM=";
     curlOpts = "--user-agent Mozilla/5.0"; # HTTP 410 otherwise
   };
 
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/share/cups/model
-    mv {etc,usr/lib} $out
+    mv usr/lib $out
     mv usr/share/ppd/fujifilm/* $out/share/cups/model
 
     runHook postInstall
