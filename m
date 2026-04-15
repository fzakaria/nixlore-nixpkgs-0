From: "Garrett Gonzalez-Rivas" <grg@njit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] logitune: init at 0.2.3
Date: Wed, 15 Apr 2026 09:52:29 +0000
Message-ID: <510245.patch.537260107c3e@nixpkgs.nixlore.dev>
In-Reply-To: <510245@nixpkgs.nixlore.dev>
References: <510245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510245/commits/537260107c3ee830858b4cbaa87b65967c144bcf
X-GitHub-Login: GarrettGR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logitune is a clone of Logitech's Options+ written in Qt6 and allows for
easy configuration of logitech peripherals (especially mice) including
per-application profiles. This offers additional features over tools
like solaar or logiops.

More information can be found in the upstream repo:
https://github.com/mmaher88/logitune
---
 pkgs/by-name/lo/logitune/package.nix | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/lo/logitune/package.nix

diff --git a/pkgs/by-name/lo/logitune/package.nix b/pkgs/by-name/lo/logitune/package.nix
new file mode 100644
index 000000000000..0a76f2f4edef
--- /dev/null
+++ b/pkgs/by-name/lo/logitune/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  qt6,
+  systemd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "logitune";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "mmaher88";
+    repo = "logitune";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zyALn1mOdQoUPj5j045pvCQjffQB6Rl/+QyKziCqixw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtsvg
+    systemd
+  ];
+
+  cmakeFlags = [
+    "-GNinja"
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DBUILD_TESTING=OFF"
+  ];
+
+  meta = {
+    description = "Configure Logitech devices on Linux (Options+ clone)";
+    homepage = "https://github.com/mmaher88/logitune";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.garrettgr ];
+    platforms = with lib.platforms; linux;
+    mainProgram = "logitune";
+  };
+})
