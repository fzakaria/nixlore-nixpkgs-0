From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rapids-cmake: init at 26.08.00
Date: Fri, 09 Oct 2026 02:31:49 +0000
Message-ID: <571958.patch.6aa6b9655367@nixpkgs.nixlore.dev>
In-Reply-To: <571958@nixpkgs.nixlore.dev>
References: <571958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571958/commits/6aa6b9655367c6db8b9845932f4ea510fabee82f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ra/rapids-cmake/package.nix   | 55 ++++++++++++++++++++++
 pkgs/by-name/ra/rapids-cmake/setup-hook.sh |  8 ++++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ra/rapids-cmake/package.nix
 create mode 100644 pkgs/by-name/ra/rapids-cmake/setup-hook.sh

diff --git a/pkgs/by-name/ra/rapids-cmake/package.nix b/pkgs/by-name/ra/rapids-cmake/package.nix
new file mode 100644
index 000000000000..ea7ae6a9892c
--- /dev/null
+++ b/pkgs/by-name/ra/rapids-cmake/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  cpm-cmake,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "rapids-cmake";
+  version = "26.08.00";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rapidsai";
+    repo = "rapids-cmake";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bkdeEr7nXL59WTv5x6EsHENuFft41mC4hD3Ke73NVjA=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  # these modules find each other relative to `rapids-cmake/`, so preserve
+  # the layout from src
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out/share/rapids-cmake \
+      CMakeLists.txt \
+      RAPIDS.cmake \
+      init.cmake \
+      RAPIDS_BRANCH \
+      VERSION
+    cp -r rapids-cmake $out/share/rapids-cmake/rapids-cmake
+
+    install -Dm644 -t $out/share/doc/rapids-cmake README.md CHANGELOG.md
+
+    runHook postInstall
+  '';
+
+  setupHook = ./setup-hook.sh;
+  env.cpm = cpm-cmake;
+
+  meta = {
+    description = "CMake modules shared across RAPIDS projects";
+    homepage = "https://github.com/rapidsai/rapids-cmake";
+    changelog = "https://github.com/rapidsai/rapids-cmake/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    teams = [ lib.teams.cuda ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ra/rapids-cmake/setup-hook.sh b/pkgs/by-name/ra/rapids-cmake/setup-hook.sh
new file mode 100644
index 000000000000..b9c1b37be8ad
--- /dev/null
+++ b/pkgs/by-name/ra/rapids-cmake/setup-hook.sh
@@ -0,0 +1,8 @@
+rapidsCmakeOfflineHook() {
+    appendToVar cmakeFlags \
+        "-DFETCHCONTENT_SOURCE_DIR_RAPIDS-CMAKE=@out@/share/rapids-cmake" \
+        "-DFETCHCONTENT_FULLY_DISCONNECTED=ON" \
+        "-DCPM_DOWNLOAD_LOCATION=@cpm@/share/cpm/CPM.cmake" \
+        "-DCPM_USE_LOCAL_PACKAGES=ON"
+}
+postHooks+=(rapidsCmakeOfflineHook)
