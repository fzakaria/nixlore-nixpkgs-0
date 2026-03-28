From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbase91: init at 0.3.3
Date: Sat, 28 Mar 2026 22:46:18 +0000
Message-ID: <504524.patch.39e2043f5112@nixpkgs.nixlore.dev>
In-Reply-To: <504524@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524/commits/39e2043f5112e1d82ec43441986680c7f513fb77
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/douzebis/base91

The C library of base91-rs: Henke's basE91 API (struct basE91 and the
five basE91_* functions), binary compatible with basE91 0.6.0, and a
one-shot API for both formats, Henke's and the SIMD variant.  It takes
base91's source and vendored crates (inherit version, src and cargoDeps),
so updating base91 updates it.  Outputs out (libbase91.so.0, .a) and dev
(base91.h, base91.pc); passthru.tests: pkg-config, a C program linked
dynamically and statically, and Henke's own command-line tool built
against the library, which must write exactly what base91 writes.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libbase91/package.nix | 125 ++++++++++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/li/libbase91/package.nix

diff --git a/pkgs/by-name/li/libbase91/package.nix b/pkgs/by-name/li/libbase91/package.nix
new file mode 100644
index 000000000000..9ea9676c3001
--- /dev/null
+++ b/pkgs/by-name/li/libbase91/package.nix
@@ -0,0 +1,125 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  base91,
+  fixDarwinDylibNames,
+
+  # passthru
+  pkg-config,
+  runCommandCC,
+  testers,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "libbase91";
+  __structuredAttrs = true;
+  # The same source and vendored crates as the base91 command-line tool:
+  # updating base91 updates both.
+  inherit (base91) version src cargoDeps;
+
+  cargoRoot = "rust";
+  buildAndTestSubdir = "rust/base91-capi";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
+
+  postInstall = ''
+    # The shared library under its SONAME, and the linker's name for it.
+    if [ -e $out/lib/libbase91.so ]; then
+      mv $out/lib/libbase91.so $out/lib/libbase91.so.0
+      ln -s libbase91.so.0 $out/lib/libbase91.so
+    fi
+    install -Dm644 rust/base91-capi/include/base91.h -t $dev/include
+    mkdir -p $dev/lib/pkgconfig
+    substitute rust/base91-capi/base91.pc.in $dev/lib/pkgconfig/base91.pc \
+      --subst-var-by prefix $out \
+      --subst-var-by includedir $dev/include \
+      --subst-var-by libdir $out/lib \
+      --subst-var-by version ${finalAttrs.version} \
+      --subst-var-by libs_private ${lib.escapeShellArg finalAttrs.libsPrivate}
+  '';
+
+  # The system libraries libbase91.a needs (`rustc --print
+  # native-static-libs`), for `pkg-config --static`.
+  libsPrivate =
+    if stdenv.hostPlatform.isDarwin then
+      "-lSystem -lc -lm"
+    else
+      "-lgcc_s -lutil -lrt -lpthread -lm -ldl -lc";
+
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+
+    # Every function, from C, through pkg-config.
+    c-api =
+      runCommandCC "libbase91-c-api"
+        {
+          nativeBuildInputs = [ pkg-config ];
+          buildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          src=${finalAttrs.src}/rust/base91-capi/tests/c/api.c
+          $CC -Wall -Wextra -Werror -std=c99 $src \
+            $(pkg-config --cflags --libs base91) -o api
+          ./api
+          # The static library, with pkg-config's Libs.private.
+          static=${lib.getLib finalAttrs.finalPackage}/lib/libbase91.a
+          $CC -Wall -Wextra -Werror -std=c99 $src $(pkg-config --cflags base91) \
+            $(pkg-config --static --libs base91 | sed "s|-lbase91|$static|") -o api-static
+          ./api-static
+          touch $out
+        '';
+
+    # Henke's basE91 0.6.0 command-line tool, built against this library,
+    # writes exactly what the base91 command writes; small buffers (-m)
+    # overlap its input and output, as it does.
+    henke-compat =
+      runCommandCC "libbase91-henke-compat"
+        {
+          nativeBuildInputs = [
+            pkg-config
+            base91
+          ];
+          buildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          cp ${finalAttrs.src}/rust/base91-testkit/reference/basE91-0.6.0/cli.c .
+          $CC -O2 cli.c $(pkg-config --cflags --libs base91) -o henke
+          data=${finalAttrs.src}/rust/base91/tests/fixtures/bit0.dat
+          for args in "" "-w 0" "-w 40" "-m 64" "-m 1K"; do
+            ./henke $args $data > henke.b91
+            base91 $args $data > base91.b91
+            cmp henke.b91 base91.b91
+            ./henke -d $args henke.b91 > henke.dat
+            cmp henke.dat $data
+          done
+          touch $out
+        '';
+  };
+
+  meta = {
+    description = "C library for base91 encoding, with Henke's basE91 API and a SIMD variant";
+    longDescription = ''
+      libbase91 is the C library of base91-rs. It offers Henke's basE91 API,
+      binary compatible with his library (a program built against basE91
+      0.6.0 runs unchanged with this one), and a one-shot API for both
+      formats: Henke's, and a fixed-width variant that SSE4.1, AVX2 and
+      NEON encode and decode at several GiB/s.
+    '';
+    homepage = "https://github.com/douzebis/base91";
+    changelog = "https://github.com/douzebis/base91/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    # The library is MIT; its header declares Henke's basE91 API.
+    license = with lib.licenses; [
+      mit
+      bsd3
+    ];
+    maintainers = with lib.maintainers; [ douzebis ];
+    pkgConfigModules = [ "base91" ];
+    platforms = lib.platforms.unix;
+  };
+})
