From: "Hubz" <duhubz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zzt-rust: init at 1.0.1
Date: Wed, 09 Dec 2026 23:37:57 +0000
Message-ID: <600096.patch.165ab7958be5@nixpkgs.nixlore.dev>
In-Reply-To: <600096@nixpkgs.nixlore.dev>
References: <600096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600096/commits/165ab7958be5beea0007b8d7704f6cab82536a89
X-GitHub-Login: duhubz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209233757.FbyENPCD1KHdA8vKLGEryeZ2NVa99oslxc_tpIJNS1I@z>

Assisted-by: OpenCode (Google Gemini 4 Neon)
---
 pkgs/by-name/zz/zzt-rust/package.nix | 82 ++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/zz/zzt-rust/package.nix

diff --git a/pkgs/by-name/zz/zzt-rust/package.nix b/pkgs/by-name/zz/zzt-rust/package.nix
new file mode 100644
index 000000000000..b62138d24637
--- /dev/null
+++ b/pkgs/by-name/zz/zzt-rust/package.nix
@@ -0,0 +1,82 @@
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
+  nix-update-script,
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
+  ];
+
+  postInstall = ''
+    install -Dm644 assets/ZZT.DAT "$out/share/zzt-rust/ZZT.DAT"
+    install -Dm644 reference/reconstruction-of-zzt/RES/DEMO.ZZT "$out/share/zzt-rust/DEMO.ZZT"
+    install -Dm644 reference/reconstruction-of-zzt/DOC/*.HLP -t "$out/share/zzt-rust/"
+
+    substituteInPlace packaging/linux/io.github.duhubz.zzt-rust.desktop \
+      --replace-fail "/usr/share/zzt-rust" "$out/share/zzt-rust"
+    install -Dm644 packaging/linux/io.github.duhubz.zzt-rust.desktop \
+      "$out/share/applications/io.github.duhubz.zzt-rust.desktop"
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
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cross-platform Rust port of Tim Sweeney's 1991 DOS game ZZT 3.2";
+    homepage = "https://github.com/duhubz/zzt-rust";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ duhubz ];
+    mainProgram = "zzt-rust";
+    platforms = lib.platforms.linux;
+  };
+})
