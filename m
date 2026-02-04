From: "trivaris" <git@trivaris.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] millennium: init at 2.34.0
Date: Wed, 04 Feb 2026 21:13:25 +0000
Message-ID: <487045.patch.55b18228c479@nixpkgs.nixlore.dev>
In-Reply-To: <487045@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045/commits/55b18228c4790b68a1bab7b27a048ef3cfea0ee3
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/millennium/assets.nix        |  36 +++++
 pkgs/by-name/mi/millennium/frontend.nix      |  65 +++++++++
 pkgs/by-name/mi/millennium/millennium-32.nix | 142 +++++++++++++++++++
 pkgs/by-name/mi/millennium/millennium-64.nix | 132 +++++++++++++++++
 pkgs/by-name/mi/millennium/package.nix       |  78 ++++++++++
 pkgs/by-name/mi/millennium/python.nix        |  32 +++++
 pkgs/by-name/mi/millennium/shims.nix         |  65 +++++++++
 pkgs/by-name/mi/millennium/sources.json      |  98 +++++++++++++
 8 files changed, 648 insertions(+)
 create mode 100644 pkgs/by-name/mi/millennium/assets.nix
 create mode 100644 pkgs/by-name/mi/millennium/frontend.nix
 create mode 100644 pkgs/by-name/mi/millennium/millennium-32.nix
 create mode 100644 pkgs/by-name/mi/millennium/millennium-64.nix
 create mode 100644 pkgs/by-name/mi/millennium/package.nix
 create mode 100644 pkgs/by-name/mi/millennium/python.nix
 create mode 100644 pkgs/by-name/mi/millennium/shims.nix
 create mode 100644 pkgs/by-name/mi/millennium/sources.json

diff --git a/pkgs/by-name/mi/millennium/assets.nix b/pkgs/by-name/mi/millennium/assets.nix
new file mode 100644
index 000000000000..508c665c432b
--- /dev/null
+++ b/pkgs/by-name/mi/millennium/assets.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  millennium-src ? (fetchFromGitHub (lib.importJSON ./sources.json).millennium-src),
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "millennium-assets";
+  version = "2.34.0";
+
+  src = millennium-src;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/millennium/assets/
+    cp -r src/pipx $out/share/millennium/assets/pipx
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://steambrew.app/";
+    license = lib.licenses.mit;
+    description = "Python Assets for Millennium";
+
+    maintainers = with lib.maintainers; [
+      trivaris
+    ];
+
+    platforms = [
+      "x86_64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/mi/millennium/frontend.nix b/pkgs/by-name/mi/millennium/frontend.nix
new file mode 100644
index 000000000000..a2e14b788a4b
--- /dev/null
+++ b/pkgs/by-name/mi/millennium/frontend.nix
@@ -0,0 +1,65 @@
+{
+  nodejs_20,
+  pnpm_9,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  millennium-src ? (fetchFromGitHub (lib.importJSON ./sources.json).millennium-src),
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "millennium-frontend";
+  version = "2.34.0";
+
+  src = millennium-src;
+
+  nativeBuildInputs = [
+    nodejs_20
+    pnpm_9
+    pnpmConfigHook
+  ];
+
+  pnpmRoot = "src/frontend";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) version pname;
+    pnpm = pnpm_9;
+    src = "${finalAttrs.src}/src/frontend";
+    fetcherVersion = 3;
+    hash = "sha256-i53ZZ8ehOi3ybuckUo1Js5tC4LB0QCe4IQCwDwoegXg=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm --dir src/frontend run prod
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/frontend/
+    cp -r build/frontend.bin $out/share/frontend/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://steambrew.app/";
+    license = lib.licenses.mit;
+    description = "Frontend for Millennium";
+
+    maintainers = with lib.maintainers; [
+      trivaris
+    ];
+
+    platforms = [
+      "x86_64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/mi/millennium/millennium-32.nix b/pkgs/by-name/mi/millennium/millennium-32.nix
new file mode 100644
index 000000000000..d8a663e0d82f
--- /dev/null
+++ b/pkgs/by-name/mi/millennium/millennium-32.nix
@@ -0,0 +1,142 @@
+{
+  cmake,
+  ninja,
+  pkg-config,
+  git,
+  cacert,
+  pkgsi686Linux,
+
+  lib,
+  callPackage,
+  fetchFromGitHub,
+
+  sourcesJson ? ./sources.json,
+  inputs ? builtins.mapAttrs (name: info: fetchFromGitHub info) (lib.importJSON sourcesJson),
+
+  millennium-shims ? callPackage ./shims.nix { inherit (inputs) millennium-src; },
+  millennium-frontend ? callPackage ./frontend.nix { inherit (inputs) millennium-src; },
+  millennium-python ? callPackage ./python.nix { },
+}:
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
+  pname = "millennium-32";
+  version = "2.34.0";
+
+  src = inputs.millennium-src;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    git
+  ];
+
+  buildInputs = [
+    pkgsi686Linux.gtk3
+    pkgsi686Linux.libpsl
+    pkgsi686Linux.openssl
+    pkgsi686Linux.libxtst
+    cacert
+    millennium-python
+  ];
+
+  cmakeGenerator = "Ninja";
+  cmakeBuildType = "Release";
+  enableParallelBuilding = true;
+
+  cmakeFlags = [
+    "-DGITHUB_ACTION_BUILD=ON"
+    "-DDISTRO_NIX=ON"
+    "-DNIX_FRONTEND=${millennium-frontend}/share/frontend"
+    "-DNIX_SHIMS=${millennium-shims}/share/millennium/shims"
+    "-DNIX_PYTHON=${millennium-python}"
+    "-DCURL_CA_BUNDLE=${cacert}/etc/ssl/certs/ca-bundle.crt"
+    "-DCURL_CA_PATH=${cacert}/etc/ssl/certs"
+    "--preset=linux-release"
+  ];
+
+  postPatch = ''
+    mkdir -p deps
+
+    prepare_dep() {
+      local name="$1"
+      local src="$2"
+      echo "[Nix Millennium Build Setup] Preparing dependency: $name"
+      cp -r --no-preserve=mode "$src" "deps/$name"
+      chmod -R u+w "deps/$name"
+    }
+
+    echo "[Nix Millennium Build Setup] Copying all inputs..."
+    ${
+      let
+        deps = [
+          "zlib"
+          "luajit"
+          "luajson"
+          "minhook"
+          "mini"
+          "websocketpp"
+          "fmt"
+          "json"
+          "libgit2"
+          "minizip"
+          "curl"
+          "incbin"
+          "asio"
+          "abseil"
+          "re2"
+        ];
+      in
+      lib.concatStrings (map (dep: "prepare_dep ${dep} \"${inputs."${dep}-src"}\"\n") deps)
+    }
+
+    echo "[Nix Millennium Build Setup] Initializing Git..."
+    export HOME=$(pwd)
+    git config --global init.defaultBranch main
+    git config --global user.email "nix-build@localhost"
+    git config --global user.name "Nix Build"
+    git init
+    git add .
+    git commit -m "Dummy commit for build" > /dev/null 2>&1
+
+    git init deps/luajit
+    git -C deps/luajit add .
+    git -C deps/luajit commit -m "Dummy Commit for Nix Build" > /dev/null 2>&1
+    chmod -R u+rwx deps/
+
+    echo "[Nix] Patching root CMakeLists to IGNORE 64-bit source..."
+    sed -i '/add_subdirectory.*src\/hhx64)/s/^/#/' CMakeLists.txt
+
+    echo "[Nix] Patching src/CMakeLists.txt to replace dynamic target reference..."
+    sed -i 's|\$<TARGET_FILE:hhx64>|libmillennium_hhx64.so|g' src/CMakeLists.txt
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    cmake --build .
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/
+    install -Dm755 src/libmillennium_x86.so                      $out/lib/libmillennium_x86.so
+    install -Dm755 src/boot/linux/libmillennium_bootstrap_86x.so $out/lib/libmillennium_bootstrap_86x.so
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://steambrew.app/";
+    license = lib.licenses.mit;
+    description = "32-bit Millennium Library for interfacing with the 32-bit Steam frontend";
+
+    maintainers = with lib.maintainers; [
+      trivaris
+    ];
+
+    platforms = [
+      "i686-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/mi/millennium/millennium-64.nix b/pkgs/by-name/mi/millennium/millennium-64.nix
new file mode 100644
index 000000000000..ab1c92618141
--- /dev/null
+++ b/pkgs/by-name/mi/millennium/millennium-64.nix
@@ -0,0 +1,132 @@
+{
+  cmake,
+  ninja,
+  pkg-config,
+  git,
+  cacert,
+
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+
+  sourcesJson ? ./sources.json,
+  inputs ? builtins.mapAttrs (name: info: fetchFromGitHub info) (lib.importJSON sourcesJson),
+
+  millennium-shims,
+  millennium-frontend,
+  millennium-python,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "millennium-64";
+  version = "2.34.0";
+
+  src = inputs.millennium-src;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    git
+  ];
+
+  buildInputs = [
+    cacert
+  ];
+
+  cmakeGenerator = "Ninja";
+  cmakeBuildType = "Release";
+  enableParallelBuilding = true;
+
+  cmakeFlags = [
+    "-DGITHUB_ACTION_BUILD=ON"
+    "-DDISTRO_NIX=ON"
+    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
+    "-DFETCHCONTENT_SOURCE_DIR_ABSEIL=${placeholder "out"}/../deps/abseil"
+    "-DFETCHCONTENT_SOURCE_DIR_RE2=${placeholder "out"}/../deps/re2"
+  ];
+
+  preConfigure = ''
+    cmakeFlagsArray+=(
+      "-DFETCHCONTENT_SOURCE_DIR_ABSEIL=$(pwd)/deps/abseil"
+      "-DFETCHCONTENT_SOURCE_DIR_RE2=$(pwd)/deps/re2"
+    )
+  '';
+
+  postPatch = ''
+    mkdir -p deps
+
+    prepare_dep() {
+      local name="$1"
+      local src="$2"
+      echo "[Nix Millennium Build Setup] Preparing dependency: $name"
+      cp -r --no-preserve=mode "$src" "deps/$name"
+      chmod -R u+w "deps/$name"
+    }
+
+    echo "[Nix Millennium Build Setup] Copying all inputs..."
+    ${
+      let
+        deps = [
+          "zlib"
+          "luajit"
+          "luajson"
+          "minhook"
+          "mini"
+          "websocketpp"
+          "fmt"
+          "json"
+          "libgit2"
+          "minizip"
+          "curl"
+          "incbin"
+          "asio"
+          "abseil"
+          "re2"
+        ];
+      in
+      lib.concatStrings (map (dep: "prepare_dep ${dep} \"${inputs."${dep}-src"}\"\n") deps)
+    }
+
+    echo "[Nix Millennium Build Setup] Initializing Git..."
+    export HOME=$(pwd)
+    git config --global init.defaultBranch main
+    git config --global user.email "nix-build@localhost"
+    git config --global user.name "Nix Build"
+    git init
+    git add .
+    git commit -m "Dummy commit for build" > /dev/null 2>&1
+
+    echo "[Nix] Patching CMakeLists to IGNORE 32-bit source..."
+    sed -i '/add_subdirectory.*src)/s/^/#/' CMakeLists.txt
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    cmake --build .
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/
+    install -Dm755 src/hhx64/libmillennium_hhx64.so $out/lib/libmillennium_hhx64.so
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://steambrew.app/";
+    license = lib.licenses.mit;
+    description = "Main Millennium Library used to load and apply plugins and themes";
+
+    maintainers = with lib.maintainers; [
+      trivaris
+    ];
+
+    platforms = [
+      "x86_64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
new file mode 100644
index 000000000000..c4e0efd87ff7
--- /dev/null
+++ b/pkgs/by-name/mi/millennium/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+
+  sourcesJson ? ./sources.json,
+  inputs ? builtins.mapAttrs (name: info: fetchFromGitHub info) (lib.importJSON sourcesJson),
+
+  millennium-shims ? callPackage ./shims.nix { inherit (inputs) millennium-src; },
+  millennium-assets ? callPackage ./assets.nix { inherit (inputs) millennium-src; },
+  millennium-frontend ? callPackage ./frontend.nix { inherit (inputs) millennium-src; },
+  millennium-python ? callPackage ./python.nix { },
+
+  millennium32 ? (
+    callPackage ./millennium-32.nix {
+      inherit
+        inputs
+        millennium-shims
+        millennium-frontend
+        millennium-python
+        ;
+    }
+  ),
+
+  millennium64 ? (
+    callPackage ./millennium-64.nix {
+      inherit
+        inputs
+        millennium-shims
+        millennium-frontend
+        millennium-python
+        ;
+    }
+  ),
+}:
+stdenv.mkDerivation {
+  pname = "millennium";
+  version = "2.34.0";
+
+  phases = [
+    "installPhase"
+    "fixupPhase"
+  ];
+
+  installPhase = ''
+    mkdir -p $out/lib
+
+    echo "Merging 32-bit libraries..."
+    cp -v ${millennium32}/lib/*.so $out/lib/
+
+    echo "Merging 64-bit libraries..."
+    cp -v ${millennium64}/lib/*.so $out/lib/
+  '';
+
+  passthru = {
+    assets = millennium-assets;
+    shims = millennium-shims;
+    frontend = millennium-frontend;
+    python = millennium-python;
+  };
+
+  meta = {
+    homepage = "https://steambrew.app/";
+    license = lib.licenses.mit;
+    description = "Modding framework to create, manage and use themes/plugins for Steam";
+
+    longDescription = "An open-source low-code modding framework to create, manage and use themes/plugins for the desktop Steam Client without any low-level internal interaction or overhead";
+
+    maintainers = with lib.maintainers; [
+      trivaris
+    ];
+
+    platforms = [
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/mi/millennium/python.nix b/pkgs/by-name/mi/millennium/python.nix
new file mode 100644
index 000000000000..a8de4e78b6b5
--- /dev/null
+++ b/pkgs/by-name/mi/millennium/python.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  symlinkJoin,
+  pkgsi686Linux,
+}:
+let
+  python = pkgsi686Linux.python311;
+in
+symlinkJoin {
+  pname = "millennium-python";
+  inherit (python) version;
+  paths = [ python ];
+
+  postBuild = ''
+    mkdir -p $out/lib
+    ln -s ${python}/lib/libpython3.11.so.1.0 $out/lib/libpython-3.11.8.so
+  '';
+
+  meta = {
+    homepage = "https://steambrew.app/";
+    license = lib.licenses.mit;
+    description = "Python 3.11 environment for Millennium";
+
+    maintainers = with lib.maintainers; [
+      trivaris
+    ];
+
+    platforms = [
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/mi/millennium/shims.nix b/pkgs/by-name/mi/millennium/shims.nix
new file mode 100644
index 000000000000..cf243841341d
--- /dev/null
+++ b/pkgs/by-name/mi/millennium/shims.nix
@@ -0,0 +1,65 @@
+{
+  nodejs_20,
+  pnpm_9,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  millennium-src ? (fetchFromGitHub (lib.importJSON ./sources.json).millennium-src),
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "millennium-shims";
+  version = "2.34.0";
+
+  src = millennium-src;
+
+  nativeBuildInputs = [
+    nodejs_20
+    pnpm_9
+    pnpmConfigHook
+  ];
+
+  pnpmRoot = "src/sdk";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) version pname;
+    pnpm = pnpm_9;
+    src = "${finalAttrs.src}/src/sdk";
+    fetcherVersion = 3;
+    hash = "sha256-NGq5c1E8yM1hwHvVmjtTnReVrXSxb+AK1Qv4K0FsNDg=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm --dir src/sdk run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/millennium/shims
+    cp -r src/sdk/packages/loader/build/* $out/share/millennium/shims/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://steambrew.app/";
+    license = lib.licenses.mit;
+    description = "Millennium Shims to inject into Steam";
+
+    maintainers = with lib.maintainers; [
+      trivaris
+    ];
+
+    platforms = [
+      "x86_64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/mi/millennium/sources.json b/pkgs/by-name/mi/millennium/sources.json
new file mode 100644
index 000000000000..76dca7e0f00b
--- /dev/null
+++ b/pkgs/by-name/mi/millennium/sources.json
@@ -0,0 +1,98 @@
+{
+    "millennium-src" : {
+        "owner": "SteamClientHomebrew",
+        "repo": "Millennium",
+        "rev": "4722a8ec5824e0425a3d07f2c21935dbf694813f",
+        "hash" : "sha256-vtnqP4WxEr8C0vJ59rvEPSJTAyx0MmxzIEn+HrlCobI="
+    },
+    "zlib-src" : {
+        "owner": "zlib-ng",
+        "repo": "zlib-ng",
+        "rev": "2.2.5",
+        "hash" : "sha256-c2RYqHi3hj/ViBzJcYWoNib27GAbq/B1SJUfvG7CPG4="
+    },
+    "luajit-src" : {
+        "owner": "SteamClientHomebrew",
+        "repo": "LuaJIT",
+        "rev": "v2.1",
+        "hash" : "sha256-oYD86MqmlJpiCuEs4LwVtxvarPtz1RPWm8nJqNE0sBs="
+    },
+    "luajson-src" : {
+        "owner": "SteamClientHomebrew",
+        "repo": "LuaJSON",
+        "rev": "master",
+        "hash" : "sha256-5Mdp4jp+rqz2ufkBa1gMfd8nep+Um+mBdr6+Ut6yz9I="
+    },
+    "minhook-src" : {
+        "owner": "TsudaKageyu",
+        "repo": "minhook",
+        "rev": "v1.3.4",
+        "hash" : "sha256-0eGFfg365bb4zic1WTHMvKHbxuhhGp72/clu8OklHXs="
+    },
+    "mini-src" : {
+        "owner": "metayeti",
+        "repo": "mINI",
+        "rev": "0.9.18",
+        "hash" : "sha256-zBFFOlECbie7+62fTGf+NP4gNmfv2Qddw3ys6xn7o9U="
+    },
+    "websocketpp-src" : {
+        "owner": "zaphoyd",
+        "repo": "websocketpp",
+        "rev": "0.8.2",
+        "hash" : "sha256-9fIwouthv2GcmBe/UPvV7Xn9P2o0Kmn2hCI4jCh0hPM="
+    },
+    "fmt-src" : {
+        "owner": "fmtlib",
+        "repo": "fmt",
+        "rev": "12.0.0",
+        "hash" : "sha256-AZDmIeU1HbadC+K0TIAGogvVnxt0oE9U6ocpawIgl6g="
+    },
+    "json-src" : {
+        "owner": "nlohmann",
+        "repo": "json",
+        "rev": "v3.12.0",
+        "hash" : "sha256-cECvDOLxgX7Q9R3IE86Hj9JJUxraDQvhoyPDF03B2CY="
+    },
+    "libgit2-src" : {
+        "owner": "libgit2",
+        "repo": "libgit2",
+        "rev": "v1.9.1",
+        "hash" : "sha256-/xI3v7LNhpgfjv/m+sZwYDhhYvS6kQYxiiiG3+EF8Mw="
+    },
+    "minizip-src" : {
+        "owner": "zlib-ng",
+        "repo": "minizip-ng",
+        "rev": "4.0.10",
+        "hash" : "sha256-I3CZwtfJMsZYQOMdGhooUN8vssnQj6rCzv8F+rne3vg="
+    },
+    "curl-src" : {
+        "owner": "curl",
+        "repo": "curl",
+        "rev": "curl-8_13_0",
+        "hash" : "sha256-huAGWNm2rYBmgzUuYQ21IYp2skyQECelEkXPMBJY3cE="
+    },
+    "incbin-src" : {
+        "owner": "graphitemaster",
+        "repo": "incbin",
+        "rev": "main",
+        "hash" : "sha256-vgOfViZnWTKpBB6vDNDJSB3YuuGGVhg++zsi9Ubatno="
+    },
+    "asio-src" : {
+        "owner": "chriskohlhoff",
+        "repo": "asio",
+        "rev": "asio-1-30-0",
+        "hash" : "sha256-8Xo6J6+dTvDtsthjbLMMTInHMDnMMM0rQwzbZu70J/s="
+    },
+    "abseil-src" : {
+        "owner": "abseil",
+        "repo": "abseil-cpp",
+        "rev": "20240722.0",
+        "hash" : "sha256-51jpDhdZ0n+KLmxh8KVaTz53pZAB0dHjmILFX+OLud4="
+    },
+    "re2-src" : {
+        "owner": "google",
+        "repo": "re2",
+        "rev": "2025-11-05",
+        "hash" : "sha256-0J1HVk+eR7VN0ymucW9dNlT36j16XIfCzcs1EVyEIEU="
+    }
+}
