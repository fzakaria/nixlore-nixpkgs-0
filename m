From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] openxcom-extended: init at 8.7.1
Date: Fri, 16 Oct 2026 23:52:16 +0000
Message-ID: <575042.patch.73b04b1a42c8@nixpkgs.nixlore.dev>
In-Reply-To: <575042@nixpkgs.nixlore.dev>
References: <575042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575042/commits/73b04b1a42c8b24fd780d45409781f908258f61c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openxcom-extended/package.nix | 98 +++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/op/openxcom-extended/package.nix

diff --git a/pkgs/by-name/op/openxcom-extended/package.nix b/pkgs/by-name/op/openxcom-extended/package.nix
new file mode 100644
index 000000000000..71dcfabcbbff
--- /dev/null
+++ b/pkgs/by-name/op/openxcom-extended/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  common-updater-scripts,
+  coreutils,
+  git,
+  gnused,
+  libGL,
+  libGLU,
+  pkg-config,
+  SDL_gfx,
+  SDL_image,
+  SDL_mixer,
+  sdl12-compat,
+  versionCheckHook,
+  writeShellScript,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openxcom-extended";
+  version = "8.7.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "MeridianOXC";
+    repo = "OpenXcom";
+    rev = "441cae1b071d249d40a223858cb6bd07fd5d791b";
+    hash = "sha256-SGLZGguLzBp4A4RpkpYzvjagNmxPpTzrLWblMwqE9OI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libGL
+    libGLU
+    SDL_gfx
+    SDL_image
+    SDL_mixer
+    sdl12-compat
+    zlib
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+
+  passthru.updateScript = writeShellScript "update-openxcom-extended" ''
+    set -euo pipefail
+    export PATH=${
+      lib.makeBinPath [
+        common-updater-scripts
+        coreutils
+        git
+        gnused
+      ]
+    }:$PATH
+
+    repo=$(mktemp -d)
+    trap 'rm -rf "$repo"' EXIT
+    git clone --quiet --bare --single-branch --branch oxce-plus \
+      https://github.com/MeridianOXC/OpenXcom.git "$repo"
+
+    rev=$(git -C "$repo" log -1 --format=%H -G OPENXCOM_VERSION_SHORT -- src/version.h)
+    version=$(
+      git -C "$repo" show "$rev:src/version.h" \
+        | sed -nE 's/^#define OPENXCOM_VERSION_SHORT "Extended ([^"]+)"/\1/p'
+    )
+
+    update-source-version openxcom-extended "$version" --rev="$rev"
+  '';
+
+  meta = {
+    description = "Extended fork of OpenXcom, an open source clone of UFO: Enemy Unknown and X-COM: Terror From the Deep";
+    longDescription = ''
+      OpenXcom Extended (OXCE) is a fork of OpenXcom, an open source clone of
+      UFO: Enemy Unknown (X-COM: UFO Defense) and X-COM: Terror From the Deep,
+      with many more features and modding capabilities. It requires the data
+      files from either or both of the original games.
+
+      It is the version recommended by the OpenXcom developers, while
+      OpenXcom itself is kept as a legacy version.
+    '';
+    homepage = "https://openxcom.org/";
+    downloadPage = "https://openxcom.org/oxce/release/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    mainProgram = "openxcom";
+    platforms = lib.platforms.linux;
+  };
+})
