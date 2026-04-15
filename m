From: "Garrett Gonzalez-Rivas" <grg@njit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] logitune: init at 0.2.3
Date: Wed, 15 Apr 2026 11:17:49 +0000
Message-ID: <510270.patch.739146f3b167@nixpkgs.nixlore.dev>
In-Reply-To: <510270@nixpkgs.nixlore.dev>
References: <510270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510270/commits/739146f3b16746b6f5cb40834ad40c49d6244668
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
 pkgs/by-name/lo/logitune/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/lo/logitune/package.nix

diff --git a/pkgs/by-name/lo/logitune/package.nix b/pkgs/by-name/lo/logitune/package.nix
new file mode 100644
index 000000000000..6e82b7f2afd5
--- /dev/null
+++ b/pkgs/by-name/lo/logitune/package.nix
@@ -0,0 +1,54 @@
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
+  strictDeps = true;
+  __structuredAttrs = true;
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
