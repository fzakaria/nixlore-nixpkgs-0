From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] navidrome.plugins: to extendMkDerivation
Date: Mon, 27 Jul 2026 20:04:02 +0000
Message-ID: <546416.patch.fd980c76a60a@nixpkgs.nixlore.dev>
In-Reply-To: <546416@nixpkgs.nixlore.dev>
References: <546416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546416/commits/fd980c76a60ac5cce320e1efa290dca35246e8e1
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../na/navidrome/plugins/build-plugin.nix     | 107 +++++++++---------
 1 file changed, 52 insertions(+), 55 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
index ae91384401c5..37ca590936e1 100644
--- a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
+++ b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
@@ -4,64 +4,61 @@
   navidrome,
   zip,
 }:
+lib.extendMkDerivation {
+  constructDrv = buildGoModule;
 
-{
-  pname,
-  src,
-  version,
-  vendorHash,
-  meta,
-  ...
-}@args:
-
-buildGoModule (
-  finalAttrs:
-  {
-    inherit
-      pname
-      version
-      src
-      vendorHash
-      ;
+  excludeDrvArgNames = [
+    "meta"
+    "passthru"
+  ];
 
-    env = {
-      CGO_ENABLED = "0";
-    }
-    // (args.env or { });
+  extendDrvArgs =
+    finalAttrs:
+    {
+      pname,
+      version,
+      src,
+      vendorHash,
+      meta,
+      env ? { },
+      passthru ? { },
+      ...
+    }@args:
+    {
+      env = {
+        CGO_ENABLED = "0";
+      }
+      // env;
 
-    postBuild = ''
-      GOOS=wasip1 \
-      GOARCH=wasm \
-      go build \
-        -buildmode=c-shared \
-        -o $GOPATH/bin/plugin.wasm .
-    '';
+      postBuild = ''
+        GOOS=wasip1 \
+        GOARCH=wasm \
+        go build \
+          -buildmode=c-shared \
+          -o $GOPATH/bin/plugin.wasm .
+      '';
 
-    postInstall = ''
-      mkdir $out/share
-      pushd $(mktemp -d)
-      cp $GOPATH/bin/plugin.wasm .
-      cp ${finalAttrs.src}/manifest.json .
-      ${lib.getExe zip} \
-        $out/share/${finalAttrs.pname}.ndp \
-        plugin.wasm \
-        manifest.json
-      popd
-      rm -r $out/bin
-    '';
+      postInstall = ''
+        mkdir $out/share
+        pushd $(mktemp -d)
+        cp $GOPATH/bin/plugin.wasm .
+        cp ${finalAttrs.src}/manifest.json .
+        ${lib.getExe zip} \
+          $out/share/${finalAttrs.pname}.ndp \
+          plugin.wasm \
+          manifest.json
+        popd
+        rm -r $out/bin
+      '';
 
-    passthru = {
-      isNavidromePlugin = true;
-    }
-    // args.passthru or { };
+      passthru = {
+        isNavidromePlugin = true;
+      }
+      // passthru;
 
-    meta = {
-      inherit (navidrome.meta) platforms maintainers;
-    }
-    // args.meta or { };
-  }
-  // removeAttrs args [
-    "meta"
-    "passthru"
-  ]
-)
+      meta = meta // {
+        platforms = navidrome.meta.platforms;
+        maintainers = navidrome.meta.maintainers ++ meta.maintainers or [ ];
+      };
+    };
+}
