From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hevel: init at 0-unstable-2026-05-07
Date: Fri, 20 Mar 2026 07:00:11 +0000
Message-ID: <501543.patch.85c6d6ef6e79@nixpkgs.nixlore.dev>
In-Reply-To: <501543@nixpkgs.nixlore.dev>
References: <501543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501543/commits/85c6d6ef6e79f724a179ff66449d1ca55c44f81c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hevel/package.nix | 85 +++++++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/he/hevel/package.nix

diff --git a/pkgs/by-name/he/hevel/package.nix b/pkgs/by-name/he/hevel/package.nix
new file mode 100644
index 000000000000..512fef3eccbc
--- /dev/null
+++ b/pkgs/by-name/he/hevel/package.nix
@@ -0,0 +1,85 @@
+{
+  fetchFromSourcehut,
+  lib,
+  libxkbcommon,
+  neuswc,
+  nix-update-script,
+  nixosTests,
+  pkg-config,
+  stdenv,
+  wayland,
+  writeText,
+  conf ? null,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hevel";
+  version = "0-unstable-2026-05-07";
+
+  src = fetchFromSourcehut {
+    owner = "~dlm";
+    repo = "hevel";
+    rev = "7ef61a5c0d4012417443734919ac723635cd5464";
+    hash = "sha256-ad4euUV+jJYG58aO9tfKyCq8sznDf2tHj7RmORqnP1o=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libxkbcommon
+    neuswc
+    wayland
+  ];
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "PKG_CONFIG=${stdenv.cc.targetPrefix}pkg-config"
+    "PREFIX=$(out)"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=branch" ];
+    };
+    tests.nixos = nixosTests.hevel;
+  };
+
+  postPatch =
+    let
+      configFile =
+        if lib.isDerivation conf || builtins.isPath conf then conf else writeText "config.h" conf;
+    in
+    lib.optionalString (conf != null) "cp ${configFile} config.h";
+
+  meta = {
+    description = "Scrollable, floating window manager for Wayland";
+    longDescription = ''
+      "Make the user interface invisible"
+
+      hevel is a scrollable, floating window manager for Wayland that
+      uses mouse chords for all commands.
+
+      Its design is inspired by ideas from Rob Pike's 1988 paper,
+      "Window Systems Should be Transparent", taken to their logical
+      extremes.  In this sense, hevel is a modernization of
+      mouse-driven Unix and Plan 9 window systems such as mux, 8½, and
+      rio.
+
+      Unlike those systems, hevel has no menus and is not limited to a
+      single screen of space.  Instead, the desktop is an infinite
+      plane: windows can be created anywhere, and the view can be
+      freely scrolled thru (vertically, or in all axis).
+    '';
+    homepage = "https://git.sr.ht/~dlm/hevel";
+    license = lib.licenses.isc;
+    mainProgram = "hevel";
+    maintainers = with lib.maintainers; [
+      ricardomaps
+      yiyu
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
