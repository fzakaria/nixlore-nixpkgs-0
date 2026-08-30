From: "DB8LE" <db8le@darc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmirisdr-4: init at 2.0.0
Date: Sun, 30 Aug 2026 14:57:38 +0000
Message-ID: <558072.patch.d44f79edf57b@nixpkgs.nixlore.dev>
In-Reply-To: <558072@nixpkgs.nixlore.dev>
References: <558072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558072/commits/d44f79edf57b2304c1b4c11a4d066de6fb76e7b5
X-GitHub-Login: DB8LE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmirisdr-4/package.nix | 44 ++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/li/libmirisdr-4/package.nix

diff --git a/pkgs/by-name/li/libmirisdr-4/package.nix b/pkgs/by-name/li/libmirisdr-4/package.nix
new file mode 100644
index 000000000000..f7f2e367b5ce
--- /dev/null
+++ b/pkgs/by-name/li/libmirisdr-4/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libusb1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libmirisdr";
+  version = "2.0.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "f4exb";
+    repo = "libmirisdr-4";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-HH9FEBcZdHvl5mEPduaIojQtFEIZaA2c4qUcHd7EVvk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libusb1
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
+  meta = {
+    description = "Driver and utilities for Mirics MSI2500/MSI001 SDR devices";
+    homepage = "https://github.com/f4exb/libmirisdr-4";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.db8le ];
+    platforms = lib.platforms.unix;
+  };
+})
