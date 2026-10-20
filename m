From: "Elliot" <hack00mind@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goldfish: init at 18.11.51
Date: Tue, 20 Oct 2026 03:27:40 +0000
Message-ID: <576213.patch.f1c47895e42f@nixpkgs.nixlore.dev>
In-Reply-To: <576213@nixpkgs.nixlore.dev>
References: <576213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576213/commits/f1c47895e42f823cef7c5399df3b864131dc2c77
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Command Code 0.1.57 (DeepSeek V4.1 Flash)

Apply suggestion from @sheeeng

Co-authored-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/go/goldfish/package.nix | 183 +++++++++++++++++++++++++++
 1 file changed, 183 insertions(+)
 create mode 100644 pkgs/by-name/go/goldfish/package.nix

diff --git a/pkgs/by-name/go/goldfish/package.nix b/pkgs/by-name/go/goldfish/package.nix
new file mode 100644
index 000000000000..07ec42194175
--- /dev/null
+++ b/pkgs/by-name/go/goldfish/package.nix
@@ -0,0 +1,183 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  curl,
+  tbox,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "goldfish";
+  version = "18.11.51";
+
+  src = fetchFromGitHub {
+    owner = "MoganLab";
+    repo = "goldfish";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CEvpgjEsRNVFI/Szgh8SCqzsoC+YvUWdm8c6xf8UYfw=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    curl
+    tbox
+  ];
+
+  # Upstream builds with xmake, which fetches its dependencies from the network
+  # at configure time. Compile against the packaged tbox and curl, and build the
+  # vendored cpr sources directly.
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-O2"
+    "-DWITH_WARNINGS"
+    "-DWITH_R7RS=1"
+    "-DWITH_SYSTEM_EXTRAS=0"
+    "-DHAVE_OVERFLOW_CHECKS=0"
+  ];
+
+  preBuild = ''
+    mkdir -p cpr_build/include/cpr
+
+    cp -r 3rdparty/cpr/cpr cpr_build/include/
+    cp -r 3rdparty/cpr/include/cpr/. cpr_build/include/cpr/
+    cp 3rdparty/argh/argh.h cpr_build/include/
+
+    # cpr normally generates its version header during the CMake configure step.
+    sed \
+      -e 's|''${cpr_VERSION}|1.11.1|' \
+      -e 's|''${cpr_VERSION_MAJOR}|1|' \
+      -e 's|''${cpr_VERSION_MINOR}|11|' \
+      -e 's|''${cpr_VERSION_PATCH}|1|' \
+      -e 's|''${cpr_VERSION_NUM}|0x010b01|' \
+      3rdparty/cpr/cmake/cprver.h.in > cpr_build/include/cpr/cprver.h
+
+    # cpr requires C++17 and uses <filesystem>.
+    for f in 3rdparty/cpr/cpr/*.cpp; do
+      $CXX $CXXFLAGS -std=c++17 -I cpr_build/include -DCPR_ENABLE_SSL -c "$f" \
+        -o "cpr_build/$(basename "$f" .cpp).o"
+    done
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    for f in src/s7*.c; do
+      echo "compiling $f"
+      $CC $CFLAGS -std=c11 -c "$f" -o "''${f%.c}.o"
+    done
+
+    for f in src/*.cpp; do
+      # goldfish_repl.cpp is a standalone REPL target for the web build and is
+      # not part of the gf binary.
+      if [ "$f" = src/goldfish_repl.cpp ]; then
+        continue
+      fi
+      echo "compiling $f"
+      $CXX $CXXFLAGS -std=c++17 -DGOLDFISH_ENABLE_HTTP -I cpr_build/include -c "$f" -o "''${f%.cpp}.o"
+    done
+
+    $CXX -o bin/gf src/*.o cpr_build/*.o -ltbox -lcurl -lpthread -lm
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 bin/gf $out/bin/gf
+
+    # The interpreter locates its Scheme standard library in share/goldfish,
+    # relative to its own location.
+    mkdir -p $out/share/goldfish
+    cp -r goldfish/scheme goldfish/srfi goldfish/liii goldfish/hint -t $out/share/goldfish/
+    cp gfproject.json node-rules.json -t $out/share/goldfish/
+    cp -r tools -t $out/share/goldfish/
+
+    runHook postInstall
+  '';
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    # These tests spawn /bin/* or inspect /etc, which are unavailable in the
+    # Nix sandbox.
+    rm -rf \
+      tests/liii/path \
+      tests/liii/path-test.scm \
+      tests/liii/subprocess \
+      tests/liii/subprocess-test.scm
+
+    if [[ "$(uname -s)" == Linux ]]; then
+      # The build sandbox has no /root, so the Linux-only checks that expect it
+      # to exist (or to raise a permission error) cannot pass here.
+      sed -i '/^(when (and (os-linux?)/,/^) ;when$/d' \
+        tests/scheme/boot-test.scm tests/liii/os/access-test.scm
+
+      # glibc computes complex sin/cos with a slightly different last digit than
+      # Darwin's libm, so the exact comparisons fail on Linux.
+      sed -i '/^(when (not (os-windows?))/,/^) ;when$/d' \
+        tests/scheme/inexact/sin-test.scm tests/scheme/inexact/cos-test.scm
+
+      # The sandbox has no /usr, so listing it cannot be tested here.
+      sed -i '/^(when (not (os-windows?))/,/^) ;when$/d' \
+        tests/liii/os/listdir-test.scm
+
+      # os-temp-dir returns $TMPDIR, which Nix sets to the build directory
+      # rather than /tmp.
+      sed -i '/^(when (os-linux?)/,/^) ;when$/d' \
+        tests/liii/os/os-temp-dir-test.scm
+    fi
+
+    ./bin/gf test tests/scheme
+    ./bin/gf test tests/srfi
+    ./bin/gf test tests/liii
+
+    runHook postCheck
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # Run outside the source tree so the local gfproject.json is not picked up
+    # in addition to the installed one.
+    cd "$TMPDIR"
+
+    $out/bin/gf --version
+    $out/bin/gf version | grep -F 'Goldfish Scheme ${finalAttrs.version}'
+
+    # Check that the interpreter works and that the Scheme standard library is
+    # found at its installed location, including the HTTP library, which is the
+    # only part linking against libcurl.
+    $out/bin/gf eval '(+ 1 2)' | grep -xF '3'
+    $out/bin/gf eval '(begin (import (liii http)) (procedure? http-get))' | grep -xF '#t'
+
+    # The REPL is implemented in Scheme and shipped as one of the tools.
+    test -f $out/share/goldfish/tools/repl/liii/goldrepl.scm
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Scheme interpreter with a Python-like standard library";
+    longDescription = ''
+      Goldfish Scheme is an R7RS-small compatible Scheme interpreter built on
+      top of the S7 Scheme engine. It ships a Python-like standard library,
+      including modules for JSON, HTTP, subprocesses, hashing and Go-style
+      concurrency, together with an interactive REPL.
+    '';
+    changelog = "https://github.com/MoganLab/goldfish/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/MoganLab/goldfish";
+    license = lib.licenses.asl20;
+    mainProgram = "gf";
+    maintainers = with lib.maintainers; [ elliot ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
