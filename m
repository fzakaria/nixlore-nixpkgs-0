From: "Hubz" <duhubz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zzt-rust: init at 1.0.1
Date: Wed, 09 Dec 2026 23:37:56 +0000
Message-ID: <600096.patch.70703a27cbbe@nixpkgs.nixlore.dev>
In-Reply-To: <600096@nixpkgs.nixlore.dev>
References: <600096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600096/commits/70703a27cbbe89e5b8c1393626b22f90a9a73a85
X-GitHub-Login: duhubz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zz/zzt-rust/package.nix | 84 ++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/zz/zzt-rust/package.nix

diff --git a/pkgs/by-name/zz/zzt-rust/package.nix b/pkgs/by-name/zz/zzt-rust/package.nix
new file mode 100644
index 000000000000..19e948de4dc8
--- /dev/null
+++ b/pkgs/by-name/zz/zzt-rust/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  alsa-lib,
+  udev,
+  libxkbcommon,
+  wayland,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "zzt-rust";
+  version = "1.0.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "duhubz";
+    repo = "zzt-rust";
+    tag = "v${finalAttrs.version}";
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
+    libx11
+    libxcursor
+    libxi
+    libxrandr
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
+        libx11
+        libxcursor
+        libxi
+        libxrandr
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
+})
