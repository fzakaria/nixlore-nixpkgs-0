From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dlpack: init at 1.3
Date: Mon, 01 Jun 2026 11:15:37 +0000
Message-ID: <526703.patch.19724fe21fe3@nixpkgs.nixlore.dev>
In-Reply-To: <526703@nixpkgs.nixlore.dev>
References: <526703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526703/commits/19724fe21fe3bbac4b47fb1fc934998c70af1480
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dlpack/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/dl/dlpack/package.nix

diff --git a/pkgs/by-name/dl/dlpack/package.nix b/pkgs/by-name/dl/dlpack/package.nix
new file mode 100644
index 000000000000..e8c0db107313
--- /dev/null
+++ b/pkgs/by-name/dl/dlpack/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  # nativeBuildInputs
+  cmake,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dlpack";
+  version = "1.3";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "dmlc";
+    repo = "dlpack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kIHBgTYaHEmweRBFtRl1pXhOyQ5TEwU8dLUssTMEnpc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  # no tests
+  doCheck = false;
+
+  meta = {
+    description = "Open in-memory tensor structure for sharing tensors among frameworks";
+    homepage = "https://github.com/dmlc/dlpack";
+    downloadPage = "https://github.com/dmlc/dlpack/releases";
+    changelog = "https://github.com/dmlc/dlpack/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ prince213 ];
+  };
+})
