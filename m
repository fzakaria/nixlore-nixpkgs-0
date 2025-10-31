From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qrtr: init at 1.1
Date: Fri, 31 Oct 2025 07:25:21 +0000
Message-ID: <457178.patch.f59e02efe711@nixpkgs.nixlore.dev>
In-Reply-To: <457178@nixpkgs.nixlore.dev>
References: <457178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457178/commits/f59e02efe711ff63bb487e808f3d8be176145514
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/qr/qrtr/package.nix | 45 ++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/qr/qrtr/package.nix

diff --git a/pkgs/by-name/qr/qrtr/package.nix b/pkgs/by-name/qr/qrtr/package.nix
new file mode 100644
index 000000000000..5ab40e34579e
--- /dev/null
+++ b/pkgs/by-name/qr/qrtr/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  meson,
+  ninja,
+  pkg-config,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qrtr";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "linux-msm";
+    repo = "qrtr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cPd7bd+S2uVILrFF797FwumPWBOJFDI4NvtoZ9HiWKM=";
+  };
+
+  nativeBuildInputs = [ meson ];
+
+  buildInputs = [
+    ninja
+    pkg-config
+  ];
+
+  mesonFlags = [
+    # The user space QRTR nameservice is not required because
+    # there is a kernel space driver since Linux v5.7-rc1.
+    (lib.mesonEnable "qrtr-ns" false)
+    (lib.mesonEnable "systemd-service" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Userspace reference for net/qrtr in the Linux kernel";
+    homepage = "https://github.com/linux-msm/qrtr";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "qrtr-cfg";
+  };
+})
