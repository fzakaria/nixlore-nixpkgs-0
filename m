From: "Hubz" <duhubz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zzt-rust: init at 1.0.1
Date: Wed, 09 Dec 2026 23:37:56 +0000
Message-ID: <600096.patch.2a86ba6258aa@nixpkgs.nixlore.dev>
In-Reply-To: <600096@nixpkgs.nixlore.dev>
References: <600096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600096/commits/2a86ba6258aabcbafdbe9c4f5ec8cc53f3e589ca
X-GitHub-Login: duhubz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zz/zzt-rust/package.nix | 79 ++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100755 pkgs/by-name/zz/zzt-rust/package.nix

diff --git a/pkgs/by-name/zz/zzt-rust/package.nix b/pkgs/by-name/zz/zzt-rust/package.nix
new file mode 100755
index 000000000000..a0bfe0feb832
--- /dev/null
+++ b/pkgs/by-name/zz/zzt-rust/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  alsa-lib,
+  udev,
+  libxkbcommon,
+  wayland,
+  xorg,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "zzt-rust";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "duhubz";
+    repo = "zzt-rust";
+    tag = "v${version}";
+    hash = "sha256-YndXVew9E6trNUnzID09BNAFsYxp3Rx2W4iMH42w0bg=";
+  };
+
+  cargoHash = "sha256-uJCGeOt8lriM2FE2+g3bXZGfJdbaZBUV8qqeosGGig0=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    udev
+    libxkbcommon
+    wayland
+    xorg.libX11
+    xorg.libXcursor
+    xorg.libXi
+    xorg.libXrandr
+  ];
+
+  postInstall = ''
+    install -Dm644 assets/ZZT.DAT "$out/share/zzt-rust/ZZT.DAT"
+    install -Dm644 reference/reconstruction-of-zzt/RES/DEMO.ZZT "$out/share/zzt-rust/DEMO.ZZT"
+    install -Dm644 reference/reconstruction-of-zzt/DOC/*.HLP -t "$out/share/zzt-rust/"
+
+    mkdir -p "$out/share/applications"
+    substitute packaging/linux/io.github.duhubz.zzt-rust.desktop \
+      "$out/share/applications/io.github.duhubz.zzt-rust.desktop" \
+      --replace-fail "/usr/share/zzt-rust" "$out/share/zzt-rust"
+
+    install -Dm644 packaging/linux/io.github.duhubz.zzt-rust.metainfo.xml \
+      "$out/share/metainfo/io.github.duhubz.zzt-rust.metainfo.xml"
+    install -Dm644 packaging/linux/io.github.duhubz.zzt-rust.svg \
+      "$out/share/icons/hicolor/scalable/apps/io.github.duhubz.zzt-rust.svg"
+    install -Dm644 packaging/linux/io.github.duhubz.zzt-rust.png \
+      "$out/share/icons/hicolor/256x256/apps/io.github.duhubz.zzt-rust.png"
+  '';
+
+  postFixup = ''
+    patchelf --add-rpath "${
+      lib.makeLibraryPath [
+        libxkbcommon
+        wayland
+        xorg.libX11
+        xorg.libXcursor
+        xorg.libXi
+        xorg.libXrandr
+      ]
+    }" "$out/bin/zzt-rust"
+  '';
+
+  meta = {
+    description = "Cross-platform Rust port of Tim Sweeney's 1991 DOS game ZZT 3.2";
+    homepage = "https://github.com/duhubz/zzt-rust";
+    license = lib.licenses.mit;
+    mainProgram = "zzt-rust";
+    platforms = lib.platforms.linux;
+  };
+}
