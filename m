From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] highscore-mupen64plus-core: init at 0-unstable-2026-12-03
Date: Thu, 03 Dec 2026 17:17:06 +0000
Message-ID: <597118.patch.8d8823f6f02b@nixpkgs.nixlore.dev>
In-Reply-To: <597118@nixpkgs.nixlore.dev>
References: <597118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597118/commits/8d8823f6f02b85f240eafdaf61364689905894a9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../hi/highscore-mupen64plus-core/package.nix | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/hi/highscore-mupen64plus-core/package.nix

diff --git a/pkgs/by-name/hi/highscore-mupen64plus-core/package.nix b/pkgs/by-name/hi/highscore-mupen64plus-core/package.nix
new file mode 100644
index 000000000000..63022feca475
--- /dev/null
+++ b/pkgs/by-name/hi/highscore-mupen64plus-core/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nasm,
+  pkg-config,
+  which,
+  libGL,
+  libhighscore,
+  libpng,
+  minizip,
+  SDL2,
+  vulkan-headers,
+  vulkan-loader,
+  zlib,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "highscore-mupen64plus-core";
+  version = "0-unstable-2026-12-03";
+
+  src = fetchFromGitHub {
+    owner = "mupen64plus";
+    repo = "mupen64plus-core";
+    rev = "f215da56a150683005813e6795ed473a4d45bf2f";
+    hash = "sha256-0uNLQs5/B5tVXMWOImEwAT+BlFfvxkB0b/upRqMJpp8=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    which
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+    nasm
+  ];
+
+  buildInputs = [
+    libGL
+    libpng
+    minizip
+    SDL2
+    vulkan-headers
+    vulkan-loader
+    zlib
+  ];
+
+  # Same options as Highscore's Flatpak
+  makeFlags = [
+    "--directory=projects/unix"
+    "HOST_CPU=${stdenv.hostPlatform.parsed.cpu.name}"
+    "PREFIX=${placeholder "out"}"
+    "OSD=0"
+    "NEW_DYNAREC=1"
+  ];
+
+  buildFlags = [ "all" ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Mupen64Plus core library built for Highscore";
+    homepage = "https://github.com/mupen64plus/mupen64plus-core";
+    license = lib.licenses.gpl2Plus;
+    inherit (libhighscore.meta) maintainers;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+}
