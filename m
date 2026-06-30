From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fotowall: init at 1.1.0
Date: Tue, 30 Jun 2026 11:19:08 +0000
Message-ID: <537014.patch.f7576c972f0f@nixpkgs.nixlore.dev>
In-Reply-To: <537014@nixpkgs.nixlore.dev>
References: <537014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537014/commits/f7576c972f0fabc422386139d01041dd51fd40dc
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fotowall/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/fo/fotowall/package.nix

diff --git a/pkgs/by-name/fo/fotowall/package.nix b/pkgs/by-name/fo/fotowall/package.nix
new file mode 100644
index 000000000000..bcaa5c0235a0
--- /dev/null
+++ b/pkgs/by-name/fo/fotowall/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fotowall";
+  version = "1.1.0";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fotowall";
+    repo = "fotowall";
+    rev = "v${version}";
+    hash = "sha256-3zgZ9yuS7N/pqWF9CczMSjWb1afMFaNYPRgwEo/AZp8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg
+  ];
+
+  meta = {
+    description = "Pictures collage & creativity tool";
+    homepage = "https://github.com/fotowall/fotowall";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+    mainProgram = "fotowall";
+  };
+}
