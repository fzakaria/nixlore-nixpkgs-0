From: "Nguyen Hong Hiep" <syaorancode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayshadow: init at 1.0.1
Date: Fri, 25 Sep 2026 06:54:16 +0000
Message-ID: <566733.patch.f5b03af0fb67@nixpkgs.nixlore.dev>
In-Reply-To: <566733@nixpkgs.nixlore.dev>
References: <566733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566733/commits/f5b03af0fb67e07c022351b8ebaebc9199b0d8c6
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayshadow/package.nix | 70 +++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/wa/wayshadow/package.nix

diff --git a/pkgs/by-name/wa/wayshadow/package.nix b/pkgs/by-name/wa/wayshadow/package.nix
new file mode 100644
index 000000000000..1296b4fe4c5e
--- /dev/null
+++ b/pkgs/by-name/wa/wayshadow/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  cairo,
+  fetchFromGitHub,
+  glib,
+  gtk3,
+  libappindicator,
+  libinput,
+  libxkbcommon,
+  nix-update-script,
+  pango,
+  pkg-config,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wayshadow";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "justanoobcoder";
+    repo = "wayshadow";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tJsCyohX74m9uZRkAFoRrCg6UGj9tEOEVbTfJigpHwQ=";
+  };
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    cairo
+    glib
+    gtk3
+    libappindicator
+    libinput
+    libxkbcommon
+    pango
+    wayland
+    wayland-protocols
+  ];
+
+  makeFlags = [
+    "DESTDIR=$(out)"
+    "PREFIX="
+    "WAYLAND_PROTOCOLS_DIR=${wayland-protocols}/share/wayland-protocols"
+    "GIT_COMMIT=nix-build"
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Keystroke visualizer for Wayland compositors";
+    homepage = "https://github.com/justanoobcoder/wayshadow";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ justanoobcoder ];
+    platforms = lib.platforms.linux;
+    mainProgram = "wayshadow";
+  };
+})
