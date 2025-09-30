From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] cacert: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:41 +0000
Message-ID: <447520.patch.6a7f4ffdb823@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/6a7f4ffdb823aae2a87851b9bbb42c71312c6db3
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cacert/package.nix | 40 +++++++++++++++++-------------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ca/cacert/package.nix b/pkgs/by-name/ca/cacert/package.nix
index ccfb2b777d96..3f42bb0e7823 100644
--- a/pkgs/by-name/ca/cacert/package.nix
+++ b/pkgs/by-name/ca/cacert/package.nix
@@ -94,23 +94,29 @@ stdenv.mkDerivation {
       --p11kit_output ca-bundle.trust.p11-kit
   '';
 
-  installPhase = ''
-    install -D -t "$out/etc/ssl/certs" ca-bundle.crt
-
-    # install standard PEM compatible bundle
-    install -D -t "$out/etc/ssl/certs" ca-no-trust-rules-bundle.crt
-
-    # install p11-kit specific output to p11kit output
-    install -D -t "$p11kit/etc/ssl/trust-source" ca-bundle.trust.p11-kit
-
-    # install individual certs in unbundled output
-    install -D -t "$unbundled/etc/ssl/certs" unbundled/*.crt
-
-    # install hashed certs in hashed output
-    # use cp as install doesn't copy symlinks
-    mkdir -p $hashed/etc/ssl/certs/
-    cp -P hashed/* $hashed/etc/ssl/certs/
-  '';
+  installPhase =
+    # on cygwin, globbing returns an invalid path when LANG is unset
+    # > install: cannot stat 'unbundled/NetLock_Arany_=Class_Gold=_F'$'\030''őtan'$'\372''s'$'\355''tv'$'\341''ny:49412ce40010.crt': No such file or directory
+    lib.optionalString stdenv.buildPlatform.isCygwin ''
+      export LANG=C
+    ''
+    + ''
+      install -D -t "$out/etc/ssl/certs" ca-bundle.crt
+
+      # install standard PEM compatible bundle
+      install -D -t "$out/etc/ssl/certs" ca-no-trust-rules-bundle.crt
+
+      # install p11-kit specific output to p11kit output
+      install -D -t "$p11kit/etc/ssl/trust-source" ca-bundle.trust.p11-kit
+
+      # install individual certs in unbundled output
+      install -D -t "$unbundled/etc/ssl/certs" unbundled/*.crt
+
+      # install hashed certs in hashed output
+      # use cp as install doesn't copy symlinks
+      mkdir -p $hashed/etc/ssl/certs/
+      cp -P hashed/* $hashed/etc/ssl/certs/
+    '';
 
   setupHook = ./setup-hook.sh;
 
