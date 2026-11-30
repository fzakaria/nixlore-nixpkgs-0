From: "Arnav Gawas" <arnsg730@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gridline: init at 0.7.8
Date: Mon, 30 Nov 2026 20:22:16 +0000
Message-ID: <595777.patch.84b9061b16df@nixpkgs.nixlore.dev>
In-Reply-To: <595777@nixpkgs.nixlore.dev>
References: <595777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595777/commits/84b9061b16dfcab41a00623c8838871023b13aa5
X-GitHub-Login: aln730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridline/package.nix | 65 ++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/gr/gridline/package.nix

diff --git a/pkgs/by-name/gr/gridline/package.nix b/pkgs/by-name/gr/gridline/package.nix
new file mode 100644
index 000000000000..e67c82fa50ea
--- /dev/null
+++ b/pkgs/by-name/gr/gridline/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  autoPatchelfHook,
+  SDL2,
+  libGL,
+  alsa-lib,
+  libjack2,
+  libx11,
+  dbus,
+  wayland,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gridline";
+  version = "0.7.8";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lolitemaultes";
+    repo = "Gridline";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SrAr6+UzeHiIjTOwwnEZiVc+i0lLxuzJDMl+Eb9jS2o=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    SDL2
+    libGL
+    alsa-lib
+    libjack2
+    libx11
+  ];
+
+  runtimeDependencies = map lib.getLib [
+    libjack2
+    libx11
+    libGL
+    dbus
+    wayland
+  ];
+
+  cmakeFlags = [
+    "-DGRIDLINE_DEV_ASSETS=OFF"
+  ];
+
+  meta = {
+    description = "Free open source music workstation built around the grid";
+    homepage = "https://github.com/lolitemaultes/Gridline";
+    license = lib.licenses.gpl3Only;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "gridline-app";
+    maintainers = with lib.maintainers; [ aln730 ];
+  };
+})
