From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] openttd-opensfx: init at 1.0.3
Date: Tue, 17 Nov 2026 08:36:29 +0000
Message-ID: <589395.patch.467a3c06a21a@nixpkgs.nixlore.dev>
In-Reply-To: <589395@nixpkgs.nixlore.dev>
References: <589395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589395/commits/467a3c06a21a7075b5d94404536068da6c8040a3
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSFX provides the Sound Base Set for OpenTTD.

Homepage: https://github.com/OpenTTD/OpenSFX
---
 pkgs/by-name/op/openttd-opensfx/package.nix | 46 +++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/op/openttd-opensfx/package.nix

diff --git a/pkgs/by-name/op/openttd-opensfx/package.nix b/pkgs/by-name/op/openttd-opensfx/package.nix
new file mode 100644
index 000000000000..24b168e2b869
--- /dev/null
+++ b/pkgs/by-name/op/openttd-opensfx/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  openttd-catcodec,
+  python3,
+  which,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openttd-opensfx";
+  version = "1.0.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenTTD";
+    repo = "OpenSFX";
+    tag = finalAttrs.version;
+    hash = "sha256-VXxu6LD+TThHMY4PWjDtXTpochiMIch9Ru6G621P60o=";
+  };
+
+  postPatch = ''
+    patchShebangs scripts/translations.sh
+  '';
+
+  nativeBuildInputs = [
+    openttd-catcodec
+    python3
+    which
+  ];
+
+  makeFlags = [
+    "INSTALL_DIR=${placeholder "out"}"
+    "DIR_NAME=opensfx-${finalAttrs.version}"
+  ];
+
+  meta = {
+    changelog = "https://github.com/OpenTTD/OpenSFX/blob/master/changelog.txt";
+    homepage = "https://github.com/OpenTTD/OpenSFX/";
+    description = "Sound Base Set for OpenTTD";
+    license = lib.licenses.cc-by-sa-30;
+    maintainers = [ lib.maintainers.magicquark ];
+    platforms = lib.platforms.all;
+  };
+})
