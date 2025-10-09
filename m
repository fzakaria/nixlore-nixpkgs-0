From: "Theo Paris" <theo@theoparis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openzl: init at 0.1.0
Date: Thu, 09 Oct 2025 04:03:03 +0000
Message-ID: <450160.patch.256234f33a2b@nixpkgs.nixlore.dev>
In-Reply-To: <450160@nixpkgs.nixlore.dev>
References: <450160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450160/commits/256234f33a2b8e41d9f5a7728c5fc755b721c1ec
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openzl/package.nix | 49 ++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/op/openzl/package.nix

diff --git a/pkgs/by-name/op/openzl/package.nix b/pkgs/by-name/op/openzl/package.nix
new file mode 100644
index 000000000000..416400da4770
--- /dev/null
+++ b/pkgs/by-name/op/openzl/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  cmakeMinimal,
+  fetchFromGitHub,
+  ninja,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openzl";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "facebook";
+    repo = "openzl";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-oL0ajfedlLu0cfXbzpzG8D3cJ3zaB+AfX5BvpHDhv2Q=";
+  };
+
+  nativeBuildInputs = [
+    cmakeMinimal
+    ninja
+  ];
+
+  cmakeFlags = [
+    "-GNinja"
+  ];
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+  ];
+
+  postInstall = ''
+    install -D cli/zli* $bin/bin/zli
+    install -D tools/sddl/sddl_compiler* $bin/bin/sddl_compiler
+  '';
+
+  meta = {
+    description = "Graph-based data compression framework";
+    homepage = "https://openzl.org";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.theoparis ];
+    platforms = lib.platforms.unix;
+    changelog = "https://github.com/facebook/openzl/blob/${finalAttrs.src.tag}/CHANGELOG";
+    mainProgram = "zli";
+  };
+})
