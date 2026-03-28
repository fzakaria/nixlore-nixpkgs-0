From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbase91: init at 0.2.1
Date: Sat, 28 Mar 2026 22:11:27 +0000
Message-ID: <504512.patch.fa5fe16e0f15@nixpkgs.nixlore.dev>
In-Reply-To: <504512@nixpkgs.nixlore.dev>
References: <504512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504512/commits/fa5fe16e0f151e2c88935082b89983432321fdcc
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbase91/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/li/libbase91/package.nix

diff --git a/pkgs/by-name/li/libbase91/package.nix b/pkgs/by-name/li/libbase91/package.nix
new file mode 100644
index 000000000000..0d7677007006
--- /dev/null
+++ b/pkgs/by-name/li/libbase91/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  llvmPackages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libbase91";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "douzebis";
+    repo = "base91";
+    rev = "v${version}";
+    hash = "sha256-S5gWC2SmN5lAjfFGK0z31ZL//pRXQG2qLk3RMnzuiys=";
+  };
+
+  sourceRoot = "${src.name}/src";
+
+  nativeBuildInputs = [
+    llvmPackages.clang
+    llvmPackages.bintools
+  ];
+
+  buildPhase = ''
+    clang -O2 -fPIC -shared -o libbase91.so base91.c
+    clang -O2 -c base91.c -o base91.o
+    llvm-ar crs libbase91.a base91.o
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib $out/include $out/share/man/man3
+    cp libbase91.so libbase91.a $out/lib/
+    cp base91.h $out/include/
+    for f in ${src}/rust/base91-cli/man/man3/*.3; do
+      install -Dm444 "$f" $out/share/man/man3/$(basename "$f")
+    done
+  '';
+
+  meta = {
+    description = "basE91 C library";
+    homepage = "https://github.com/douzebis/base91";
+    changelog = "https://github.com/douzebis/base91/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ douzebis ];
+    platforms = lib.platforms.unix;
+  };
+}
