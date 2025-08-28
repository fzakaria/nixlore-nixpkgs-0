From: "vv01f" <vv01f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] raccoin: init at 0.2.0
Date: Thu, 28 Aug 2025 15:29:01 +0000
Message-ID: <437949.patch.aa3f01e9bb47@nixpkgs.nixlore.dev>
In-Reply-To: <437949@nixpkgs.nixlore.dev>
References: <437949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437949/commits/aa3f01e9bb47613f2be2169ad03ac9c5debc7a4d
X-GitHub-Login: vv01f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raccoin/package.nix | 99 +++++++++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/ra/raccoin/package.nix

diff --git a/pkgs/by-name/ra/raccoin/package.nix b/pkgs/by-name/ra/raccoin/package.nix
new file mode 100644
index 000000000000..1ed96a8ca165
--- /dev/null
+++ b/pkgs/by-name/ra/raccoin/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  libxkbcommon,
+  wayland,
+  cairo,
+  pango,
+  harfbuzz,
+  fontconfig,
+  freetype,
+  alsa-lib,
+  libGL,
+  xorg,
+  openssl,
+  nix-update-script,
+  withWayland ? true,
+  withX11 ? true,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "raccoin";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "bjorn";
+    repo = "raccoin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6BwRFU8qU6K0KqKdK+soKcWU2LPxkKKPOcn2gupunGg=";
+  };
+  cargoHash = "sha256-pz3dwIIBQZIwTammiI/UQwM0Iy1ZgC9ntK+qNGv3s24=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+  buildInputs = [
+    cairo
+    pango
+    harfbuzz
+    fontconfig
+    freetype
+    alsa-lib
+    libGL
+    openssl
+    libxkbcommon
+  ]
+  ++ lib.optionals withWayland [
+    wayland
+  ]
+  ++ lib.optionals withX11 [
+    xorg.libX11
+    xorg.libXcursor
+    xorg.libXi
+    xorg.libXrandr
+  ];
+
+  # upstream has no tests
+  doCheck = false;
+  # alternatively when tests are added later
+  #doCheck = true;
+  #checkPhase = ''
+  #  cargo test --lib -- --nocapture
+  #'';
+  #passthru.tests.version = testers.testVersion { package = raccoin; };
+
+  postFixup = ''
+    patchelf --set-rpath "${
+      lib.makeLibraryPath (
+        [
+          fontconfig
+          libxkbcommon
+          openssl
+        ]
+        ++ lib.optional withX11 xorg.libX11
+      )
+    }" \
+      $out/bin/raccoin
+  '';
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Crypto portfolio & capital-gains reporting tool (Rust + Slint)";
+    longDescription = ''
+      This GUI Tool enables accounting with the quite basic principle
+      "first in, first out" (FIFO) in multiple wallets. It is for
+      e.g. bitcoiners that actually use the currency and want
+      reports on their holdings.
+    '';
+    homepage = "https://raccoin.org";
+    changelog = "https://github.com/bjorn/raccoin/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "raccoin";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ vv01f ];
+  };
+})
