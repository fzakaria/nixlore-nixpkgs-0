From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] highscore-genesis-plus-gx: init at 0-unstable-2026-11-16
Date: Thu, 03 Dec 2026 17:17:04 +0000
Message-ID: <597118.patch.e567c887c419@nixpkgs.nixlore.dev>
In-Reply-To: <597118@nixpkgs.nixlore.dev>
References: <597118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597118/commits/e567c887c41973f8d21812f278aa4b40afcba339
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../hi/highscore-genesis-plus-gx/package.nix  | 64 +++++++++++++++++++
 pkgs/by-name/hi/highscore/package.nix         |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/hi/highscore-genesis-plus-gx/package.nix

diff --git a/pkgs/by-name/hi/highscore-genesis-plus-gx/package.nix b/pkgs/by-name/hi/highscore-genesis-plus-gx/package.nix
new file mode 100644
index 000000000000..4bd9573e792e
--- /dev/null
+++ b/pkgs/by-name/hi/highscore-genesis-plus-gx/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  libhighscore,
+  flac,
+  libchdr,
+  libvorbis,
+  zlib,
+  zstd,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "highscore-genesis-plus-gx";
+  version = "0-unstable-2026-11-16";
+
+  src = fetchFromGitHub {
+    owner = "highscore-emu";
+    repo = "Genesis-Plus-GX";
+    rev = "633b735bd52fb6d9cef4c146dc8fee3bcbab2454";
+    hash = "sha256-5czhWPmbb84ZNRLakq//kj1RjY3tCdksI6Gp3XmhW1s=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/highscore";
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
+    flac
+    libchdr
+    libvorbis
+    zlib
+    zstd
+  ];
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Port of Genesis Plus GX to Highscore";
+    homepage = "https://github.com/highscore-emu/Genesis-Plus-GX";
+    license = lib.licenses.unfreeRedistributable; # Non-commercial
+    inherit (libhighscore.meta) maintainers platforms;
+  };
+})
diff --git a/pkgs/by-name/hi/highscore/package.nix b/pkgs/by-name/hi/highscore/package.nix
index 14da2d46f4cd..ac08a63899d7 100644
--- a/pkgs/by-name/hi/highscore/package.nix
+++ b/pkgs/by-name/hi/highscore/package.nix
@@ -8,6 +8,7 @@
   gst_all_1,
   highscore-unwrapped,
   highscore-bsnes,
+  highscore-genesis-plus-gx,
   highscore-mednafen,
   highscore-mgba,
   highscore-mupen64plus,
@@ -20,6 +21,7 @@
   # Allow users to override
   cores ? builtins.filter (p: p.meta.available) [
     highscore-bsnes
+    highscore-genesis-plus-gx
     highscore-mednafen
     highscore-mgba
     highscore-mupen64plus
