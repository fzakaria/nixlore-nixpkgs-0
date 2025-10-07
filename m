From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pluginval: init at 1.0.4
Date: Tue, 07 Oct 2025 09:24:37 +0000
Message-ID: <449431.patch.0bbab71d9875@nixpkgs.nixlore.dev>
In-Reply-To: <449431@nixpkgs.nixlore.dev>
References: <449431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449431/commits/0bbab71d987500018d290075cf30c2a92006cd6f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8d665b5b7aa29cd7a0235e9b129529a4090bd3d3)
---
 pkgs/by-name/pl/pluginval/package.nix | 70 +++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/pl/pluginval/package.nix

diff --git a/pkgs/by-name/pl/pluginval/package.nix b/pkgs/by-name/pl/pluginval/package.nix
new file mode 100644
index 000000000000..cf982a0ceabf
--- /dev/null
+++ b/pkgs/by-name/pl/pluginval/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  alsa-lib,
+  fontconfig,
+  freetype,
+  libX11,
+  libXcomposite,
+  libXcursor,
+  libXdmcp,
+  libXext,
+  libXinerama,
+  libXrandr,
+  libXtst,
+  ladspaH,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pluginval";
+  version = "1.0.4";
+  src = fetchFromGitHub {
+    owner = "Tracktion";
+    repo = "pluginval";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-j4Lb3pcw0931o63OvTTaIm2UzvYDIjmnaCXGvKB4gwM=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    fontconfig
+    freetype
+    libX11
+    libXcomposite
+    libXcursor
+    libXdmcp
+    libXext
+    libXinerama
+    libXrandr
+    libXtst
+    ladspaH
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Debug")
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 pluginval_artefacts/Debug/pluginval $out/bin/pluginval
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Cross-platform plugin validator and tester for AU/VST2/VST3 plugins";
+    homepage = "https://github.com/Tracktion/pluginval";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ magnetophon ];
+    platforms = lib.platforms.linux;
+    mainProgram = "pluginval";
+  };
+})
