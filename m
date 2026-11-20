From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cairo: enable structuredAttrs, use literal package name in url, remove let
Date: Fri, 20 Nov 2026 12:57:11 +0000
Message-ID: <590846.patch.ab07b34e0a31@nixpkgs.nixlore.dev>
In-Reply-To: <590846@nixpkgs.nixlore.dev>
References: <590846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590846/commits/ab07b34e0a318adc8a77c3cb1b29d7a955fbc93b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With only 'version' remaining it seems unnecessary.

Huge diff because of nixfmt / whitespace.
---
 pkgs/by-name/ca/cairo/package.nix | 245 +++++++++++++++---------------
 1 file changed, 122 insertions(+), 123 deletions(-)

diff --git a/pkgs/by-name/ca/cairo/package.nix b/pkgs/by-name/ca/cairo/package.nix
index fb386ce70652..56e215fb4334 100644
--- a/pkgs/by-name/ca/cairo/package.nix
+++ b/pkgs/by-name/ca/cairo/package.nix
@@ -27,128 +27,127 @@
 let
   inherit (lib) optional optionals;
 in
-stdenv.mkDerivation (
-  finalAttrs:
-  let
-    inherit (finalAttrs) pname version;
-  in
-  {
-    pname = "cairo";
-    version = "1.18.6";
-
-    src = fetchurl {
-      url = "https://cairographics.org/${
-        if lib.mod (builtins.fromJSON (lib.versions.minor version)) 2 == 0 then "releases" else "snapshots"
-      }/${pname}-${version}.tar.xz";
-      hash = "sha256-HHZzCBdDN6dGlNoPPsBpwnFFIWOh70VAlkxQwwHxV9Q=";
-    };
-
-    outputs = [
-      "out"
-      "dev"
-      "devdoc"
-    ];
-    outputBin = "dev"; # very small
-    separateDebugInfo = true;
-
-    nativeBuildInputs = [
-      gtk-doc
-      meson
-      ninja
-      pkg-config
-      python3
-    ];
-
-    buildInputs = [
-      docbook_xsl
-      lzo
-    ];
-
-    propagatedBuildInputs = [
-      fontconfig
-      freetype
-      pixman
-      libpng
-      zlib
-    ]
-    ++ optionals x11Support [
-      libxext
-      libxrender
-    ]
-    ++ optionals xcbSupport [ libxcb ]
-    ++ optional gobjectSupport glib; # TODO: maybe liblzo but what would it be for here?
-
-    strictDeps = true;
-
-    mesonFlags = [
-      "-Dgtk_doc=true"
-
-      # error: #error config.h must be included before this header
-      "-Dsymbol-lookup=disabled"
-
-      # Only used in tests, causes a dependency cycle
-      "-Dspectre=disabled"
-
-      (lib.mesonEnable "glib" gobjectSupport)
-      (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
-      (lib.mesonEnable "xlib" x11Support)
-      (lib.mesonEnable "xcb" xcbSupport)
-    ]
-    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-      "--cross-file=${builtins.toFile "cross-file.conf" ''
-        [properties]
-        ipc_rmid_deferred_release = ${
-          {
-            linux = "true";
-            freebsd = "true";
-          }
-          .${stdenv.hostPlatform.parsed.kernel.name} or "false"
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cairo";
+  version = "1.18.6";
+
+  src = fetchurl {
+    url = "https://cairographics.org/${
+      if lib.mod (builtins.fromJSON (lib.versions.minor finalAttrs.version)) 2 == 0 then
+        "releases"
+      else
+        "snapshots"
+    }/cairo-${finalAttrs.version}.tar.xz";
+    hash = "sha256-HHZzCBdDN6dGlNoPPsBpwnFFIWOh70VAlkxQwwHxV9Q=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
+  outputBin = "dev"; # very small
+  separateDebugInfo = true;
+
+  nativeBuildInputs = [
+    gtk-doc
+    meson
+    ninja
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    docbook_xsl
+    lzo
+  ];
+
+  propagatedBuildInputs = [
+    fontconfig
+    freetype
+    pixman
+    libpng
+    zlib
+  ]
+  ++ optionals x11Support [
+    libxext
+    libxrender
+  ]
+  ++ optionals xcbSupport [ libxcb ]
+  ++ optional gobjectSupport glib; # TODO: maybe liblzo but what would it be for here?
+
+  strictDeps = true;
+
+  mesonFlags = [
+    "-Dgtk_doc=true"
+
+    # error: #error config.h must be included before this header
+    "-Dsymbol-lookup=disabled"
+
+    # Only used in tests, causes a dependency cycle
+    "-Dspectre=disabled"
+
+    (lib.mesonEnable "glib" gobjectSupport)
+    (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
+    (lib.mesonEnable "xlib" x11Support)
+    (lib.mesonEnable "xcb" xcbSupport)
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "--cross-file=${builtins.toFile "cross-file.conf" ''
+      [properties]
+      ipc_rmid_deferred_release = ${
+        {
+          linux = "true";
+          freebsd = "true";
         }
-      ''}"
-    ];
-
-    preConfigure = ''
-      patchShebangs version.py
+        .${stdenv.hostPlatform.parsed.kernel.name} or "false"
+      }
+    ''}"
+  ];
+
+  preConfigure = ''
+    patchShebangs version.py
+  '';
+
+  enableParallelBuilding = true;
+
+  doCheck = false; # fails
+
+  postInstall = ''
+    # Work around broken `Requires.private' that prevents Freetype
+    # `-I' flags to be propagated.
+    sed -i "$out/lib/pkgconfig/cairo.pc" \
+        -es'|^Cflags:\(.*\)$|Cflags: \1 -I${freetype.dev}/include/freetype2 -I${freetype.dev}/include|g'
+  '';
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "2D graphics library with support for multiple output devices";
+    mainProgram = "cairo-trace";
+    longDescription = ''
+      Cairo is a 2D graphics library with support for multiple output
+      devices.  Currently supported output targets include the X
+      Window System, XCB, Quartz, Win32, image buffers, PostScript,
+      PDF, and SVG file output.
+
+      Cairo is designed to produce consistent output on all output
+      media while taking advantage of display hardware acceleration
+      when available (e.g., through the X Render Extension).
     '';
-
-    enableParallelBuilding = true;
-
-    doCheck = false; # fails
-
-    postInstall = ''
-      # Work around broken `Requires.private' that prevents Freetype
-      # `-I' flags to be propagated.
-      sed -i "$out/lib/pkgconfig/cairo.pc" \
-          -es'|^Cflags:\(.*\)$|Cflags: \1 -I${freetype.dev}/include/freetype2 -I${freetype.dev}/include|g'
-    '';
-
-    passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-    meta = {
-      description = "2D graphics library with support for multiple output devices";
-      mainProgram = "cairo-trace";
-      longDescription = ''
-        Cairo is a 2D graphics library with support for multiple output
-        devices.  Currently supported output targets include the X
-        Window System, XCB, Quartz, Win32, image buffers, PostScript,
-        PDF, and SVG file output.
-
-        Cairo is designed to produce consistent output on all output
-        media while taking advantage of display hardware acceleration
-        when available (e.g., through the X Render Extension).
-      '';
-      homepage = "http://cairographics.org/";
-      license = with lib.licenses; [
-        lgpl2Plus
-        mpl10
-      ];
-      pkgConfigModules = [
-        "cairo-pdf"
-        "cairo-ps"
-        "cairo-svg"
-      ]
-      ++ lib.optional gobjectSupport "cairo-gobject";
-      platforms = lib.platforms.all;
-    };
-  }
-)
+    homepage = "http://cairographics.org/";
+    license = with lib.licenses; [
+      lgpl2Plus
+      mpl10
+    ];
+    pkgConfigModules = [
+      "cairo-pdf"
+      "cairo-ps"
+      "cairo-svg"
+    ]
+    ++ lib.optional gobjectSupport "cairo-gobject";
+    platforms = lib.platforms.all;
+  };
+})
