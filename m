From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwpe: init at 1.6.3
Date: Thu, 11 Jun 2026 09:28:43 +0000
Message-ID: <530667.patch.6b1154e9c1b9@nixpkgs.nixlore.dev>
In-Reply-To: <530667@nixpkgs.nixlore.dev>
References: <530667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530667/commits/6b1154e9c1b9473f5e8d53c44c1f1050df432710
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwpe/package.nix | 68 ++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/xw/xwpe/package.nix

diff --git a/pkgs/by-name/xw/xwpe/package.nix b/pkgs/by-name/xw/xwpe/package.nix
new file mode 100644
index 000000000000..a2f3aee4d1c0
--- /dev/null
+++ b/pkgs/by-name/xw/xwpe/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  autoreconfHook,
+  pkg-config,
+  texinfo,
+  ncurses,
+  json_c,
+  zlib,
+  libx11,
+  libxft,
+  fontconfig,
+  cairo,
+  pango,
+  gpm,
+  libvterm,
+  librsvg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xwpe";
+  version = "1.6.3";
+
+  src = fetchFromCodeberg {
+    owner = "mendezr";
+    repo = "xwpe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VpXQL583bnoJKFBiKSCk09xOx6958RAewZ7S7VS+LXA=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    texinfo
+    librsvg
+  ];
+
+  buildInputs = [
+    ncurses
+    json_c
+    zlib
+    libx11
+    libxft
+    fontconfig
+    cairo
+    pango
+    gpm
+    libvterm
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  meta = {
+    description = "Code editor inspired by Borland C and Pascal family";
+    homepage = "https://codeberg.org/mendezr/xwpe";
+    changelog = "https://codeberg.org/mendezr/xwpe/releases/tag/v${finalAttrs.version}";
+    mainProgram = "xwpe";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
