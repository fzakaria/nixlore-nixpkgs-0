From: "Stormz" <261682970+arcbaseproject@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] twmx: init at 2.1
Date: Mon, 02 Nov 2026 01:52:44 +0000
Message-ID: <582043.patch.eea0f49cfe6c@nixpkgs.nixlore.dev>
In-Reply-To: <582043@nixpkgs.nixlore.dev>
References: <582043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582043/commits/eea0f49cfe6ce013e7387a7fc177bec2f0cd6f7f
X-GitHub-Login: arcbaseproject
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/tw/twmx/package.nix | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/tw/twmx/package.nix

diff --git a/pkgs/by-name/tw/twmx/package.nix b/pkgs/by-name/tw/twmx/package.nix
new file mode 100644
index 000000000000..32d440a2e280
--- /dev/null
+++ b/pkgs/by-name/tw/twmx/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libx11,
+  libxrandr,
+  writeText,
+  # customization
+  config,
+  conf ? config.twmx.conf or null,
+  patches ? config.twmx.patches or [ ],
+  # update script dependencies
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "twmx";
+  version = "2.1";
+
+  src = fetchFromGitHub {
+    owner = "arcbaseproject";
+    repo = "twmx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2KEa0I3PK0ECufMk//zD5r8C7S6rZa9L07dKI+zCKO0=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    libx11
+    libxrandr
+  ];
+
+  # Allow users set their own list of patches
+  inherit patches;
+
+  # Allow users to set the config.def.h file containing the configuration
+  postPatch =
+    let
+      configFile =
+        if lib.isDerivation conf || builtins.isPath conf then conf else writeText "config.def.h" conf;
+    in
+    lib.optionalString (conf != null) "cp ${configFile} config.def.h";
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "PKG_CONFIG=${stdenv.cc.targetPrefix}pkg-config"
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    homepage = "https://github.com/arcbaseproject/twmx";
+    description = "Small, fast tiling window manager for X11, grown out of TinyWM";
+    longDescription = ''
+      twmx is a tiling window manager for X11 in a single C file, configured
+      at compile time through config.h like dwm. It provides master/stack and
+      monocle layouts with gaps, floating and fullscreen windows, nine
+      workspaces with one shown per monitor, XRandR multi-monitor support and
+      the common EWMH/ICCCM hints, including struts for external bars.
+    '';
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.linux;
+    mainProgram = "twmx";
+    maintainers = with lib.maintainers; [ arcbaseproject ];
+  };
+})
