From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swicc: init at 0-unstable-2026-05-02
Date: Tue, 11 Aug 2026 16:17:22 +0000
Message-ID: <551549.patch.b344dab662fa@nixpkgs.nixlore.dev>
In-Reply-To: <551549@nixpkgs.nixlore.dev>
References: <551549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551549/commits/b344dab662fab6d1c4d10ed5ab8d22434af16b9d
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swicc/package.nix | 43 +++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/sw/swicc/package.nix

diff --git a/pkgs/by-name/sw/swicc/package.nix b/pkgs/by-name/sw/swicc/package.nix
new file mode 100644
index 000000000000..1b1804e284aa
--- /dev/null
+++ b/pkgs/by-name/sw/swicc/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gcc,
+  cmake,
+}:
+
+stdenv.mkDerivation {
+  pname = "swicc";
+  version = "0-unstable-2026-05-02";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tomasz-lisowski";
+    repo = "swicc";
+    rev = "2b9c3257816fdd97f7673f3f6eebed0541202047";
+    hash = "sha256-7+kxrZY165aJsVSAZgmcNlazDA8JmK4qdU6DD+ptAUc=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    gcc
+    cmake
+  ];
+
+  configurePhase = ''
+    make main-dbg
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib
+    cp -v ./build/libswicc.a $out/lib
+    cp -rv ./include $out
+  '';
+
+  meta = {
+    description = "Framework for creating smart cards";
+    homepage = "https://github.com/tomasz-lisowski/swicc";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+}
