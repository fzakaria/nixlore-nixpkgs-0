From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] openttd-opengfx: init at 8.0
Date: Tue, 17 Nov 2026 08:36:27 +0000
Message-ID: <589395.patch.f671ad20f6c4@nixpkgs.nixlore.dev>
In-Reply-To: <589395@nixpkgs.nixlore.dev>
References: <589395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589395/commits/f671ad20f6c413bd085903fdf6d6babf2389546f
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenGFX provides the 8bpp Graphics Base Set for OpenTTD.
Homepage: https://github.com/OpenTTD/OpenGFX/
---
 pkgs/by-name/op/openttd-opengfx/package.nix | 43 +++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/op/openttd-opengfx/package.nix

diff --git a/pkgs/by-name/op/openttd-opengfx/package.nix b/pkgs/by-name/op/openttd-opengfx/package.nix
new file mode 100644
index 000000000000..a80b6c5ebb6a
--- /dev/null
+++ b/pkgs/by-name/op/openttd-opengfx/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  openttd-grfcodec,
+  openttd-nml,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openttd-opengfx";
+  version = "8.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    repo = "OpenGfx";
+    owner = "OpenTTD";
+    tag = finalAttrs.version;
+    hash = "sha256-5kM+MlI+9xXX0igK6bywU1ebINjzUpvZwMes5/LqfmY=";
+  };
+
+  postPatch = ''
+    patchShebangs scripts/translations.sh
+  '';
+
+  nativeBuildInputs = [
+    openttd-grfcodec
+    openttd-nml
+  ];
+
+  makeFlags = [
+    "INSTALL_DIR=${placeholder "out"}/opengfx-${finalAttrs.version}"
+  ];
+
+  meta = {
+    changelog = "https://github.com/OpenTTD/OpenGFX/blob/master/changelog.txt";
+    homepage = "https://github.com/OpenTTD/OpenGFX/";
+    description = "8bpp Graphics Base Set for OpenTTD";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.magicquark ];
+    platforms = lib.platforms.all;
+  };
+})
