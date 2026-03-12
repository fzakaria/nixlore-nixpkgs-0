From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blazesym: init at 0.2.3
Date: Thu, 12 Mar 2026 03:39:02 +0000
Message-ID: <499136.patch.9f1a7deb7336@nixpkgs.nixlore.dev>
In-Reply-To: <499136@nixpkgs.nixlore.dev>
References: <499136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499136/commits/9f1a7deb733600f8b9485a9c83f464055211af90
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blazesym/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/bl/blazesym/package.nix

diff --git a/pkgs/by-name/bl/blazesym/package.nix b/pkgs/by-name/bl/blazesym/package.nix
new file mode 100644
index 000000000000..12f5f67d99b3
--- /dev/null
+++ b/pkgs/by-name/bl/blazesym/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  elfutils,
+  zlib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "blazesym";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "libbpf";
+    repo = "blazesym";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-S0IEdHSvicStWDfgdgM2QXezXx9pBrs9Zpom3RGBDys=";
+  };
+
+  cargoHash = "sha256-T7bLbqusyUnc2HpgiPOFMR71ujXQ6dvnnrtFRSqj9as=";
+
+  cargoBuildFlags = [
+    "--package"
+    "blazesym-c"
+  ];
+
+  nativeCheckInputs = [
+    pkg-config
+    elfutils
+    zlib
+  ];
+
+  cargoTestFlags = [
+    "--no-run"
+    "--package"
+    "blazesym-c"
+  ];
+
+  postInstall = ''
+    install -Dm644 capi/include/blazesym.h "$out/include/blazesym.h"
+  '';
+
+  meta = {
+    description = "Library for address symbolization and related tasks";
+    homepage = "https://github.com/libbpf/blazesym";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ aaronjheng ];
+  };
+})
