From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irrlicht: do not use makeFlagsArray, --replace
Date: Wed, 18 Nov 2026 19:52:58 +0000
Message-ID: <590049.patch.d7628f3dfb50@nixpkgs.nixlore.dev>
In-Reply-To: <590049@nixpkgs.nixlore.dev>
References: <590049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590049/commits/d7628f3dfb50945e1daa76daf7130c2e11f637ff
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With __structuredAttrs we can specify the array directly on the Nix
side. Also, one of them semantically belongs in buildFlags.
---
 pkgs/by-name/ir/irrlicht/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ir/irrlicht/package.nix b/pkgs/by-name/ir/irrlicht/package.nix
index f191ed8e801b..c549ef7be274 100644
--- a/pkgs/by-name/ir/irrlicht/package.nix
+++ b/pkgs/by-name/ir/irrlicht/package.nix
@@ -39,16 +39,19 @@ else
     ''
     + lib.optionalString stdenv.hostPlatform.isAarch64 ''
       substituteInPlace source/Irrlicht/Makefile \
-        --replace "-DIRRLICHT_EXPORTS=1" "-DIRRLICHT_EXPORTS=1 -DPNG_ARM_NEON_OPT=0"
+        --replace-fail "-DIRRLICHT_EXPORTS=1" "-DIRRLICHT_EXPORTS=1 -DPNG_ARM_NEON_OPT=0"
     '';
 
     preConfigure = ''
       cd source/Irrlicht
     '';
 
-    preBuild = ''
-      makeFlagsArray+=(sharedlib NDEBUG=1 LDFLAGS="-lX11 -lGL -lXxf86vm")
-    '';
+    buildFlags = [ "sharedlib" ];
+
+    makeFlags = [
+      "NDEBUG=1"
+      "LDFLAGS=-lX11 -lGL -lXxf86vm"
+    ];
 
     enableParallelBuilding = true;
 
