From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neve: init at 2.0.0
Date: Tue, 14 Apr 2026 19:39:02 +0000
Message-ID: <510066.patch.37bf7d87b860@nixpkgs.nixlore.dev>
In-Reply-To: <510066@nixpkgs.nixlore.dev>
References: <510066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510066/commits/37bf7d87b8600e48c32b8e25a9bb12c8b9ab99ed
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neve/package.nix | 60 ++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ne/neve/package.nix

diff --git a/pkgs/by-name/ne/neve/package.nix b/pkgs/by-name/ne/neve/package.nix
new file mode 100644
index 000000000000..2acdbcdf4255
--- /dev/null
+++ b/pkgs/by-name/ne/neve/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libgit2,
+  libssh2,
+  openssl,
+  zlib,
+  xz,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "neve";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "MCB-SMART-BOY";
+    repo = "Neve";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EeN5KrJkrHcdBf/qBPhySDGpYqB6CWEgjuYSbYwuU+E=";
+  };
+
+  cargoHash = "sha256-U7mUFiAG2JIO47Ym9sICLWXVhY/EF5PoeHugHMcZswg=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    libssh2
+    openssl
+    zlib
+    xz
+  ];
+
+  cargoBuildFlags = [
+    "-p"
+    "neve"
+  ];
+
+  doCheck = false;
+
+  env = {
+    LIBGIT2_NO_VENDOR = true;
+    LIBSSH2_SYS_USE_PKG_CONFIG = true;
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  meta = {
+    description = "Standalone language for system configuration, builds, and shell automation";
+    homepage = "https://github.com/MCB-SMART-BOY/Neve";
+    changelog = "https://github.com/MCB-SMART-BOY/Neve/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mpl20;
+    mainProgram = "neve";
+    platforms = lib.platforms.unix;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+})
