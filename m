From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] switchfin: init at 0.7.5
Date: Sat, 11 Oct 2025 12:09:39 +0000
Message-ID: <450977.patch.bebccfbaa568@nixpkgs.nixlore.dev>
In-Reply-To: <450977@nixpkgs.nixlore.dev>
References: <450977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450977/commits/bebccfbaa568c8ad526d8de733ff247f7aab8489
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switchfin/package.nix | 70 +++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/sw/switchfin/package.nix

diff --git a/pkgs/by-name/sw/switchfin/package.nix b/pkgs/by-name/sw/switchfin/package.nix
new file mode 100644
index 000000000000..5331a060a489
--- /dev/null
+++ b/pkgs/by-name/sw/switchfin/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  curl,
+  dbus,
+  ffmpeg,
+  fmt,
+  libwebp,
+  mpv,
+  SDL2,
+  tinyxml-2,
+  tweeny,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "switchfin";
+  version = "0.7.5";
+
+  src = fetchFromGitHub {
+    owner = "dragonflylee";
+    repo = "switchfin";
+    rev = version;
+    hash = "sha256-vmf7urq3lnfvmdZUJ+G5zn4ZpNA2N4jlLo8D5ZG3tUQ=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    curl
+    dbus
+    ffmpeg
+    fmt
+    libwebp
+    mpv
+    SDL2
+    tinyxml-2
+    tweeny
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL=ON"
+
+    "-DPLATFORM_DESKTOP=ON"
+    "-DUSE_EGL=ON"
+    "-DUSE_SDL2=ON"
+
+    "-DUSE_SYSTEM_CURL=ON"
+    "-DUSE_SYSTEM_FMT=ON"
+    "-DUSE_SYSTEM_SDL2=ON"
+    "-DUSE_SYSTEM_TINYXML2=ON"
+    "-DUSE_SYSTEM_TWEENY=ON"
+  ];
+
+  meta = {
+    description = "Third-party native Jellyfin client for PC/PS4/PSVita/Nintendo Switch";
+    homepage = "https://github.com/dragonflylee/switchfin";
+    changelog = "https://github.com/dragonflylee/switchfin/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.k900 ];
+    mainProgram = "switchfin";
+    platforms = lib.platforms.all;
+  };
+}
