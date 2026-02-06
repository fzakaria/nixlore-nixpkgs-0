From: "Abdullah Imad" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] libm2k: init at 0.9.0
Date: Fri, 06 Feb 2026 19:31:10 +0000
Message-ID: <487734.patch.316ab5871d0d@nixpkgs.nixlore.dev>
In-Reply-To: <487734@nixpkgs.nixlore.dev>
References: <487734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487734/commits/316ab5871d0d9855006f206c85f2a7bb66bd45a0
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libm2k/package.nix | 54 ++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/li/libm2k/package.nix

diff --git a/pkgs/by-name/li/libm2k/package.nix b/pkgs/by-name/li/libm2k/package.nix
new file mode 100644
index 000000000000..83b5a067b329
--- /dev/null
+++ b/pkgs/by-name/li/libm2k/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libiio,
+  libad9361,
+  libusb1,
+  libxml2,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libm2k";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "analogdevicesinc";
+    repo = "libm2k";
+    tag = "v${version}";
+    hash = "sha256-3R0/tah7d3mfZc0NhAWHF4t1lejD2vMWj3kjMcWq2xk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    libiio
+    libad9361
+    libusb1
+    libxml2
+  ];
+
+  cmakeFlags = [
+    "-DENABLE_PYTHON=OFF"
+    "-DENABLE_CSHARP=OFF"
+    "-DBUILD_EXAMPLES=OFF"
+    "-DENABLE_TOOLS=on"
+    "-DINSTALL_UDEV_RULES=ON"
+    "-DUDEV_RULES_PATH=${placeholder "out"}/lib/udev/rules.d"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "C++ library for interfacing with the ADALM2000";
+    homepage = "https://github.com/analogdevicesinc/libm2k";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ imadnyc ];
+    platforms = lib.platforms.linux;
+  };
+}
