From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxdeploy: init at 0-unstable-2026-04-12
Date: Tue, 14 Apr 2026 15:57:44 +0000
Message-ID: <510008.patch.7b4a3c8556b6@nixpkgs.nixlore.dev>
In-Reply-To: <510008@nixpkgs.nixlore.dev>
References: <510008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510008/commits/7b4a3c8556b6a1bb20a6e1199b6c6ac3c583d3c9
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linuxdeploy/package.nix | 57 +++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/li/linuxdeploy/package.nix

diff --git a/pkgs/by-name/li/linuxdeploy/package.nix b/pkgs/by-name/li/linuxdeploy/package.nix
new file mode 100644
index 000000000000..aa92e1ebf139
--- /dev/null
+++ b/pkgs/by-name/li/linuxdeploy/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  cmake,
+  pkg-config,
+  cimg,
+  libjpeg,
+  libpng,
+}:
+let
+  excludelist = fetchurl {
+    url = "https://raw.githubusercontent.com/probonopd/AppImages/15a64c20dc23a0154622ba25829364323903b6b5/excludelist";
+    sha256 = "sha256-UNsPiU80sWnEely8DBfbq2Hp7evKW8gmmh5qwb9L2tk=";
+  };
+in
+stdenv.mkDerivation {
+  pname = "linuxdeploy";
+  version = "0-unstable-2026-04-12";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "linuxdeploy";
+    repo = "linuxdeploy";
+    rev = "8dccfe12c273bb598937fcea6da46c0d29d84452";
+    hash = "sha256-gP9yZwrgpRZ4BBYvSnC306iWaV+1cOVxdpxlEBE7aHE=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace src/core/generate-excludelist.sh \
+      --replace-fail "wget --quiet \"\$url\" -O - " "cat ${excludelist}"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    cimg
+    libjpeg
+    libpng
+  ];
+
+  meta = {
+    description = "Tool to bundle Linux applications into AppImage format";
+    homepage = "https://github.com/linuxdeploy/linuxdeploy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ BatteredBunny ];
+    mainProgram = "linuxdeploy";
+    platforms = lib.platforms.linux;
+  };
+}
