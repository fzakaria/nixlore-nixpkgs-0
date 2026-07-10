From: "George Huebner" <ghuebner@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xvcd: init at 2026.07.09.e24745d
Date: Fri, 10 Jul 2026 08:37:33 +0000
Message-ID: <540247.patch.d10237b00eaa@nixpkgs.nixlore.dev>
In-Reply-To: <540247@nixpkgs.nixlore.dev>
References: <540247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540247/commits/d10237b00eaab8885e9855fa0d09de87836036b9
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xvcd/package.nix | 41 ++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/xv/xvcd/package.nix

diff --git a/pkgs/by-name/xv/xvcd/package.nix b/pkgs/by-name/xv/xvcd/package.nix
new file mode 100644
index 000000000000..ea6247db6e4f
--- /dev/null
+++ b/pkgs/by-name/xv/xvcd/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libusb1,
+  libftdi1,
+}:
+
+stdenv.mkDerivation {
+  pname = "xvcd";
+  version = "2026.07.09.e24745d";
+
+  src = fetchFromGitHub {
+    owner = "tmbinc";
+    repo = "xvcd";
+    rev = "e24745d5fe29b52d30e5c08cda4f2ecdf4909abb";
+    hash = "sha256-/O1Oal3RBqCNTgTzvFkq6DkUJH8rHWQyuoCu3e97tro=";
+  };
+
+  buildInputs = [
+    libusb1
+    libftdi1
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv bin/xvcd $out/bin/
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Xilinx Virtual Cable server";
+    homepage = "https://github.com/tmbinc/xvcd";
+    license = lib.licenses.cc0;
+    mainProgram = "xvcd";
+    maintainers = with lib.maintainers; [ feyorsh ];
+    platforms = lib.platforms.unix;
+  };
+}
