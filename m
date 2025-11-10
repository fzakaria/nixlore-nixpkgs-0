From: "Valery Ivanov" <ivalery111@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysrepo: init at 3.7.11
Date: Mon, 10 Nov 2025 21:27:09 +0000
Message-ID: <460480.patch.5852f3406a30@nixpkgs.nixlore.dev>
In-Reply-To: <460480@nixpkgs.nixlore.dev>
References: <460480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460480/commits/5852f3406a305138c972dfd45483b2eb627ad288
X-GitHub-Login: ivalery111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Valery Ivanov <ivalery111@gmail.com>
---
 pkgs/by-name/sy/sysrepo/package.nix | 62 +++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/sy/sysrepo/package.nix

diff --git a/pkgs/by-name/sy/sysrepo/package.nix b/pkgs/by-name/sy/sysrepo/package.nix
new file mode 100644
index 000000000000..946fa614dc77
--- /dev/null
+++ b/pkgs/by-name/sy/sysrepo/package.nix
@@ -0,0 +1,62 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+
+  # build time
+  cmake,
+  pkg-config,
+  libyang,
+
+  enableExamples ? false,
+
+  # update script
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sysrepo";
+  version = "3.7.11";
+
+  src = fetchFromGitHub {
+    owner = "sysrepo";
+    repo = "sysrepo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-v3FXY33PuM4/TXH49M6JBKweIry17TxS2ksIBm9X9wg=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libyang
+  ];
+
+  cmakeFlags = [
+    "-DREPO_PATH=$out/etc"
+
+    "-DCMAKE_INSTALL_BINDIR=bin"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+  ]
+  ++ lib.optional (!enableExamples) "-DENABLE_EXAMPLES=OFF";
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "YANG-based configuration and operational state data store";
+    longDescription = ''
+      Sysrepo is a YANG-based configuration and operational state data store for Unix/Linux applications.
+    '';
+    homepage = "https://github.com/sysrepo/sysrepo";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.ivalery111 ];
+  };
+})
