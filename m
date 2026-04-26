From: "MoeLeak" <i@leak.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vkpeak: init at 0-unstable-2026-01-12
Date: Sun, 26 Apr 2026 14:53:51 +0000
Message-ID: <513712.patch.2c12dab2ac80@nixpkgs.nixlore.dev>
In-Reply-To: <513712@nixpkgs.nixlore.dev>
References: <513712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513712/commits/2c12dab2ac8011ace5dfadea36a6a299b6ebf9e8
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vk/vkpeak/package.nix | 68 ++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/vk/vkpeak/package.nix

diff --git a/pkgs/by-name/vk/vkpeak/package.nix b/pkgs/by-name/vk/vkpeak/package.nix
new file mode 100644
index 000000000000..95442f14a966
--- /dev/null
+++ b/pkgs/by-name/vk/vkpeak/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  makeWrapper,
+  moltenvk,
+  vulkan-headers,
+  vulkan-loader,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vkpeak";
+  version = "0-unstable-2026-01-12";
+
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "nihui";
+    repo = "vkpeak";
+    tag = "20260112";
+    fetchSubmodules = true;
+    hash = "sha256-m/qv8E8KqF4lr/xp0Bf8MMLSiPV8JQdID7NBEWhFjaA=";
+  };
+
+  postPatch = ''
+    echo 'install(TARGETS vkpeak RUNTIME DESTINATION bin)' >> CMakeLists.txt
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "GLSLANG_ENABLE_INSTALL" false)
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+  ];
+
+  buildInputs = [
+    vulkan-headers
+    vulkan-loader
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin moltenvk;
+
+  postFixup =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        wrapProgram $out/bin/vkpeak \
+          --set-default NCNN_VULKAN_DRIVER ${moltenvk}/lib/libMoltenVK.dylib \
+          --set-default VK_DRIVER_FILES ${moltenvk}/share/vulkan/icd.d/MoltenVK_icd.json
+      ''
+    else
+      lib.optionalString stdenv.hostPlatform.isLinux ''
+        wrapProgram $out/bin/vkpeak \
+          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
+      '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Synthetic benchmark for measuring peak capabilities of Vulkan devices";
+    homepage = "https://github.com/nihui/vkpeak";
+    license = lib.licenses.mit;
+    mainProgram = "vkpeak";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ moeleak ];
+  };
+})
