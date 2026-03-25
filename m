From: "Atemo-C" <c.roux1993@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Added the `fedora-media-writer-qt` package
Date: Wed, 25 Mar 2026 21:24:34 +0000
Message-ID: <503510.patch.4f26b318d83a@nixpkgs.nixlore.dev>
In-Reply-To: <503510@nixpkgs.nixlore.dev>
References: <503510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503510/commits/4f26b318d83ab866c2d11ae654e02ef67af788c2
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fe/fedora-media-writer-qt/package.nix     | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/fe/fedora-media-writer-qt/package.nix

diff --git a/pkgs/by-name/fe/fedora-media-writer-qt/package.nix b/pkgs/by-name/fe/fedora-media-writer-qt/package.nix
new file mode 100644
index 000000000000..447bff6d212c
--- /dev/null
+++ b/pkgs/by-name/fe/fedora-media-writer-qt/package.nix
@@ -0,0 +1,45 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  pkg-config,
+  qt6,
+  stdenv,
+  udisks,
+  xz,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fedora-media-writer-qt";
+  version = "5.2.9";
+
+  src = fetchFromGitHub {
+    owner = "FedoraQt";
+    repo = "MediaWriter";
+    rev = finalAttrs.version;
+    hash = "sha256-tZ0GzaEzhklD/FJocnRmet+dvBwZoNYVhJfF1NY6puE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtsvg
+    udisks
+    xz
+  ];
+
+  meta = {
+    description = "Write Fedora and other distributions images onto portable devices such as flash disks.";
+    homepage = "https://github.com/FedoraQt/MediaWriter";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ atemo-c ];
+    platforms = lib.platforms.linux;
+    mainProgram = "mediawriter";
+  };
+})
\ No newline at end of file
