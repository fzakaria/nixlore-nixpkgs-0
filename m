From: "Peter Collingbourne" <peter@pcc.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perf: fix cross compilation
Date: Wed, 13 May 2026 10:37:48 +0000
Message-ID: <519745.patch.8a298d23ac9c@nixpkgs.nixlore.dev>
In-Reply-To: <519745@nixpkgs.nixlore.dev>
References: <519745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519745/commits/8a298d23ac9cfe7d958d5e5391f9d8945f66434e
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perf's build system has some logic that tries to run python-config on the
build machine and modify its output to be correct for the host, which
doesn't work with Nix, so the binaries end up being linked against the
build machine's libpython. Fix it by patching Makefile.config to use
pkg-config instead.

libbpf creates a "bootstrap" library for the build machine that links
against libelf, zlib and openssl, which requires these packages to be
added to nativeBuildInputs. Somehow the build succeeds in the sandbox,
but not under `nix develop`.

babeltrace depends on glib whose build is broken when cross compiling
(at least when cross compiling for a different libc), so disable it when
cross compiling.

With all of that, this succeeds on an aarch64 build machine:
```
nix build .#pkgsCross.aarch64-multiplatform-musl.perf
```
---
 pkgs/by-name/pe/perf/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/perf/package.nix b/pkgs/by-name/pe/perf/package.nix
index 2bd4953a7231..9ea669fda6c6 100644
--- a/pkgs/by-name/pe/perf/package.nix
+++ b/pkgs/by-name/pe/perf/package.nix
@@ -27,6 +27,7 @@
   systemtap-unwrapped,
   numactl,
   zlib,
+  withBabeltrace ? stdenv.buildPlatform == stdenv.hostPlatform,
   babeltrace,
   withGtk ? false,
   gtk2,
@@ -77,6 +78,12 @@ stdenv.mkDerivation {
       --replace "/usr/share/d3-flame-graph/d3-flamegraph-base.html" \
       "${d3-flame-graph-templates}/share/d3-flame-graph/d3-flamegraph-base.html"
 
+    # Replace python-config calls with pkg-config calls.
+    substituteInPlace Makefile.config \
+      --replace-fail '$(shell $(PYTHON_CONFIG_SQ) --includes 2>/dev/null)' '$(shell ${stdenv.cc.targetPrefix}pkg-config --cflags python3-embed)' \
+      --replace-fail '$(shell $(PYTHON_CONFIG_SQ) $(PYTHON_CONFIG_LDFLAGS) 2>/dev/null)' '$(shell ${stdenv.cc.targetPrefix}pkg-config --libs python3-embed)' \
+      --replace-fail '$(subst $(PYTHON_NATIVE),$(shell $(CC) -dumpmachine),$(PYTHON_EMBED_LDOPTS))' '$(shell ${stdenv.cc.targetPrefix}pkg-config --libs python3-embed)'
+
     patchShebangs pmu-events/jevents.py
   '';
 
@@ -108,7 +115,11 @@ stdenv.mkDerivation {
     makeWrapper
     pkg-config
     python3
-  ];
+    elfutils
+    zlib
+    openssl
+  ]
+  ++ lib.optional withZstd zstd;
 
   buildInputs = [
     elfutils
@@ -119,11 +130,11 @@ stdenv.mkDerivation {
     zlib
     openssl
     numactl
-    babeltrace
     libopcodes
     libpfm
   ]
   ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform systemtap-unwrapped) systemtap-unwrapped
+  ++ lib.optional withBabeltrace babeltrace
   ++ lib.optional withGtk gtk2
   ++ lib.optional withZstd zstd
   ++ lib.optional withLibcap libcap
