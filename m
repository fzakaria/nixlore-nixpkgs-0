From: =?utf-8?q?Alice_=E2=9C=A8=F0=9F=8C=99_Luna?= <alice@liquidnya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pipedflow: init at 0.3.2
Date: Sun, 12 Apr 2026 15:34:33 +0000
Message-ID: <509289.patch.1b2786e56748@nixpkgs.nixlore.dev>
In-Reply-To: <509289@nixpkgs.nixlore.dev>
References: <509289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509289/commits/1b2786e567487f76e85a373bb8f46ab7695c7f2a
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/pipedflow.nix    | 64 +++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/pipedflow.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/pipedflow.nix b/pkgs/applications/video/obs-studio/plugins/pipedflow.nix
new file mode 100644
index 000000000000..f51e6496d62c
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/pipedflow.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  obs-studio,
+  pipewire,
+  pkg-config,
+  libdrm,
+  libGL,
+  jq,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pipedflow";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "tasokait";
+    repo = "obs-pwvideo";
+    rev = finalAttrs.version;
+    sha256 = "sha256-ROu6u8p0z97aWMS4hNs4M1H5GjrMrJ7au4yWGtqDh+I=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    jq
+  ];
+
+  buildInputs = [
+    obs-studio
+    pipewire
+    libdrm
+    libGL
+  ];
+
+  buildspec = {
+    name = finalAttrs.pname;
+  };
+
+  preConfigure = ''
+    jq '. + $ARGS.positional[0]' ${finalAttrs.src}/buildspec.json --jsonargs ${lib.escapeShellArg (builtins.toJSON finalAttrs.buildspec)} > ./buildspec.json
+  '';
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_LIBDIR=./lib"
+    "-DCMAKE_INSTALL_DATADIR=./share"
+  ];
+
+  meta = {
+    description = "OBS generic PipeWire video source";
+    homepage = "https://github.com/tasokait/obs-pwvideo";
+    maintainers = with lib.maintainers; [
+      liquidnya
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
