From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] felix86: init at 26.03
Date: Fri, 03 Apr 2026 10:29:52 +0000
Message-ID: <506264.patch.74f6f7b4e045@nixpkgs.nixlore.dev>
In-Reply-To: <506264@nixpkgs.nixlore.dev>
References: <506264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506264/commits/74f6f7b4e045caab8cc25ec86a0b53a7cfb9e1d3
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/felix86/package.nix | 62 +++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/fe/felix86/package.nix

diff --git a/pkgs/by-name/fe/felix86/package.nix b/pkgs/by-name/fe/felix86/package.nix
new file mode 100644
index 000000000000..c39259191e98
--- /dev/null
+++ b/pkgs/by-name/fe/felix86/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  cmake,
+  pkg-config,
+
+  libGL,
+  libx11,
+  vulkan-headers,
+  vulkan-loader,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "felix86";
+  version = "26.03";
+
+  src = fetchFromGitHub {
+    owner = "OFFTKP";
+    repo = "felix86";
+    tag = finalAttrs.version;
+    hash = "sha256-A586hVKpS4Z/hZsesTBqpRzYJpaFxatCuBnoIPtoDFI=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    vulkan-headers
+  ];
+
+  buildInputs = [
+    libGL
+    libx11
+    vulkan-loader
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 felix86 $out/bin/felix86
+
+    runHook postInstall
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "ZYDIS_BUILD_DOXYGEN" false)
+    (lib.cmakeBool "BUILD_TESTS" true)
+  ];
+
+  meta = {
+    description = "x86 and x86-64 userspace emulator for RISC-V Linux";
+    homepage = "https://github.com/OFFTKP/felix86";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "felix86";
+    platforms = [ "riscv64-linux" ];
+  };
+})
