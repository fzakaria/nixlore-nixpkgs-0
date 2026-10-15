From: "Jared Biel" <jbiel@bushelpowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libddwaf: init at 2.1.0
Date: Thu, 15 Oct 2026 17:42:21 +0000
Message-ID: <574535.patch.3b0dfbcd56c3@nixpkgs.nixlore.dev>
In-Reply-To: <574535@nixpkgs.nixlore.dev>
References: <574535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574535/commits/3b0dfbcd56c37c11ec0f5f9902bfbe190e9ef3a1
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/li/libddwaf/package.nix | 74 ++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/li/libddwaf/package.nix

diff --git a/pkgs/by-name/li/libddwaf/package.nix b/pkgs/by-name/li/libddwaf/package.nix
new file mode 100644
index 000000000000..7b09faa17b53
--- /dev/null
+++ b/pkgs/by-name/li/libddwaf/package.nix
@@ -0,0 +1,74 @@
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
+  version = "2.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "DataDog";
+    repo = "libddwaf";
+    tag = finalAttrs.version;
+    hash = "sha256-QS6nyd4cyKhZ3cL+5WOgqtBBYecxHqrUAZPBO00fy7M=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ rapidjson ];
+  strictDeps = true;
+
+  # Use the packaged RapidJSON instead of the vendored copy.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '"''${libddwaf_SOURCE_DIR}/src/vendor/rapidjson/include"' '"${lib.getDev rapidjson}/include"'
+    substituteInPlace cmake/shared.cmake --replace-fail '-static-libstdc++' '-lstdc++'
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "LIBDDWAF_TESTING" false)
+    (lib.cmakeBool "LIBDDWAF_BUILD_STATIC" false)
+    # Upstream uses this value as a hexadecimal ELF build ID.
+    (lib.cmakeFeature "GIT_COMMIT" (builtins.hashString "sha1" finalAttrs.src.outputHash))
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
