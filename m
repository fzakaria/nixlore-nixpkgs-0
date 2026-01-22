From: "Cassandra Comar" <cass@mountclare.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pinnacle: init at v0.2.4
Date: Thu, 22 Jan 2026 14:23:35 +0000
Message-ID: <482695.patch.6dcb33849f8f@nixpkgs.nixlore.dev>
In-Reply-To: <482695@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695/commits/6dcb33849f8fa6f864a3ffaa28d0bc279bb08cdb
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinnacle/package.nix         | 170 +++++++++++++++++++
 pkgs/by-name/pi/pinnacle/pinnacle-config.nix |  36 ++++
 2 files changed, 206 insertions(+)
 create mode 100644 pkgs/by-name/pi/pinnacle/package.nix
 create mode 100644 pkgs/by-name/pi/pinnacle/pinnacle-config.nix

diff --git a/pkgs/by-name/pi/pinnacle/package.nix b/pkgs/by-name/pi/pinnacle/package.nix
new file mode 100644
index 000000000000..7c62582fa34e
--- /dev/null
+++ b/pkgs/by-name/pi/pinnacle/package.nix
@@ -0,0 +1,170 @@
+{
+  rustPlatform,
+  lib,
+  pkg-config,
+  wayland,
+  lua54Packages,
+  lua5_4,
+  extraLuaPackages ? (ps: [ ]),
+  protobuf,
+  seatd,
+  systemdLibs,
+  libxkbcommon,
+  mesa,
+  xwayland,
+  libinput,
+  libdisplay-info,
+  git,
+  libgbm,
+  rustc,
+  cargo,
+  makeWrapper,
+  callPackage,
+  libglvnd,
+  autoPatchelfHook,
+  libxcursor,
+  libxi,
+  libxrandr,
+  libx11,
+  fetchFromGitHub,
+}:
+let
+  version = "0.2.4";
+  pinnacle-src = fetchFromGitHub {
+    owner = "pinnacle-comp";
+    repo = "pinnacle";
+    tag = "v${version}";
+    sha256 = "sha256-T8wZjgOTzYKfYUV1ShLBIi2xoCdVn9I7sux/pDH+8ic=";
+  };
+  buildRustConfig = callPackage ./pinnacle-config.nix { inherit pinnacle-src; };
+
+  meta = {
+    description = "A WIP Smithay-based Wayland compositor, inspired by AwesomeWM and configured in Lua or Rust";
+    homepage = "https://pinnacle-comp.github.io/pinnacle/";
+    license = lib.licenses.gpl3;
+    mainProgram = "pinnacle";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ cassandracomar ];
+  };
+
+  lua-client-api = lua54Packages.buildLuarocksPackage rec {
+    inherit meta version;
+    pname = "pinnacle-client-api";
+    src = pinnacle-src;
+    sourceRoot = "${src.name}/api/lua";
+    knownRockspec = "${pinnacle-src}/api/lua/rockspecs/pinnacle-api-0.2.4-1.rockspec";
+    propagatedBuildInputs = with lua54Packages; [
+      cqueues
+      http
+      lua-protobuf
+      compat53
+      luaposix
+    ];
+
+    postInstall = ''
+      mkdir -p $out/share/pinnacle/protobuf/pinnacle
+      cp -rL --no-preserve ownership,mode ../../api/protobuf/pinnacle $out/share/pinnacle/protobuf
+      mkdir -p $out/share/pinnacle/snowcap/protobuf/snowcap
+      cp -rL --no-preserve ownership,mode ../../snowcap/api/protobuf/snowcap $out/share/pinnacle/snowcap/protobuf
+      mkdir -p $out/share/pinnacle/protobuf/google
+      cp -rL --no-preserve ownership,mode ../../api/protobuf/google $out/share/pinnacle/protobuf
+      mkdir -p $out/share/pinnacle/snowcap/protobuf/google
+      cp -rL --no-preserve ownership,mode ../../snowcap/api/protobuf/google $out/share/pinnacle/snowcap/protobuf
+    '';
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  inherit meta version;
+
+  pname = "pinnacle-server";
+  src = pinnacle-src;
+  cargoHash = "sha256-hM19RB2+ejC+OFU4keH+PKWYf5NRUXJ1W33eSUhKR/g=";
+
+  buildInputs = [
+    wayland
+
+    # libs
+    seatd.dev
+    systemdLibs.dev
+    libxkbcommon
+    libinput
+    mesa
+    xwayland
+    libdisplay-info
+    libgbm
+    lua5_4
+
+    # winit on x11
+    libxcursor
+    libxrandr
+    libxi
+    libx11
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+    lua54Packages.luarocks
+    lua5_4
+    lua-client-api
+    git
+    wayland
+    makeWrapper
+    autoPatchelfHook
+  ];
+
+  checkFeatures = [ "testing" ];
+  checkNoDefaultFeatures = true;
+  cargoTestFlags = [
+    "--exclude"
+    "wlcs_pinnacle"
+    "--all"
+    "--"
+    "--skip"
+    "process_spawn"
+  ];
+
+  preCheck = ''
+    export LD_LIBRARY_PATH="${lib.makeLibraryPath [ wayland ]}";
+    export XDG_RUNTIME_DIR=$(mktemp -d)
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/pinnacle --prefix PATH ":" ${
+      lib.makeBinPath [
+        rustc
+        cargo
+        finalAttrs.passthru.luaEnv
+        xwayland
+      ]
+    }
+    install -m755 ./resources/pinnacle-session $out/bin/pinnacle-session
+    mkdir -p $out/share/wayland-sessions
+    install -m644 ./resources/pinnacle.desktop $out/share/wayland-sessions/pinnacle.desktop
+    patchShebangs $out/bin/pinnacle-session
+    mkdir -p $out/share/xdg-desktop-portal
+    install -m644 ./resources/pinnacle-portals.conf $out/share/xdg-desktop-portal/pinnacle-portals.conf
+    install -m644 ./resources/pinnacle-portals.conf $out/share/xdg-desktop-portal/pinnacle-uwsm-portals.conf
+  '';
+
+  runtimeDependencies = [
+    wayland
+    mesa
+    libglvnd # libEGL
+  ];
+
+  passthru = {
+    luaEnv = lua5_4.withPackages (
+      ps:
+      [
+        finalAttrs.passthru.lua-client-api
+        ps.cjson
+      ]
+      ++ (extraLuaPackages ps)
+    );
+    inherit buildRustConfig;
+    providedSessions = [ "pinnacle" ];
+    lua-client-api = lua-client-api;
+  };
+  __structuredAttrs = true;
+})
diff --git a/pkgs/by-name/pi/pinnacle/pinnacle-config.nix b/pkgs/by-name/pi/pinnacle/pinnacle-config.nix
new file mode 100644
index 000000000000..e79180107fec
--- /dev/null
+++ b/pkgs/by-name/pi/pinnacle/pinnacle-config.nix
@@ -0,0 +1,36 @@
+{
+  rustPlatform,
+  protobuf,
+  pkg-config,
+  seatd,
+  libxkbcommon,
+  libinput,
+  lua5_4,
+  libdisplay-info,
+  libgbm,
+  pinnacle-src,
+}:
+args:
+rustPlatform.buildRustPackage (
+  (removeAttrs args [
+    "nativeBuildInputs"
+    "buildInputs"
+  ])
+  // {
+    PINNACLE_PROTOBUF_API_DEFS = "${pinnacle-src}/api/protobuf";
+    PINNACLE_PROTOBUF_SNOWCAP_API_DEFS = "${pinnacle-src}/snowcap/api/protobuf";
+
+    nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
+      protobuf
+      pkg-config
+    ];
+    buildInputs = (args.buildInputs or [ ]) ++ [
+      seatd.dev
+      libxkbcommon
+      libinput
+      lua5_4
+      libdisplay-info
+      libgbm
+    ];
+  }
+)
