From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rux: init at 0.3.0
Date: Sun, 05 Jul 2026 14:53:06 +0000
Message-ID: <538690.patch.f4d03639384e@nixpkgs.nixlore.dev>
In-Reply-To: <538690@nixpkgs.nixlore.dev>
References: <538690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538690/commits/f4d03639384e4fdc5d9a7f8ed58b5b4e32eb8ac9
X-GitHub-Login: AristarkhKenebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rux/package.nix | 59 +++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ru/rux/package.nix

diff --git a/pkgs/by-name/ru/rux/package.nix b/pkgs/by-name/ru/rux/package.nix
new file mode 100644
index 000000000000..bcf9bb2d6d45
--- /dev/null
+++ b/pkgs/by-name/ru/rux/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  llvmPackages_21,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+}:
+
+llvmPackages_21.libcxxStdenv.mkDerivation (finalAttrs: {
+  pname = "rux";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "rux-lang";
+    repo = "Rux";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-GqShkT8uXi0C1W0G2+nuU8p1NcigdfEPOF/Yb5KCOhk=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 4.2)" "cmake_minimum_required(VERSION 4.1)"
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    llvmPackages_21.libcxx
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_CXX_SCAN_FOR_MODULES=OFF"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp ../Bin/Release/rux $out/bin/
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A fast, compiled, strongly typed, multi-paradigm programming language";
+    homepage = "https://rux-lang.dev";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      KirCK
+      lukas-sgx
+    ];
+    mainProgram = "rux";
+    platforms = platforms.all;
+  };
+})
