From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] btfdump: init at 0.0.4
Date: Tue, 26 Aug 2025 15:40:50 +0000
Message-ID: <437159.patch.70bf6928aabd@nixpkgs.nixlore.dev>
In-Reply-To: <437159@nixpkgs.nixlore.dev>
References: <437159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437159/commits/70bf6928aabdaec084bd3b32590a3d62e80ace00
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required to run tests for bpf-linker
---
 pkgs/by-name/bt/btfdump/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/bt/btfdump/package.nix

diff --git a/pkgs/by-name/bt/btfdump/package.nix b/pkgs/by-name/bt/btfdump/package.nix
new file mode 100644
index 000000000000..f90f3fa12b1c
--- /dev/null
+++ b/pkgs/by-name/bt/btfdump/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchCrate,
+  cargo-hack,
+  rustc,
+  zlib,
+  libxml2,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "btfdump";
+  version = "0.0.4";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-iLYGFXB4goiY7eJXXBhX9Y1TOltsW40ogeBhvTV2NvU=";
+  };
+
+  cargoHash = "sha256-uGp9XaqepceUmaEKBVEcu8oorfMAOk8BCPIHtun8Sto=";
+
+  meta = {
+    description = "BTF introspection tool";
+    mainProgram = "btf";
+    homepage = "https://github.com/anakryiko/btfdump";
+    license = with lib.licenses; [ bsd2 ];
+    maintainers = [ ];
+  };
+}
