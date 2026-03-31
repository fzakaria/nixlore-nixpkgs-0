From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwmblocks: fix build with gcc15
Date: Tue, 31 Mar 2026 22:18:50 +0000
Message-ID: <505477.patch.00db9c93a1c6@nixpkgs.nixlore.dev>
In-Reply-To: <505477@nixpkgs.nixlore.dev>
References: <505477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505477/commits/00db9c93a1c65a639e2f7306deae422c6e5f35ed
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwmblocks/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dw/dwmblocks/package.nix b/pkgs/by-name/dw/dwmblocks/package.nix
index 409e3692f810..3e9d6c92fd58 100644
--- a/pkgs/by-name/dw/dwmblocks/package.nix
+++ b/pkgs/by-name/dw/dwmblocks/package.nix
@@ -28,7 +28,12 @@ stdenv.mkDerivation {
       configFile =
         if lib.isDerivation conf || builtins.isPath conf then conf else writeText "blocks.def.h" conf;
     in
-    lib.optionalString (conf != null) "cp ${configFile} blocks.def.h";
+    lib.optionalString (conf != null) "cp ${configFile} blocks.def.h"
+    + ''
+      # gcc15
+      substituteInPlace dwmblocks.c \
+        --replace-fail 'void termhandler()' 'void termhandler(int signum)'
+    '';
 
   makeFlags = [ "PREFIX=$(out)" ];
 
