From: "Duncan Steele" <steeleduncan@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] objfw: Add an option to build with ssl support
Date: Wed, 10 Sep 2025 20:52:51 +0000
Message-ID: <441887.patch.a91ae976a18e@nixpkgs.nixlore.dev>
In-Reply-To: <441887@nixpkgs.nixlore.dev>
References: <441887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441887/commits/a91ae976a18ede89081936b89c8d051d1f1b403c
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objfw/package.nix             | 12 +++--
 .../ob/objfw/test-build-and-run-ssl.nix       | 53 +++++++++++++++++++
 2 files changed, 61 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ob/objfw/test-build-and-run-ssl.nix

diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
index 9936714b0a75..abfce1f79626 100644
--- a/pkgs/by-name/ob/objfw/package.nix
+++ b/pkgs/by-name/ob/objfw/package.nix
@@ -6,7 +6,9 @@
   fetchgit,
   lib,
   objfw,
+  openssl,
   writeTextDir,
+  openSslSupport ? false,
 }:
 
 clangStdenv.mkDerivation (finalAttrs: {
@@ -23,17 +25,19 @@ clangStdenv.mkDerivation (finalAttrs: {
     automake
     autogen
     autoconf
-  ];
+  ]
+  ++ lib.optional openSslSupport openssl;
 
   preConfigure = "./autogen.sh";
-  configureFlags = [
-    "--without-tls"
-  ];
+  configureFlags = lib.optional (!openSslSupport) "--without-tls";
 
   doCheck = true;
 
   passthru.tests = {
     build-hello-world = (import ./test-build-and-run.nix) { inherit clangStdenv objfw writeTextDir; };
+    build-hello-world-ssl = (import ./test-build-and-run-ssl.nix) {
+      inherit clangStdenv objfw writeTextDir;
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/ob/objfw/test-build-and-run-ssl.nix b/pkgs/by-name/ob/objfw/test-build-and-run-ssl.nix
new file mode 100644
index 000000000000..40275897f66b
--- /dev/null
+++ b/pkgs/by-name/ob/objfw/test-build-and-run-ssl.nix
@@ -0,0 +1,53 @@
+{
+  clangStdenv,
+  objfw,
+  writeTextDir,
+}:
+
+clangStdenv.mkDerivation {
+  name = "ObjFW test";
+  buildInputs = [
+    objfw.override
+    { openSslSupport = true; }
+  ];
+
+  src = writeTextDir "helloworld.m" ''
+    #import <ObjFW/ObjFW.h>
+    int main() {
+        OFLog(@"Hello world from objc");
+
+        if (objc_getClass("OFTLSStream") == nil) {
+           OFLog(@"TLS not found");
+           return 1;
+        }
+
+        return 0;
+    }
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    clang -o testbinary \
+            -x objective-c -Xclang \
+            -fobjc-runtime=objfw \
+            -funwind-tables \
+            -fconstant-string-class=OFConstantString \
+            -Xclang -fno-constant-cfstrings \
+            helloworld.m \
+            -lobjfw -lobjfwrt
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    ./testbinary
+    runHook postCheck
+  '';
+  doCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+    touch $out
+    runHook postInstall
+  '';
+}
