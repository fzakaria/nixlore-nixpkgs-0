From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] tinygltf_2: init at 2.9.7
Date: Wed, 16 Sep 2026 23:00:29 +0000
Message-ID: <564045.patch.428e44b0e258@nixpkgs.nixlore.dev>
In-Reply-To: <564045@nixpkgs.nixlore.dev>
References: <564045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564045/commits/428e44b0e258019c4acf4363e4394be04b6023ed
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinygltf_2/package.nix | 49 ++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ti/tinygltf_2/package.nix

diff --git a/pkgs/by-name/ti/tinygltf_2/package.nix b/pkgs/by-name/ti/tinygltf_2/package.nix
new file mode 100644
index 000000000000..d0fe5e97b737
--- /dev/null
+++ b/pkgs/by-name/ti/tinygltf_2/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+
+  # nativeBuildInputs
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tinygltf";
+  version = "2.9.7";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "syoyo";
+    repo = "tinygltf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tG9hrR2rsfgS8zCBNdcplig2vyiIcNspSVKop03Zx9A=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    # unvendoring will break downstream applications
+    # unless at least patch the CMake modules
+    (lib.cmakeBool "TINYGLTF_INSTALL_VENDOR" true)
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex=^v(2\\..*)"
+    ];
+  };
+
+  meta = {
+    description = "Header only C++11 tiny glTF 2.0 library";
+    homepage = "https://github.com/syoyo/tinygltf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ onny ];
+    platforms = lib.platforms.unix;
+  };
+})
