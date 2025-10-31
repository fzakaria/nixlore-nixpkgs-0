From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tqftpserv: init at 1.1-unstable-2025-08-01
Date: Fri, 31 Oct 2025 07:41:16 +0000
Message-ID: <457180.patch.48f5aa65c4a3@nixpkgs.nixlore.dev>
In-Reply-To: <457180@nixpkgs.nixlore.dev>
References: <457180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457180/commits/48f5aa65c4a3c1bbefd70e31c35e83829aece01d
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/tq/tqftpserv/package.nix | 46 +++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/tq/tqftpserv/package.nix

diff --git a/pkgs/by-name/tq/tqftpserv/package.nix b/pkgs/by-name/tq/tqftpserv/package.nix
new file mode 100644
index 000000000000..401ea4646d72
--- /dev/null
+++ b/pkgs/by-name/tq/tqftpserv/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  meson,
+  ninja,
+  pkg-config,
+  qrtr,
+  systemd,
+  zstd,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tqftpserv";
+  # Use unstable for fixed systemd service
+  # with removed qrtr-ns dependency.
+  version = "1.1-unstable-2025-08-01";
+
+  src = fetchFromGitHub {
+    owner = "linux-msm";
+    repo = "tqftpserv";
+    rev = "408ca1ed5e4e0a9ac3650b13d3f3c60079b3e2a3";
+    hash = "sha256-IlM/HVdo/7cA9NnJrCW/B0yKks5jWYqxRyy3ay4wDr8=";
+  };
+
+  nativeBuildInputs = [ meson ];
+
+  buildInputs = [
+    qrtr
+    ninja
+    pkg-config
+    systemd
+    zstd
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Trivial File Transfer Protocol server over AF_QIPCRTR";
+    homepage = "https://github.com/linux-msm/tqftpserv";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "tqftpserv";
+  };
+})
