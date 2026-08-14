From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgcrypt: fix build with `pkgsLLVM`
Date: Fri, 14 Aug 2026 10:16:38 +0000
Message-ID: <552609.patch.99b94a495e81@nixpkgs.nixlore.dev>
In-Reply-To: <552609@nixpkgs.nixlore.dev>
References: <552609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552609/commits/99b94a495e81a74d47531b4e9961f87d746c5734
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgcrypt/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libgcrypt/package.nix b/pkgs/by-name/li/libgcrypt/package.nix
index 20f8cad0a141..bfa7ff5c49c7 100644
--- a/pkgs/by-name/li/libgcrypt/package.nix
+++ b/pkgs/by-name/li/libgcrypt/package.nix
@@ -104,12 +104,17 @@ stdenv.mkDerivation rec {
     sed -i 's,\(-lcap\),-L${libcap.lib}/lib \1,' $lib/lib/libgcrypt.la
   '';
 
-  # TODO: figure out why this is even necessary and why the missing dylib only crashes
-  # random instead of every test
-  preCheck = lib.optionalString (stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isStatic) ''
-    mkdir -p $lib/lib
-    cp src/.libs/libgcrypt.20.dylib $lib/lib
-  '';
+  preCheck =
+    # glibc loads libgcc_s dynamically when a thread exits
+    lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.cc.isClang) ''
+      export LD_LIBRARY_PATH="${buildPackages.stdenv.cc.cc.libgcc}/lib''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
+    ''
+    # TODO: figure out why this is even necessary and why the missing dylib only crashes
+    # random instead of every test
+    + lib.optionalString (stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isStatic) ''
+      mkdir -p $lib/lib
+      cp src/.libs/libgcrypt.20.dylib $lib/lib
+    '';
 
   doCheck = true;
   enableParallelChecking = true;
