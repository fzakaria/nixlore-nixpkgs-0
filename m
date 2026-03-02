From: "nttis" <nttis@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] luau: add options, build libraries
Date: Mon, 02 Mar 2026 09:41:07 +0000
Message-ID: <495765.patch.a01dc5313e34@nixpkgs.nixlore.dev>
In-Reply-To: <495765@nixpkgs.nixlore.dev>
References: <495765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495765/commits/a01dc5313e3440d13779132c47fe3685a7a72e45
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luau/package.nix | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/pkgs/by-name/lu/luau/package.nix b/pkgs/by-name/lu/luau/package.nix
index b163a64f69f6..78332b0ee9a4 100644
--- a/pkgs/by-name/lu/luau/package.nix
+++ b/pkgs/by-name/lu/luau/package.nix
@@ -5,8 +5,14 @@
   cmake,
   llvmPackages,
   nix-update-script,
+  enableVector4 ? false,
+  enableStatic ? stdenv.hostPlatform.isStatic,
+  enableExternC ? !enableStatic,
 }:
 
+# extern C is required when building as shared libraries
+assert (!enableStatic) -> enableExternC;
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "luau";
   version = "0.709";
@@ -28,10 +34,40 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 -t $out/bin luau
     install -Dm755 -t $out/bin luau-analyze
     install -Dm755 -t $out/bin luau-compile
+    install -Dm755 -t $out/bin luau-reduce
+    install -Dm755 -t $out/bin luau-ast
+    install -Dm755 -t $out/bin luau-bytecode
+
+    mkdir -p $out/lib
+    cp *.{so,a} $out/lib
+
+    mkdir -p $dev
+    cp -r ../{Analysis,Ast,Common,Config,CLI,Compiler,Require,VM,CodeGen}/include $dev
 
     runHook postInstall
   '';
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  cmakeFlags = [
+    (lib.optionalString enableVector4 "-DCMAKE_CXX_FLAGS=-DLUA_VECTOR_SIZE=4")
+
+    (lib.cmakeBool "LUAU_BUILD_SHARED" (!enableStatic))
+    (lib.cmakeBool "LUAU_EXTERN_C" enableExternC)
+
+    # To avoid /build/ leaking into RPATH
+    (lib.cmakeBool "CMAKE_SKIP_RPATH" true)
+  ];
+
+  # Without this the linking step fails due to undefined references
+  postPatch = lib.optionalString (!enableStatic) ''
+    substituteInPlace VM/include/luaconf.h \
+      --replace-fail "#define LUAI_FUNC __attribute__((visibility(\"hidden\"))) extern" "#define LUAI_FUNC extern"
+  '';
+
   doCheck = true;
 
   checkPhase = ''
