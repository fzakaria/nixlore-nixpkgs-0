From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] highscore-picodrive: init at 0-unstable-2026-11-25
Date: Thu, 03 Dec 2026 17:17:05 +0000
Message-ID: <597118.patch.ced82c464f3e@nixpkgs.nixlore.dev>
In-Reply-To: <597118@nixpkgs.nixlore.dev>
References: <597118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597118/commits/ced82c464f3e7f7348f4def45f581ab0876c3b2d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../hi/highscore-picodrive/package.nix        | 61 +++++++++++++++++++
 pkgs/by-name/hi/highscore/package.nix         |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/hi/highscore-picodrive/package.nix

diff --git a/pkgs/by-name/hi/highscore-picodrive/package.nix b/pkgs/by-name/hi/highscore-picodrive/package.nix
new file mode 100644
index 000000000000..eb954e84766c
--- /dev/null
+++ b/pkgs/by-name/hi/highscore-picodrive/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  libhighscore,
+  libchdr,
+  libvorbis,
+  zlib,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "highscore-picodrive";
+  version = "0-unstable-2026-11-25";
+
+  src = fetchFromGitHub {
+    owner = "highscore-emu";
+    repo = "picodrive";
+    rev = "9fd2733c8bba7038ce4580d40f4bc24790bce87d";
+    hash = "sha256-pCaCDkjU/GapgT+uBzeBflMA2MyASzvY5h/Y9D2PkBE=";
+    fetchSubmodules = true;
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/platform/highscore";
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "run_command('git', 'describe', '--always', '--dirty', '--match', ''', check: false).stdout().strip()" \
+        "'${finalAttrs.src.rev}'"
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libhighscore
+    libchdr
+    libvorbis
+    zlib
+  ];
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Port of PicoDrive to Highscore";
+    homepage = "https://github.com/highscore-emu/picodrive";
+    license = lib.licenses.unfreeRedistributable; # Non-commercial
+    inherit (libhighscore.meta) maintainers platforms;
+  };
+})
diff --git a/pkgs/by-name/hi/highscore/package.nix b/pkgs/by-name/hi/highscore/package.nix
index ac08a63899d7..5ea3a2367697 100644
--- a/pkgs/by-name/hi/highscore/package.nix
+++ b/pkgs/by-name/hi/highscore/package.nix
@@ -13,6 +13,7 @@
   highscore-mgba,
   highscore-mupen64plus,
   highscore-nestopia,
+  highscore-picodrive,
   highscore-prosystem,
   highscore-sameboy,
   highscore-stella,
@@ -26,6 +27,7 @@
     highscore-mgba
     highscore-mupen64plus
     highscore-nestopia
+    highscore-picodrive
     highscore-prosystem
     highscore-sameboy
     highscore-stella
