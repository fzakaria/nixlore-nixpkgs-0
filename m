From: "Theo Paris" <theo@theoparis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlibre-xserver: init at unstable-2026-08-01
Date: Thu, 26 Feb 2026 00:29:10 +0000
Message-ID: <494200.patch.237c8200980f@nixpkgs.nixlore.dev>
In-Reply-To: <494200@nixpkgs.nixlore.dev>
References: <494200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494200/commits/237c8200980ff4ff067808287d0163c6c100a144
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Theo Paris <theo@theoparis.com>
Change-Id: Id30826b775fa7f4d89e0bf8a9be6dce36a6a6964
---
 pkgs/by-name/xl/xlibre-xserver/package.nix | 121 +++++++++++++++++++++
 1 file changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/xl/xlibre-xserver/package.nix

diff --git a/pkgs/by-name/xl/xlibre-xserver/package.nix b/pkgs/by-name/xl/xlibre-xserver/package.nix
new file mode 100644
index 000000000000..54bb77d7cd6e
--- /dev/null
+++ b/pkgs/by-name/xl/xlibre-xserver/package.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  nix-update-script,
+  stdenv,
+  meson,
+  ninja,
+  pkg-config,
+  fetchFromGitHub,
+  xorgproto,
+  libx11,
+  libxau,
+  libxext,
+  libxcb,
+  libxcb-util,
+  libxcb-wm,
+  libxcb-image,
+  libxcb-keysyms,
+  libxcb-render-util,
+  libxdmcp,
+  libxfixes,
+  libxkbfile,
+  libxfont_2,
+  libxcvt,
+  xkeyboard_config,
+  xkbcomp,
+  pixman,
+  testers,
+  openssl,
+  libGL,
+  libepoxy,
+  libpciaccess,
+  libapplewm,
+  darwin,
+  enableGlx ? stdenv.hostPlatform.isLinux,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xlibre-xserver";
+  version = "unstable-2026-08-01";
+  src = fetchFromGitHub {
+    owner = "X11Libre";
+    repo = "xserver";
+    hash = "sha256-i+12SGYSehwuf3sZdz2lWkET6lUKRp3mjtUi9UWblQg=";
+    rev = "856d325dea7addc4dd9c2c78a6bfedf37cbeeead";
+  };
+  hardeningDisable = [
+    "bindnow"
+    "relro"
+  ];
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ darwin.bootstrap_cmds ];
+
+  buildInputs = [
+    xorgproto
+    libx11
+    libxau
+    libxext
+    libxcb
+    libxcb-util
+    libxcb-wm
+    libxcb-image
+    libxcb-keysyms
+    libxcb-render-util
+    libxdmcp
+    libxfixes
+    libxkbfile
+    libxfont_2
+    libxcvt
+    pixman
+    openssl
+    libGL
+    libepoxy
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux) [ libpciaccess ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ libapplewm ];
+
+  mesonFlags = [
+    (lib.mesonBool "glx" enableGlx)
+    (lib.mesonOption "xkb_dir" "${xkeyboard_config}/share/X11/xkb")
+    (lib.mesonOption "xkb_bin_dir" "${xkbcomp}/bin")
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+    "-Dapple-applications-dir=${placeholder "out"}/Applications/Utilities"
+  ];
+
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    passthru.updateScript = nix-update-script { };
+  };
+  meta = {
+    description = "X server implementation by X11Libre";
+    homepage = "https://github.com/X11Libre/xserver";
+    license = [
+      lib.licenses.x11
+      lib.licenses.mit
+      lib.licenses.hpndSellVariant
+      lib.licenses.mitOpenGroup
+      lib.licenses.hpnd
+      lib.licenses.dec3Clause
+      lib.licenses.x11NoPermitPersons
+      lib.licenses.sgi-b-20
+      lib.licenses.bsd3
+      lib.licenses.adobeDisplayPostScript
+      lib.licenses.ntp
+      lib.licenses.hpndUc
+      lib.licenses.isc
+      lib.licenses.icu
+      lib.licenses.hpndSellVariantMitDisclaimerXserver
+    ];
+    mainProgram = "X";
+    maintainers = [ lib.maintainers.theoparis ];
+    pkgConfigModules = [ "xorg-server" ];
+    platforms = lib.platforms.unix;
+  };
+})
