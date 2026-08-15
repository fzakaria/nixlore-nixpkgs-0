From: "Daniel" <29778928+xDAN7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vulkan-profiles: init at 1.4.357.0
Date: Sat, 15 Aug 2026 14:46:05 +0000
Message-ID: <553001.patch.c22eb12443c8@nixpkgs.nixlore.dev>
In-Reply-To: <553001@nixpkgs.nixlore.dev>
References: <553001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553001/commits/c22eb12443c846cc0ce496d5f83a77544686f1a2
X-GitHub-Login: xDAN7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5
---
 pkgs/by-name/vu/vulkan-headers/update.sh    |   1 +
 pkgs/by-name/vu/vulkan-profiles/package.nix | 106 ++++++++++++++++++++
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/vu/vulkan-profiles/package.nix

diff --git a/pkgs/by-name/vu/vulkan-headers/update.sh b/pkgs/by-name/vu/vulkan-headers/update.sh
index dd3fac2ee4dd..d9a60c8f4afb 100755
--- a/pkgs/by-name/vu/vulkan-headers/update.sh
+++ b/pkgs/by-name/vu/vulkan-headers/update.sh
@@ -9,6 +9,7 @@ SDK_PACKAGES=(
     "vulkan-validation-layers"
     "vulkan-tools"
     "vulkan-tools-lunarg"
+    "vulkan-profiles"
     "vulkan-extension-layer"
     "vulkan-utility-libraries"
     "vulkan-volk"
diff --git a/pkgs/by-name/vu/vulkan-profiles/package.nix b/pkgs/by-name/vu/vulkan-profiles/package.nix
new file mode 100644
index 000000000000..eff16ec7404a
--- /dev/null
+++ b/pkgs/by-name/vu/vulkan-profiles/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3,
+  vulkan-headers,
+  vulkan-utility-libraries,
+  valijson,
+  jsoncpp,
+  gtest,
+  vulkan-loader,
+  vulkan-tools,
+  mesa,
+  runCommand,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vulkan-profiles";
+  version = "1.4.357.0";
+
+  src = fetchFromGitHub {
+    owner = "KhronosGroup";
+    repo = "Vulkan-Profiles";
+    tag = "vulkan-sdk-${finalAttrs.version}";
+    hash = "sha256-980RALIOpGw4JwkgcFni+zqlfLENGeKkmLr8cQkxAO4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    (python3.withPackages (
+      ps: with ps; [
+        jsonschema
+        pyinstaller
+        pyparsing
+      ]
+    ))
+  ];
+
+  buildInputs = [
+    vulkan-headers
+    vulkan-utility-libraries
+    valijson
+    # Upstream links against the static jsoncpp_static target, which nixpkgs
+    # only builds when explicitly requested.
+    (jsoncpp.override { enableStatic = true; })
+    gtest
+    vulkan-loader
+  ];
+
+  strictDeps = true;
+
+  cmakeFlags = [
+    "-DUPDATE_DEPS=OFF"
+    "-DBUILD_TESTS=ON"
+    "-DVULKAN_HEADERS_INSTALL_DIR=${vulkan-headers}"
+  ];
+
+  nativeCheckInputs = [ mesa ];
+
+  doCheck = true;
+
+  # Tests create real VkInstance/VkDevice objects; point loader at Lavapipe
+  # (CPU software rasterizer) since the sandbox has no GPU/ICD.
+  preCheck = ''
+    export VK_ICD_FILENAMES="${mesa}/share/vulkan/icd.d/lvp_icd.${stdenv.hostPlatform.parsed.cpu.name}.json"
+    export LD_LIBRARY_PATH="${
+      lib.makeLibraryPath [ vulkan-loader ]
+    }''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
+  '';
+
+  postInstall = ''
+    substituteInPlace $out/share/vulkan/explicit_layer.d/VkLayer_khronos_profiles.json \
+      --replace-fail '"library_path": "libVkLayer_khronos_profiles.so"' \
+                      '"library_path": "${placeholder "out"}/lib/libVkLayer_khronos_profiles.so"'
+  '';
+
+  passthru = {
+    tests.layer-loads =
+      runCommand "vulkan-profiles-layer-loads" { nativeBuildInputs = [ vulkan-tools ]; }
+        ''
+          export VK_ICD_FILENAMES="${mesa}/share/vulkan/icd.d/lvp_icd.${stdenv.hostPlatform.parsed.cpu.name}.json"
+          export VK_LAYER_PATH="${finalAttrs.finalPackage}/share/vulkan/explicit_layer.d"
+          vulkaninfo > vulkaninfo.log 2>&1 || { cat vulkaninfo.log; exit 1; }
+          grep -q "VK_LAYER_KHRONOS_profiles (Khronos Profiles layer)" vulkaninfo.log || {
+            echo "layer did not load:"; cat vulkaninfo.log; exit 1;
+          }
+          touch $out
+        '';
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Khronos toolset for building portable Vulkan applications using Vulkan Profiles";
+    homepage = "https://github.com/KhronosGroup/Vulkan-Profiles";
+    license = with lib.licenses; [
+      asl20
+      cc-by-40
+    ];
+    # doCheck and passthru.tests.layer-loads assume Mesa's Lavapipe (lvp) ICD,
+    # which only exists on Linux; Darwin's `mesa` builds "kosmickrisp" instead.
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.xdan7 ];
+  };
+})
