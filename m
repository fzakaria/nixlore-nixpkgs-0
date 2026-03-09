From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] gccmakedep: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:15 +0000
Message-ID: <498095.patch.8d22915b3f8b@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/8d22915b3f8ba369e82e247757087b2d9ef01eb5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gccmakedep/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gc/gccmakedep/package.nix b/pkgs/by-name/gc/gccmakedep/package.nix
index daa63e40bfd2..70974e02bb10 100644
--- a/pkgs/by-name/gc/gccmakedep/package.nix
+++ b/pkgs/by-name/gc/gccmakedep/package.nix
@@ -14,15 +14,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-UIj5h2n7Y8Mm6bnSy3yfSmMKKAHdHaBpcdCCkXbPJbY=";
   };
 
-  passthru.updateScript = writeScript "update-${finalAttrs.pname}" ''
+  passthru.updateScript = writeScript "update-gccmakedep" ''
     #!/usr/bin/env nix-shell
     #!nix-shell -i bash -p common-updater-scripts
 
-    version="$(list-directory-versions --pname ${finalAttrs.pname} \
+    version="$(list-directory-versions --pname gccmakedep \
       --url https://xorg.freedesktop.org/releases/individual/util/ \
       | sort -V | tail -n1)"
 
-    update-source-version ${finalAttrs.pname} "$version"
+    update-source-version gccmakedep "$version"
   '';
 
   meta = {
