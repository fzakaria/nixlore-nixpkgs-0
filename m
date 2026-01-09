From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radiance-vj: init at 0.7.1
Date: Fri, 09 Jan 2026 16:32:32 +0000
Message-ID: <478461.patch.75508ddfbc67@nixpkgs.nixlore.dev>
In-Reply-To: <478461@nixpkgs.nixlore.dev>
References: <478461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478461/commits/75508ddfbc675e78010f91c22622b0010aa35c18
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radiance-vj/package.nix | 92 +++++++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/ra/radiance-vj/package.nix

diff --git a/pkgs/by-name/ra/radiance-vj/package.nix b/pkgs/by-name/ra/radiance-vj/package.nix
new file mode 100644
index 000000000000..7325c2b65dbc
--- /dev/null
+++ b/pkgs/by-name/ra/radiance-vj/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libxkbcommon,
+  mpv-unwrapped,
+  vulkan-loader,
+  stdenv,
+  alsa-lib,
+  wayland,
+  libX11,
+  libXcursor,
+  libXi,
+  libXrandr,
+  libXinerama,
+  libXpresent,
+  libXfixes,
+  libXext,
+  libxcb,
+  yt-dlp,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "radiance";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "zbanks";
+    repo = "radiance";
+    rev = version;
+    hash = "sha256-RWPcbUg7/gggPuUZLyMJ/m2S5GGfrdE6SWyXERIXsdk=";
+  };
+
+  cargoHash = "sha256-ESEFpGxqfDPOY1vrQk0IeOZiP8c5RNwPeKF3vRZRW0Q=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    mpv-unwrapped
+    vulkan-loader
+    libxkbcommon
+    alsa-lib
+    wayland
+    libX11
+    libXcursor
+    libXi
+    libXrandr
+    libXinerama
+    libXpresent
+    libXfixes
+    libXext
+    libxcb
+  ];
+
+  propagatedUserEnvPkgs = [
+    yt-dlp
+  ];
+
+  preFixup = ''
+    patchelf \
+      --add-rpath "${
+        lib.makeLibraryPath [
+          libxkbcommon
+          libX11
+          libXcursor
+          libXi
+          libXrandr
+          libXinerama
+          libXpresent
+          libXfixes
+          libXext
+        ]
+      }:$out/lib" \
+      $out/bin/radiance \
+      --add-needed libxkbcommon-x11.so
+  '';
+
+  # Floating-point exact-equality bugs upstream
+  doCheck = false;
+
+  meta = {
+    description = "Video art software for VJs";
+    homepage = "https://github.com/zbanks/radiance";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ magnetophon ];
+    mainProgram = "radiance";
+    platforms = lib.platforms.linux;
+  };
+}
