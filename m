From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pkgconf-lite: init at 3.0.8
Date: Sun, 27 Sep 2026 00:28:50 +0000
Message-ID: <567296.patch.c46de5ff3343@nixpkgs.nixlore.dev>
In-Reply-To: <567296@nixpkgs.nixlore.dev>
References: <567296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567296/commits/c46de5ff3343a8b9ef936f3fcbc8f3233068114c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgconf-lite provides reduced functionality only equivalent to that of
the original pkg-config in a single binary built with make, allowing for
usage in early bootstrap.
---
 pkgs/by-name/pk/pkgconf-lite/package.nix | 30 ++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/pk/pkgconf-lite/package.nix

diff --git a/pkgs/by-name/pk/pkgconf-lite/package.nix b/pkgs/by-name/pk/pkgconf-lite/package.nix
new file mode 100644
index 000000000000..d76207f4191c
--- /dev/null
+++ b/pkgs/by-name/pk/pkgconf-lite/package.nix
@@ -0,0 +1,30 @@
+{ stdenv, libpkgconf }:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pkgconf-lite";
+  inherit (libpkgconf) version src;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  makefile = "Makefile.lite";
+
+  makeFlags = [
+    "SYSTEM_LIBDIR=/no-system-libdir"
+    "SYSTEM_INCLUDEDIR=/no-system-includedir"
+    "PKG_DEFAULT_PATH=/no-pkg-default-path"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 pkg.m4 $out/share/aclocal/pkg.m4
+    install -Dm755 pkgconf-lite $out/bin/pkgconf
+    ln -s pkgconf $out/bin/pkg-config
+    runHook postInstall
+  '';
+
+  meta = libpkgconf.meta // {
+    description = libpkgconf.meta.description + " (for early bootstrap)";
+    outputsToInstall = [ "out" ];
+  };
+})
