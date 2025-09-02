From: "MiyakoMeow" <110924386+MiyakoMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jportaudio: init at 0-unstable-2026-02-13
Date: Tue, 02 Sep 2025 18:41:20 +0000
Message-ID: <439674.patch.1473e44d5c61@nixpkgs.nixlore.dev>
In-Reply-To: <439674@nixpkgs.nixlore.dev>
References: <439674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439674/commits/1473e44d5c619d2a26e5f3c030890e8188015d06
X-GitHub-Login: brightmeows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jportaudio/package.nix | 91 ++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/jp/jportaudio/package.nix

diff --git a/pkgs/by-name/jp/jportaudio/package.nix b/pkgs/by-name/jp/jportaudio/package.nix
new file mode 100644
index 000000000000..d1c9ae3a5755
--- /dev/null
+++ b/pkgs/by-name/jp/jportaudio/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  pkgs,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jportaudio";
+  version = "0-unstable-2026-02-13";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "philburk";
+    repo = "portaudio-java";
+    rev = "d185a5322ecbe8bd209e14e7341fb73d0c7d2cc3";
+    hash = "sha256-XG1bJm0hDSF4cE2OvQ5bvN8pmaKwIl9zDlsRCnTXnLc=";
+  };
+
+  nativeBuildInputs = with pkgs; [
+    cmake
+    # Prefer Ninja-backed CMake builds if available
+    # (falls back to Makefiles when ninja is absent)
+    # Add ninja to leverage standard CMake hooks without manual make calls
+    ninja
+    gradle
+    jdk
+  ];
+  buildInputs = with pkgs; [ portaudio ];
+
+  env = {
+    JAVA_HOME = pkgs.jdk.home;
+    GRADLE_HOME = pkgs.gradle;
+  };
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  # Use standard CMake phases; run Gradle after native build via postBuild hook
+  postBuild = ''
+    : "${"cmakeBuildDir:=build"}"
+    nativeLibDir="$PWD/native-libs"
+    mkdir -p "$nativeLibDir"
+    # Collect built native libraries from CMake build directory only
+    if [ -d "$cmakeBuildDir" ]; then
+      find "$cmakeBuildDir" -type f -name '*.so' -exec cp -v -n {} "$nativeLibDir/" \;
+    fi
+
+    export GRADLE_USER_HOME="$(mktemp -d)"
+    # Run Gradle from source root
+    sourceRoot="$NIX_BUILD_TOP/source"
+    ( cd "$sourceRoot" && gradle --no-daemon -Djava.library.path="$nativeLibDir" assemble )
+  '';
+
+  # After CMake install, place built JARs into $out
+  postInstall = ''
+    : "${"cmakeBuildDir:=build"}"
+    sourceRoot="$NIX_BUILD_TOP/source"
+    mkdir -p "$out/share/java"
+    if ls "$sourceRoot"/build/libs/*.jar >/dev/null 2>&1; then
+      cp "$sourceRoot"/build/libs/*.jar "$out/share/java/"
+    fi
+
+    # Ensure unversioned symlink exists if only versioned lib was installed by CMake
+    if [ ! -e "$out/lib/libjportaudio.so" ]; then
+      candidate=$(ls "$out"/lib/libjportaudio*.so* 2>/dev/null | sort -V | tail -n1 || true)
+      ln -s "$(basename "$candidate")" "$out/lib/libjportaudio.so"
+    fi
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version=branch"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Java wrapper for PortAudio audio library";
+    homepage = "https://github.com/philburk/portaudio-java";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      MiyakoMeow
+      ungeskriptet
+    ];
+  };
+})
