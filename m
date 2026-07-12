From: "Anton Tayanovskyy" <anton.tayanovskyy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Ensure sage can load libecl on darwin+aarch64
Date: Sun, 12 Jul 2026 04:33:59 +0000
Message-ID: <540947.patch.5ba0c36901ee@nixpkgs.nixlore.dev>
In-Reply-To: <540947@nixpkgs.nixlore.dev>
References: <540947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540947/commits/5ba0c36901ee0dddf59c063843c44bad40f3857a
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/sage-env.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sage/sage-env.nix b/pkgs/by-name/sa/sage/sage-env.nix
index bd96c0465077..b6e7de8c3346 100644
--- a/pkgs/by-name/sa/sage/sage-env.nix
+++ b/pkgs/by-name/sa/sage/sage-env.nix
@@ -100,6 +100,8 @@ let
       less # needed to prevent transient test errors until https://github.com/ipython/ipython/pull/11864 is resolved
     ]
   );
+
+  isDarwinAarch64 = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
 in
 writeTextFile rec {
   name = "sage-env";
@@ -179,12 +181,14 @@ writeTextFile rec {
 
     # for find_library
     export DYLD_LIBRARY_PATH="${
-      lib.makeLibraryPath [
+      lib.makeLibraryPath ([
         stdenv.cc.libc
         singular
         giac
         gap
-      ]
+      ] ++ lib.optionals isDarwinAarch64 [
+        maxima.lisp-compiler
+      ])
     }''${DYLD_LIBRARY_PATH:+:}$DYLD_LIBRARY_PATH"
   '';
 }
