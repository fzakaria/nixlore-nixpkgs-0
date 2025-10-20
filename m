From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.lux-lua: use toLuaModule
Date: Mon, 20 Oct 2025 17:19:14 +0000
Message-ID: <453914.patch.3de7f10e7868@nixpkgs.nixlore.dev>
In-Reply-To: <453914@nixpkgs.nixlore.dev>
References: <453914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453914/commits/3de7f10e7868b95785dc2186b4f8f1962b020893
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/lux-lua.nix | 121 ++++++++++++-----------
 1 file changed, 62 insertions(+), 59 deletions(-)

diff --git a/pkgs/development/lua-modules/lux-lua.nix b/pkgs/development/lua-modules/lux-lua.nix
index b6ca061fce94..e85eb41f0966 100644
--- a/pkgs/development/lua-modules/lux-lua.nix
+++ b/pkgs/development/lua-modules/lux-lua.nix
@@ -12,81 +12,84 @@
   perl,
   pkg-config,
   rustPlatform,
+  toLuaModule,
 }:
 let
   luaMajorMinor = lib.take 2 (lib.splitVersion lua.version);
   luaVersionDir = if isLuaJIT then "jit" else lib.concatStringsSep "." luaMajorMinor;
   luaFeature = if isLuaJIT then "luajit" else "lua${lib.concatStringsSep "" luaMajorMinor}";
 in
-rustPlatform.buildRustPackage rec {
-  pname = "lux-lua";
+toLuaModule (
+  rustPlatform.buildRustPackage rec {
+    pname = "lux-lua";
 
-  version = lux-cli.version;
+    version = lux-cli.version;
 
-  src = lux-cli.src;
+    src = lux-cli.src;
 
-  buildAndTestSubdir = "lux-lua";
-  buildNoDefaultFeatures = true;
-  buildFeatures = [ luaFeature ];
+    buildAndTestSubdir = "lux-lua";
+    buildNoDefaultFeatures = true;
+    buildFeatures = [ luaFeature ];
 
-  cargoHash = lux-cli.cargoHash;
+    cargoHash = lux-cli.cargoHash;
 
-  nativeBuildInputs = [
-    perl
-    pkg-config
-  ];
+    nativeBuildInputs = [
+      perl
+      pkg-config
+    ];
 
-  buildInputs = [
-    gnupg
-    gpgme
-    libgit2
-    libgpg-error
-    openssl
-  ];
+    buildInputs = [
+      gnupg
+      gpgme
+      libgit2
+      libgpg-error
+      openssl
+    ];
 
-  propagatedBuildInputs = [
-    lua
-  ];
+    propagatedBuildInputs = [
+      lua
+    ];
 
-  doCheck = false; # lux-lua tests are broken in nixpkgs
-  useNextest = true;
-  nativeCheckInputs = [
-    lua
-    nix
-  ];
+    doCheck = false; # lux-lua tests are broken in nixpkgs
+    useNextest = true;
+    nativeCheckInputs = [
+      lua
+      nix
+    ];
 
-  env = {
-    LIBGIT2_NO_VENDOR = 1;
-    LIBSSH2_SYS_USE_PKG_CONFIG = 1;
-    LUX_SKIP_IMPURE_TESTS = 1; # Disable impure unit tests
-  };
+    env = {
+      LIBGIT2_NO_VENDOR = 1;
+      LIBSSH2_SYS_USE_PKG_CONFIG = 1;
+      LUX_SKIP_IMPURE_TESTS = 1; # Disable impure unit tests
+    };
 
-  buildPhase = ''
-    runHook preBuild
-    cargo xtask-${luaFeature} dist
-    mkdir -p $out
-    runHook postBuild
-  '';
+    buildPhase = ''
+      runHook preBuild
+      cargo xtask-${luaFeature} dist
+      mkdir -p $out
+      runHook postBuild
+    '';
 
-  installPhase = ''
-    runHook preInstall
-    cp -r target/dist/share $out
-    cp -r target/dist/lib $out
-    mkdir -p $out/lib/lua
-    ln -s $out/share/lux-lua/${luaVersionDir} $out/lib/lua/${luaVersionDir}
-    runHook postInstall
-  '';
+    installPhase = ''
+      runHook preInstall
+      cp -r target/dist/share $out
+      cp -r target/dist/lib $out
+      mkdir -p $out/lib/lua
+      ln -s $out/share/lux-lua/${luaVersionDir} $out/lib/lua/${luaVersionDir}
+      runHook postInstall
+    '';
 
-  cargoTestFlags = "--lib"; # Disable impure integration tests
+    cargoTestFlags = "--lib"; # Disable impure integration tests
 
-  meta = {
-    description = "Lua API for the Lux package manager";
-    homepage = "https://lux.lumen-labs.org/";
-    changelog = "https://github.com/lumen-oss/lux/blob/${src.tag}/CHANGELOG.md";
-    license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [
-      mrcjkb
-    ];
-    platforms = lib.platforms.all;
-  };
-}
+    meta = {
+      description = "Lua API for the Lux package manager";
+      homepage = "https://lux.lumen-labs.org/";
+      changelog = "https://github.com/lumen-oss/lux/blob/${src.tag}/CHANGELOG.md";
+      license = lib.licenses.lgpl3Plus;
+      maintainers = with lib.maintainers; [
+        mrcjkb
+      ];
+      platforms = lib.platforms.all;
+    };
+  }
+)
