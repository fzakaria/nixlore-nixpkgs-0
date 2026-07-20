From: "Kiran Rubin" <xor@vavakado.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wawa: init at 0.1.0
Date: Mon, 20 Jul 2026 13:36:53 +0000
Message-ID: <543854.patch.e60713f31642@nixpkgs.nixlore.dev>
In-Reply-To: <543854@nixpkgs.nixlore.dev>
References: <543854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543854/commits/e60713f316427c8b67321588e5e0247294ed3236
X-GitHub-Login: vavakado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wawa/package.nix | 54 ++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/wa/wawa/package.nix

diff --git a/pkgs/by-name/wa/wawa/package.nix b/pkgs/by-name/wa/wawa/package.nix
new file mode 100644
index 000000000000..665a005c75f2
--- /dev/null
+++ b/pkgs/by-name/wa/wawa/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  fetchFromCodeberg,
+  lib,
+  pkg-config,
+  wayland-scanner,
+  wayland,
+  wayland-protocols,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wawa";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromCodeberg {
+    owner = "sewn";
+    repo = "wawa";
+    tag = finalAttrs.version;
+    hash = "sha256-F7nPXi1zBnfNKSeZ2oQnGlfoJmKeSictPylpDBJtSRw=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "WAYLAND_SCANNER=wayland-scanner"
+  ];
+
+  meta = {
+    description = "Distinctive simpler wlroots wallpaper setter";
+    longDescription = ''
+      A simple, hackable, and distinctive Wayland wallpaper setter utilizing stb_image that
+      targets wlr-layer-shell supported compositors, featuring tiling, spreading across monitors,
+      along with fill, fit and stretching the wallpaper, with less SLOC than your average wallpaper setter.
+    '';
+    homepage = "https://codeberg.org/sewn/wawa";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ vavakado ];
+    mainProgram = "wawa";
+  };
+})
