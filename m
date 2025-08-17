From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprmagnifier: init at unstable-2025-05-16
Date: Sun, 17 Aug 2025 19:53:28 +0000
Message-ID: <434540.patch.9d8255d7fe7f@nixpkgs.nixlore.dev>
In-Reply-To: <434540@nixpkgs.nixlore.dev>
References: <434540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434540/commits/9d8255d7fe7f16fe29e0af6abe2e2328082daf03
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 pkgs/by-name/hy/hyprmagnifier/package.nix | 60 +++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprmagnifier/package.nix

diff --git a/pkgs/by-name/hy/hyprmagnifier/package.nix b/pkgs/by-name/hy/hyprmagnifier/package.nix
new file mode 100644
index 000000000000..48042f069a6c
--- /dev/null
+++ b/pkgs/by-name/hy/hyprmagnifier/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  hyprwayland-scanner,
+  libxkbcommon,
+  pango,
+  libjpeg,
+  hyprutils,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation {
+  pname = "hyprmagnifier";
+  version = "0.0.1-unstable-2025-05-16";
+
+  src = fetchFromGitHub {
+    owner = "st0rmbtw";
+    repo = "hyprmagnifier";
+    rev = "ce05ed35a1a7f9df976be7ee604d291ddad9c91c";
+    hash = "sha256-vsQnL3R7lPKsUlDQKXirWMj/3qI377g7PkKlN+eVDTI=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    hyprwayland-scanner
+  ];
+
+  buildInputs = [
+    wayland
+    wayland-protocols
+    wayland-scanner
+    hyprwayland-scanner
+    libxkbcommon
+    pango
+    libjpeg
+    hyprutils
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "wlroots-compatible Wayland magnifier that does not suck";
+    homepage = "https://github.com/st0rmbtw/hyprmagnifier";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      matthewcroughan
+    ];
+    mainProgram = "hyprmagnifier";
+    platforms = lib.platforms.all;
+  };
+}
