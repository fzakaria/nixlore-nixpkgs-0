From: "Pyry Kontio" <pyry.kontio@drasa.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba: fix dylib linking of the Darwin build
Date: Thu, 22 Jan 2026 01:36:30 +0000
Message-ID: <482504.patch.b2d1e5a65498@nixpkgs.nixlore.dev>
In-Reply-To: <482504@nixpkgs.nixlore.dev>
References: <482504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482504/commits/b2d1e5a654982ef1e90a0c6d5d253cf55bd1f5f5
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/4.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 502dff10a6f9..a7be531a9296 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -294,7 +294,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     install_name_tool -id \$BIN \$BIN
-    for old_rpath in \$(otool -L \$BIN | grep /private/tmp/ | awk '{print \$1}'); do
+    for old_rpath in \$(otool -L \$BIN | grep "$NIX_BUILD_TOP" | awk '{print \$1}'); do
       new_rpath=\$(find \$SAMBA_LIBS -name \$(basename \$old_rpath) | head -n 1)
       install_name_tool -change \$old_rpath \$new_rpath \$BIN
     done
