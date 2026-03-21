From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attyx: init at 0.2.47
Date: Sat, 21 Mar 2026 22:04:04 +0000
Message-ID: <495068.c4104563206@nixpkgs.nixlore.dev>
In-Reply-To: <495068@nixpkgs.nixlore.dev>
References: <495068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495068#issuecomment-4104563206
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is a version that uses zig.hook and zon2nix

```
diff --git a/pkgs/by-name/at/attyx/package.nix b/pkgs/by-name/at/attyx/package.nix
index c8ba6c88df19..89af383f8027 100644
--- a/pkgs/by-name/at/attyx/package.nix
+++ b/pkgs/by-name/at/attyx/package.nix
@@ -1,10 +1,10 @@
 {
+  callPackage,
   lib,
   stdenv,
   fetchFromGitHub,
   zig,
   pkg-config,
-  writableTmpDirAsHomeHook,
   glfw,
   freetype,
   fontconfig,
@@ -14,15 +14,6 @@
   libxrandr,
   libxi,
 }:
-
-let
-  zig-toml = fetchFromGitHub {
-    owner = "lepton9";
-    repo = "zig-toml";
-    rev = "8a9b79dde56ac1fc38960ed9c482efb9ff88a6a8";
-    hash = "sha256-LAE/l049Bvh3VKT7XrTYEdj+Ekg3JWO2op37ec58sFU=";
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "attyx";
   version = "0.1.18";
@@ -34,10 +25,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-q0q+v1urbu/pa1MlCNa6hSOqKRpgrGk/tiCcagCzR90=";
   };
 
+  deps = callPackage ./build.zig.zon.nix { };
+
   nativeBuildInputs = [
     zig
     pkg-config
-    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
@@ -51,21 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
   ];
 
-  dontConfigure = true;
-  dontInstall = true;
-  dontCheck = true;
-
-  buildPhase = ''
-    runHook preBuild
-    export ZIG_GLOBAL_CACHE_DIR="$TMPDIR/zig-cache"
-
-    # Set up the Zig package cache with pre-fetched dependency
-    mkdir -p "$ZIG_GLOBAL_CACHE_DIR/p"
-    cp -r ${zig-toml} "$ZIG_GLOBAL_CACHE_DIR/p/toml-0.3.2-YDcxkrdYAQB8b9k1q_sp51jt2ymgGLmOX_BD4kQi53Eo"
-
-    zig build -Doptimize=ReleaseSafe --prefix $out --color off
-    runHook postBuild
-  '';
+  zigBuildFlags = [
+    "--system"
+    "${finalAttrs.deps}"
+  ];
 
   meta = {
     description = "Fast GPU-accelerated terminal emulator built with Zig";
```
