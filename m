From: "hustlerone" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangowc: init at 0.10.5
Date: Sat, 27 Sep 2025 20:05:24 +0000
Message-ID: <446756.patch.5fc0dd04b662@nixpkgs.nixlore.dev>
In-Reply-To: <446756@nixpkgs.nixlore.dev>
References: <446756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446756/commits/5fc0dd04b662fa951ca05160e01b1ea0ae07aaef
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Tom van Dijk <18gatenmaker6@gmail.com>
---
 pkgs/by-name/ma/mangowc/package.nix | 75 +++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/ma/mangowc/package.nix

diff --git a/pkgs/by-name/ma/mangowc/package.nix b/pkgs/by-name/ma/mangowc/package.nix
new file mode 100644
index 000000000000..bc0f9699129f
--- /dev/null
+++ b/pkgs/by-name/ma/mangowc/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  libX11,
+  libinput,
+  libxcb,
+  libxkbcommon,
+  pcre2,
+  pixman,
+  pkg-config,
+  stdenv,
+  fetchFromGitHub,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  xcbutilwm,
+  xwayland,
+  enableXWayland ? true,
+  meson,
+  ninja,
+  scenefx,
+  wlroots_0_19,
+  libGL,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mangowc";
+  version = "0.10.5";
+
+  src = fetchFromGitHub {
+    owner = "DreamMaoMao";
+    repo = "mangowc";
+    tag = finalAttrs.version;
+    hash = "sha256-ZESyUtCiIQh6R0VYAo8YaP95Damw3MJVvKy5qU3pgTA=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    libinput
+    libxcb
+    libxkbcommon
+    pcre2
+    pixman
+    wayland
+    wayland-protocols
+    wlroots_0_19
+    scenefx
+    libGL
+  ]
+  ++ lib.optionals enableXWayland [
+    libX11
+    xcbutilwm
+    xwayland
+  ];
+
+  passthru = {
+    providedSessions = [
+      "dwl"
+      "mangowc"
+    ];
+  };
+
+  meta = {
+    mainProgram = "mango";
+    description = "Lightweight and feature-rich Wayland compositor based on dwl";
+    homepage = "https://github.com/DreamMaoMao/mangowc";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ hustlerone ];
+    platforms = lib.platforms.linux;
+  };
+})
