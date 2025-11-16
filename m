From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qrtr: init at 0-unstable-2025-03-01
Date: Sun, 16 Nov 2025 15:48:33 +0000
Message-ID: <462279.patch.f95b805b421a@nixpkgs.nixlore.dev>
In-Reply-To: <462279@nixpkgs.nixlore.dev>
References: <462279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462279/commits/f95b805b421a068ab5deecbf173817814be4fdbc
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qrtr/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/qr/qrtr/package.nix

diff --git a/pkgs/by-name/qr/qrtr/package.nix b/pkgs/by-name/qr/qrtr/package.nix
new file mode 100644
index 000000000000..1aa8317260e9
--- /dev/null
+++ b/pkgs/by-name/qr/qrtr/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  cmake,
+  pkg-config,
+  systemd,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qrtr";
+  version = "0-unstable-2025-03-01";
+
+  src = fetchFromGitHub {
+    owner = "linux-msm";
+    repo = "qrtr";
+    rev = "5923eea97377f4a3ed9121b358fd919e3659db7b";
+    hash = "sha256-iHjF/2SQsvB/qC/UykNITH/apcYSVD+n4xA0S/rIfnM=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+  ];
+
+  buildInputs = [ systemd ];
+
+  installFlags = [ "prefix=$(out)" ];
+
+  meta = with lib; {
+    maintainers = with maintainers; [ matthewcroughan ];
+    description = "QMI IDL compiler";
+    homepage = "https://github.com/linux-msm/qrtr";
+    license = licenses.bsd3;
+    platforms = platforms.aarch64;
+  };
+})
