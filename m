From: "Lukas Wurzinger" <lukas@wrz.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beansprout: init at 1.1.1
Date: Thu, 15 Oct 2026 17:34:47 +0000
Message-ID: <574533.patch.f833c593fbfd@nixpkgs.nixlore.dev>
In-Reply-To: <574533@nixpkgs.nixlore.dev>
References: <574533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574533/commits/f833c593fbfd4ccb8bd14858843a2ace186a4810
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beansprout/package.nix | 93 ++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/be/beansprout/package.nix

diff --git a/pkgs/by-name/be/beansprout/package.nix b/pkgs/by-name/be/beansprout/package.nix
new file mode 100644
index 000000000000..4b2b34613d9e
--- /dev/null
+++ b/pkgs/by-name/be/beansprout/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+
+  fcft,
+  fetchFromCodeberg,
+  libxkbcommon,
+  nix-update-script,
+  pixman,
+  pkg-config,
+  scdoc,
+  stdenv,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  zig_0_16,
+
+  withManpages ? true,
+}:
+let
+  zig = zig_0_16;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "beansprout";
+  version = "1.1.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  outputs = [ "out" ] ++ lib.optional withManpages "man";
+
+  src = fetchFromCodeberg {
+    owner = "beansprout";
+    repo = "beansprout";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-J8lv/dq85ILOxkWMqrDGDgm8wV3Meqqxk2VlX+T17xQ=";
+  };
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    wayland-scanner
+    pixman
+    libxkbcommon
+    fcft
+  ];
+
+  nativeBuildInputs = [
+    zig
+    pkg-config
+  ]
+  ++ lib.optional withManpages scdoc;
+
+  zigDeps = zig.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    fetchAll = true;
+    hash = "sha256-dFDGjDcbcQ4Adi4ufmLWbv5ciHEUmKU4+FSV6z7AVlQ=";
+  };
+
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "beansprout";
+    inherit (zig.meta) platforms;
+
+    description = "Dynamic tiling window manager for the River Wayland compositor";
+    longDescription = ''
+      Beansprout is a DWM-style tiling window manager for the River
+      Wayland compositor with a built-in wallpaper and a clock/bar,
+      written in Zig with configuration in KDL.
+    '';
+    homepage = "https://codeberg.org/beansprout/beansprout";
+    license =
+      with lib.licenses;
+      AND (
+        [
+          gpl3Only
+          # stb_image.h
+          (OR [
+            mit
+            unlicense
+          ])
+          # flags.zig
+          bsd0
+        ]
+        ++ lib.optional withManpages cc-by-40
+      );
+
+    maintainers = [ lib.maintainers.lukaswrz ];
+  };
+})
