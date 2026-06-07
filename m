From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntsc-rs: init at 0.9.4
Date: Sun, 07 Jun 2026 13:35:59 +0000
Message-ID: <529135.patch.59da78f03630@nixpkgs.nixlore.dev>
In-Reply-To: <529135@nixpkgs.nixlore.dev>
References: <529135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529135/commits/59da78f03630439dd15ec17c6e5cab30869d5496
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntsc-rs/package.nix | 98 +++++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/nt/ntsc-rs/package.nix

diff --git a/pkgs/by-name/nt/ntsc-rs/package.nix b/pkgs/by-name/nt/ntsc-rs/package.nix
new file mode 100644
index 000000000000..e5269cc1efb2
--- /dev/null
+++ b/pkgs/by-name/nt/ntsc-rs/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  glib,
+  gst_all_1,
+  openssl,
+  libclang,
+  wayland,
+  libxkbcommon,
+  libGL,
+  libx11,
+  libxcursor,
+  libxi,
+  makeWrapper,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ntsc-rs";
+  version = "0.9.4";
+
+  src = fetchFromGitHub {
+    owner = "ntsc-rs";
+    repo = "ntsc-rs";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-t65pE7Nk1It4Irhh8JXM+/+ewOGjok5HkmJPUg8tBEg=";
+  };
+
+  cargoHash = "sha256-MAaUrEbRNHZ5IMKUxr22HLacJG3YNvhuVfXyOoa+HEE=";
+
+  nativeBuildInputs = [
+    pkg-config
+    libclang
+    makeWrapper
+  ];
+
+  buildInputs = [
+    glib
+    openssl
+    # I tried to include all related packages here like open-scq30 has done.
+    wayland
+    libxkbcommon
+    libGL
+    libx11
+    libxcursor
+    libxi
+  ]
+  ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+  ]);
+
+  __structuredAttrs = true;
+
+  env = {
+    LIBCLANG_PATH = "${lib.getLib libclang}/lib";
+  };
+
+  # It seems that wrapGAppsHook4 doesn't work for this package.
+  postFixup = ''
+    for prog in \
+      $out/bin/ntsc-rs-launcher \
+      $out/bin/ntsc-rs-standalone
+    do
+      wrapProgram "$prog" \
+        --prefix LD_LIBRARY_PATH : ${
+          lib.makeLibraryPath [
+            wayland
+            libxkbcommon
+            libGL
+            libx11
+            libxcursor
+            libxi
+          ]
+        }
+    done
+  '';
+
+  updateScript = nix-update-script { };
+
+  meta = {
+    description = "Free, open-source VHS effect which emulates NTSC and VHS video artifacts";
+    homepage = "https://ntsc.rs/";
+    downloadPage = "https://github.com/ntsc-rs/ntsc-rs/releases";
+    changelog = "https://github.com/ntsc-rs/ntsc-rs/releases/tag/${finalAttrs.src.tag}";
+    # See https://github.com/ntsc-rs/ntsc-rs/commit/621d2cc53e4f834a21005ec030a3b24fb5cbde38
+    # for more info about licenses.
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ VZstless ];
+    mainProgram = "ntsc-rs";
+  };
+})
