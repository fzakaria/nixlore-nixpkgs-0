From: "Jared Biel" <jbiel@bushelpowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libddwaf: init at 2.0.1
Date: Wed, 23 Sep 2026 21:53:01 +0000
Message-ID: <566330.patch.aa45c50b3202@nixpkgs.nixlore.dev>
In-Reply-To: <566330@nixpkgs.nixlore.dev>
References: <566330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566330/commits/aa45c50b320230a383ca10eccfd0f82631146de3
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/li/libddwaf/package.nix | 76 ++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/li/libddwaf/package.nix

diff --git a/pkgs/by-name/li/libddwaf/package.nix b/pkgs/by-name/li/libddwaf/package.nix
new file mode 100644
index 000000000000..1d9a07e55aeb
--- /dev/null
+++ b/pkgs/by-name/li/libddwaf/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  rapidjson,
+  runCommand,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libddwaf";
+  version = "2.0.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "DataDog";
+    repo = "libddwaf";
+    tag = finalAttrs.version;
+    hash = "sha256-qFQN949O1X+Di4eVniPc3pIGPTt0lXTklNON2ty5XCo=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ rapidjson ];
+  strictDeps = true;
+
+  # Upstream downloads its dependencies using ExternalProject_Add.
+  postPatch = ''
+    cat > third_party/CMakeLists.txt <<EOF
+    add_library(lib_rapidjson INTERFACE IMPORTED GLOBAL)
+    target_include_directories(lib_rapidjson INTERFACE ${lib.getDev rapidjson}/include)
+    target_compile_definitions(lib_rapidjson INTERFACE RAPIDJSON_HAS_STDSTRING=1)
+    EOF
+    substituteInPlace cmake/shared.cmake --replace-fail '-static-libstdc++' '-lstdc++'
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "LIBDDWAF_TESTING" false)
+    (lib.cmakeBool "LIBDDWAF_BUILD_STATIC" false)
+    (lib.cmakeFeature "GIT_COMMIT" finalAttrs.src.rev)
+  ];
+
+  passthru.tests.link =
+    runCommand "libddwaf-link-test"
+      {
+        nativeBuildInputs = [ stdenv.cc ];
+        buildInputs = [ finalAttrs.finalPackage ];
+      }
+      ''
+        cat > test.c <<'EOF'
+        #include <ddwaf.h>
+        #include <stdio.h>
+        #include <string.h>
+
+        int main(void) {
+          const char *version = ddwaf_get_version();
+          puts(version);
+          return strcmp(version, "${finalAttrs.version}") != 0;
+        }
+        EOF
+        $CC test.c -lddwaf -o test
+        ./test
+        touch "$out"
+      '';
+
+  meta = {
+    description = "Datadog web application firewall library";
+    homepage = "https://github.com/DataDog/libddwaf";
+    license = with lib.licenses; [
+      asl20
+      bsd3
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = [ lib.maintainers.jbiel ];
+  };
+})
