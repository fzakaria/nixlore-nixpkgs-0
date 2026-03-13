From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] triangle: init at 1.6
Date: Fri, 13 Mar 2026 14:24:59 +0000
Message-ID: <499569.patch.7b2925d1013d@nixpkgs.nixlore.dev>
In-Reply-To: <499569@nixpkgs.nixlore.dev>
References: <499569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499569/commits/7b2925d1013d551acb15d31dff514cc3668a2a11
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/triangle/package.nix          | 81 +++++++++++++++++++
 .../tr/triangle/showme.c-font-patch.patch     | 18 +++++
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/tr/triangle/package.nix
 create mode 100644 pkgs/by-name/tr/triangle/showme.c-font-patch.patch

diff --git a/pkgs/by-name/tr/triangle/package.nix b/pkgs/by-name/tr/triangle/package.nix
new file mode 100644
index 000000000000..fff55708ca2a
--- /dev/null
+++ b/pkgs/by-name/tr/triangle/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  pkg-config,
+
+  # Depencies
+  libx11,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "triangle";
+  version = "1.6";
+
+  src = fetchzip {
+    url = "http://www.netlib.org/voronoi/${finalAttrs.pname}.zip";
+    sha256 = "sha256-alRqdXDt+vphEU/rSTOz8iS+ixp25rlx5xKL75tWuW4=";
+    stripRoot = false;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = lib.optional stdenv.hostPlatform.isLinux pkg-config;
+  buildInputs = lib.optional stdenv.hostPlatform.isLinux libx11;
+
+  patches = lib.optional stdenv.hostPlatform.isLinux ./showme.c-font-patch.patch;
+
+  # Old K&R-style function declarations
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "CSWITCHES=-O2 -std=gnu17 ${lib.optionalString stdenv.hostPlatform.isLinux " -DLINUX -I${libx11.dev}/include -L${lib.getLib libx11}/lib"}"
+  ];
+
+  buildFlags = [
+    "triangle"
+    "trilibrary"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux "showme";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp triangle $out/bin
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      cp showme $out/bin
+    ''}
+
+    mkdir -p $dev/include $dev/lib
+    cp triangle.o $dev/lib
+    cp $src/triangle.h $dev/include
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/triangle -h
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      $out/bin/showme -h
+    ''}
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    homepage = "https://www.cs.cmu.edu/~quake/triangle.html";
+    license = lib.licenses.free;
+    maintainers = with lib.maintainers; [ WiredMic ];
+    description = "A Two-Dimensional Quality Mesh Generator and Delaunay Triangulator.";
+    mainProgram = "triangle";
+  };
+})
diff --git a/pkgs/by-name/tr/triangle/showme.c-font-patch.patch b/pkgs/by-name/tr/triangle/showme.c-font-patch.patch
new file mode 100644
index 000000000000..608dd512542a
--- /dev/null
+++ b/pkgs/by-name/tr/triangle/showme.c-font-patch.patch
@@ -0,0 +1,18 @@
+diff --git a/showme.c b/showme.c
+index c0294cb..cac3da8 100644
+--- a/showme.c
++++ b/showme.c
+@@ -2272,6 +2272,13 @@ char **argv;
+     showme_foreground = white;
+   }
+   font = XLoadQueryFont(display, "9x15");
++  if (font == NULL) {
++    font = XLoadQueryFont(display, "fixed");
++  }
++  if (font == NULL) {
++    printf("Error: Cannot load font.\n");
++    exit(1);
++  }
+   fontvalues.background = black;
+   fontvalues.font = font->fid;
+   fontvalues.fill_style = FillSolid;
