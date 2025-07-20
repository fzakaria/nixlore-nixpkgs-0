From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayback-x11: init at 0-unstable-2025-07-20
Date: Sun, 20 Jul 2025 09:15:11 +0000
Message-ID: <426859.patch.715e0a9468f2@nixpkgs.nixlore.dev>
In-Reply-To: <426859@nixpkgs.nixlore.dev>
References: <426859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426859/commits/715e0a9468f2ac50ba498fe6cd50ef27b668572d
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayback-x11/package.nix | 64 +++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/wa/wayback-x11/package.nix

diff --git a/pkgs/by-name/wa/wayback-x11/package.nix b/pkgs/by-name/wa/wayback-x11/package.nix
new file mode 100644
index 000000000000..2c3423f0a952
--- /dev/null
+++ b/pkgs/by-name/wa/wayback-x11/package.nix
@@ -0,0 +1,64 @@
+{
+  fetchFromGitLab,
+  lib,
+  libxkbcommon,
+  meson,
+  ninja,
+  pixman,
+  pkg-config,
+  scdoc,
+  stdenv,
+  unstableGitUpdater,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  wlroots_0_19,
+  xwayland,
+}:
+
+stdenv.mkDerivation {
+  pname = "wayback";
+  version = "0-unstable-2025-07-20";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "wayback";
+    repo = "wayback";
+    rev = "4b1b4c59f67a2639e960d6b19e1282cf03fc3660";
+    hash = "sha256-+4fPMVVPoUAYbt0jgfl+dmt0ZNyGGWF7xuF1UzZ2uiU=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    scdoc
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    libxkbcommon
+    pixman
+    wayland
+    wayland-protocols
+    wlroots_0_19
+    xwayland
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "X11 compatibility layer leveraging wlroots and Xwayland";
+    homepage = "https://wayback.freedesktop.org";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "wayback-session";
+    maintainers = with lib.maintainers; [ dramforever ];
+  };
+}
