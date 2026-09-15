From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rhine: init at 0.4.1
Date: Tue, 15 Sep 2026 22:24:37 +0000
Message-ID: <563730.patch.feaaaaedcf3f@nixpkgs.nixlore.dev>
In-Reply-To: <563730@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730/commits/feaaaaedcf3f0420a43976ec1b0670f1668213b2
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhine/package.nix | 83 +++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/rh/rhine/package.nix

diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
new file mode 100644
index 000000000000..de9f0cf0631e
--- /dev/null
+++ b/pkgs/by-name/rh/rhine/package.nix
@@ -0,0 +1,83 @@
+{
+  dbus,
+  fetchFromCodeberg,
+  lib,
+  libxkbcommon,
+  nix-update-script,
+  pkg-config,
+  river,
+  river-channel,
+  stdenv,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  zig_0_16,
+  withStripDebug ? true,
+}:
+
+let
+  inherit (lib.trivial)
+    boolToString
+    ;
+  zig = zig_0_16;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rhine";
+  version = "0.4.1";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "Sivecano";
+    repo = "rhine";
+    tag = finalAttrs.version;
+    hash = "sha256-wJPwooj1f1xb+DhnxaF6iDD9NASlgQZ1OPgrtCCXtoQ=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    zig
+  ];
+
+  buildInputs = [
+    libxkbcommon
+    wayland
+    # wayland-scanner must be placed in buildInputs in order for build to succeed
+    wayland-scanner
+    river
+    wayland-protocols
+    river-channel
+    dbus
+  ];
+
+  zigDeps = zig.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    hash = "sha256-nePZDV4TnFdI20cvhmyRoNi4OG33f+bvRPOE1xbrG4E=";
+  };
+
+  zigBuildFlags = [
+    "-Dstrip=${boolToString withStripDebug}"
+  ];
+
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} $ZIG_GLOBAL_CACHE_DIR/p
+  '';
+
+  passthru = {
+    providedSessions = [ "rhine" ];
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://codeberg.org/sivecano/rhine";
+    description = "window manager for river supporting multiple layouts and awesome animations";
+    maintainers = with lib.maintainers; [
+      OulipianSummer
+      atemu
+    ];
+    license = with lib.licenses; [
+      gpl3Only
+    ];
+    mainProgram = "rhine";
+  };
+})
