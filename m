From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] libpthread-stubs: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:48 +0000
Message-ID: <498095.patch.aa4fd1ea4c37@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/aa4fd1ea4c3724667fcdd0c067ca2b72068ff605
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpthread-stubs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libpthread-stubs/package.nix b/pkgs/by-name/li/libpthread-stubs/package.nix
index c55a3fb36b3b..723dcf09da48 100644
--- a/pkgs/by-name/li/libpthread-stubs/package.nix
+++ b/pkgs/by-name/li/libpthread-stubs/package.nix
@@ -16,15 +16,15 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   passthru = {
-    updateScript = writeScript "update-${finalAttrs.pname}" ''
+    updateScript = writeScript "update-libpthread-stubs" ''
       #!/usr/bin/env nix-shell
       #!nix-shell -i bash -p common-updater-scripts
 
-      version="$(list-directory-versions --pname ${finalAttrs.pname} \
+      version="$(list-directory-versions --pname libpthread-stubs \
         --url https://xorg.freedesktop.org/releases/individual/lib/ \
         | sort -V | tail -n1)"
 
-      update-source-version ${finalAttrs.pname} "$version"
+      update-source-version libpthread-stubs "$version"
     '';
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
