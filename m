From: "RAMA" <143774106+Nomadcxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gslapper: init at 1.5.4
Date: Fri, 30 Oct 2026 14:47:06 +0000
Message-ID: <581000.patch.98e1eb94057d@nixpkgs.nixlore.dev>
In-Reply-To: <581000@nixpkgs.nixlore.dev>
References: <581000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581000/commits/98e1eb94057ddee5dbb94935b0ad1a01e831f20a
X-GitHub-Login: Nomadcxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gslapper/package.nix | 76 ++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/gs/gslapper/package.nix

diff --git a/pkgs/by-name/gs/gslapper/package.nix b/pkgs/by-name/gs/gslapper/package.nix
new file mode 100644
index 000000000000..0c5eac66d612
--- /dev/null
+++ b/pkgs/by-name/gs/gslapper/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  procps,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  libglvnd,
+  systemd,
+  gst_all_1,
+  wrapGAppsNoGuiHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gslapper";
+  version = "1.5.4";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Nomadcxx";
+    repo = "gSlapper";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Otjo4a/Yz2ozT0jeJtW7du69dnw/cuYHzHiwNcxyD9Y=";
+  };
+
+  strictDeps = true;
+  doCheck = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+    wrapGAppsNoGuiHook
+  ];
+
+  buildInputs = [
+    libglvnd
+    systemd
+    wayland
+    wayland-protocols
+  ]
+  ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-libav
+  ]);
+
+  postPatch = ''
+    substituteInPlace src/process_utils.c \
+      --replace-fail 'posix_spawnp(&child, "pidof"' \
+                     'posix_spawnp(&child, "${lib.getExe' procps "pidof"}"'
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GStreamer-based Wayland wallpaper daemon for images and video";
+    homepage = "https://github.com/Nomadcxx/gSlapper";
+    changelog = "https://github.com/Nomadcxx/gSlapper/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      nikolaizombie1
+      nomadcxx
+    ];
+    mainProgram = "gslapper";
+    platforms = lib.platforms.linux;
+  };
+})
