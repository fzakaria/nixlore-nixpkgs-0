From: "Devan Carpenter" <devan@informatics.coop>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cow: init at 0.3
Date: Tue, 29 Sep 2026 19:11:59 +0000
Message-ID: <568352.patch.d1dcf130e3c6@nixpkgs.nixlore.dev>
In-Reply-To: <568352@nixpkgs.nixlore.dev>
References: <568352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568352/commits/d1dcf130e3c64ebb119f31b99fcbf2356ac9ecb3
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cow/package.nix | 69 +++++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/co/cow/package.nix

diff --git a/pkgs/by-name/co/cow/package.nix b/pkgs/by-name/co/cow/package.nix
new file mode 100644
index 000000000000..582dd5c4072f
--- /dev/null
+++ b/pkgs/by-name/co/cow/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  bison,
+  cairo,
+  flex,
+  libbsd,
+  libevent,
+  libxkbcommon,
+  meson,
+  ncurses,
+  ninja,
+  pango,
+  pixman,
+  pkg-config,
+  lowdown,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  xwayland,
+
+}:
+stdenv.mkDerivation (finalAttrs: {
+  name = "cow";
+  version = "0.3";
+
+  src = fetchFromCodeberg {
+    owner = "cow-wm";
+    repo = "cow";
+    tag = finalAttrs.version;
+    hash = "sha256-TbnsCsBHJDsMkuOLPlesYzrY3pHd9qh/ZXQsszSJgxE=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    cairo
+    libbsd
+    libevent
+    libxkbcommon
+    ncurses
+    pango
+    pixman
+    wayland
+    wayland-protocols
+    wayland-scanner
+    xwayland
+  ];
+
+  nativeBuildInputs = [
+    bison
+    flex
+    lowdown
+    meson
+    ninja
+    pkg-config
+  ];
+
+  meta = {
+    description = "A stacking window manager using river as the compositor";
+    homepage = "https://cow-wm.codeberg.page/cow/";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [
+      dvn0
+    ];
+  };
+})
