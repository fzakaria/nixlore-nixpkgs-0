From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] grayjay-justcef: init at 1
Date: Thu, 24 Sep 2026 18:55:59 +0000
Message-ID: <566601.patch.266ce4a0066d@nixpkgs.nixlore.dev>
In-Reply-To: <566601@nixpkgs.nixlore.dev>
References: <566601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566601/commits/266ce4a0066d99f4d468a827a4e71cdaf78beffe
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-skip-clang-format-download.patch     | 31 +++++++++
 pkgs/by-name/gr/grayjay-justcef/package.nix   | 67 +++++++++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/gr/grayjay-justcef/0001-skip-clang-format-download.patch
 create mode 100644 pkgs/by-name/gr/grayjay-justcef/package.nix

diff --git a/pkgs/by-name/gr/grayjay-justcef/0001-skip-clang-format-download.patch b/pkgs/by-name/gr/grayjay-justcef/0001-skip-clang-format-download.patch
new file mode 100644
index 000000000000..b2e7aa9c5980
--- /dev/null
+++ b/pkgs/by-name/gr/grayjay-justcef/0001-skip-clang-format-download.patch
@@ -0,0 +1,31 @@
+diff --git a/native/CMakeLists.txt b/native/CMakeLists.txt
+--- a/native/CMakeLists.txt
++++ b/native/CMakeLists.txt
+@@ -136,24 +136,7 @@ elseif(OS_LINUX)
+   set(GS_OUTPATH "linux64/clang-format")
+ endif()
+
+-message(STATUS "Downloading clang-format from Google Storage...")
+-message(STATUS "Working directory ${CMAKE_CURRENT_SOURCE_DIR}")
+-message(STATUS "${PYTHON_EXECUTABLE} tools/buildtools/download_from_google_storage.py --no_resume --platform=${GS_PLATFORM} --no_auth --bucket chromium-clang-format -s tools/buildtools/${GS_HASHPATH} -o tools/buildtools/${GS_OUTPATH}")
+-execute_process(
+-  COMMAND "${PYTHON_EXECUTABLE}"
+-          "tools/buildtools/download_from_google_storage.py"
+-          "--no_resume"
+-          "--platform=${GS_PLATFORM}"
+-          "--no_auth"
+-          "--bucket" "chromium-clang-format"
+-          "-s" "tools/buildtools/${GS_HASHPATH}"
+-          "-o" "tools/buildtools/${GS_OUTPATH}"
+-  WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
+-  RESULT_VARIABLE EXECUTE_RV
+-  )
+-if(NOT EXECUTE_RV STREQUAL "0")
+-  message(FATAL_ERROR "Execution failed with unexpected result: ${EXECUTE_RV}")
+-endif()
++message(STATUS "Skipping clang-format download (patched out for sandboxed builds with no network access - clang-format is dev formatting tooling, unrelated to the compiled dotcefnative output)")
+
+
+ #
+--
+2.55.0
diff --git a/pkgs/by-name/gr/grayjay-justcef/package.nix b/pkgs/by-name/gr/grayjay-justcef/package.nix
new file mode 100644
index 000000000000..9a124614fca8
--- /dev/null
+++ b/pkgs/by-name/gr/grayjay-justcef/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  llvmPackages_18,
+  fetchFromGitLab,
+  cmake,
+  python3,
+  cef-binary_141_0_10,
+  grayjay,
+  libx11,
+}:
+
+llvmPackages_18.stdenv.mkDerivation (finalAttrs: {
+  pname = "${grayjay.pname}-justcef";
+  version = "1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.futo.org";
+    owner = "videostreaming";
+    repo = "JustCef";
+    rev = "b1b5680ce42b4fd1c36070d28bbd6766ba2bae33";
+    # Will otherwise download tarball containing vendored LFS files (~6GB)
+    forceFetchGit = true;
+    hash = "sha256-kpKJQJPZI244zIynyagUj2kSZS8T4ftsJf3LgU8eCC8=";
+  };
+
+  patches = [ ./0001-skip-clang-format-download.patch ];
+
+  cefRootDir = "native/third_party/cef/${cef-binary_141_0_10.passthru.cefDistName}";
+
+  postPatch = ''
+    mkdir -p "$(dirname "$cefRootDir")"
+    cp -r --no-preserve=mode,ownership ${cef-binary_141_0_10} "$cefRootDir"
+    chmod -R u+w "$cefRootDir"
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  separateDebugInfo = true;
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+  buildInputs = [ libx11 ];
+
+  cmakeDir = "../native";
+
+  installPhase = ''
+    runHook preInstall
+
+    chmod +x Release/dotcefnative
+    ln -s dotcefnative Release/justcefnative
+    cp -r Release "$out"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "JustCef native CEF client (dotcefnative) used by Grayjay, built from source against pkgs.cef-binary";
+    homepage = "https://gitlab.futo.org/videostreaming/JustCef";
+    inherit (grayjay.meta) license maintainers;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
