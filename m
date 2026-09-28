From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fifechan: init at 0.1.5
Date: Mon, 28 Sep 2026 12:54:55 +0000
Message-ID: <567865.patch.7ab4a1b17b7f@nixpkgs.nixlore.dev>
In-Reply-To: <567865@nixpkgs.nixlore.dev>
References: <567865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567865/commits/7ab4a1b17b7f7762d686297f14da58ab7d5da0f6
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/fi/fifechan/package.nix | 61 ++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/fi/fifechan/package.nix

diff --git a/pkgs/by-name/fi/fifechan/package.nix b/pkgs/by-name/fi/fifechan/package.nix
new file mode 100644
index 000000000000..4ac0bbba11bb
--- /dev/null
+++ b/pkgs/by-name/fi/fifechan/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libGL,
+  SDL2,
+  SDL2_image,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fifechan";
+  # Do not bump on its own: 0.2.0+ renamed core widget classes and fifengine
+  # 0.4.3 does not build against it. Both move together at fifengine 0.5.0.
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "fifengine";
+    repo = "fifechan";
+    tag = finalAttrs.version;
+    hash = "sha256-jzmZYfB4B9CFWgZvIXsmWic8TgUW7toz2FDozNIio0E=";
+  };
+
+  postPatch = ''
+    # CMake 4 dropped compatibility with < 3.5.
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    libGL # builds libfifechan_opengl, which fifengine requires
+    SDL2
+    SDL2_image
+  ];
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "0\\.1\\..*"
+    ];
+  };
+
+  meta = {
+    description = "C++ GUI library designed for games, used by the FIFE engine";
+    homepage = "https://fifengine.github.io/fifechan/";
+    license = with lib.licenses; [
+      lgpl21Plus
+      bsd3
+    ];
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
+    # Upstream supports macOS, but only Linux is tested here.
+    platforms = lib.platforms.linux;
+  };
+})
