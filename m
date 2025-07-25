From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk3: make `x11Support` actually disable X11 dependencies
Date: Fri, 25 Jul 2025 12:32:25 +0000
Message-ID: <428303.patch.549bbe163596@nixpkgs.nixlore.dev>
In-Reply-To: <428303@nixpkgs.nixlore.dev>
References: <428303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428303/commits/549bbe163596c7df1f6d5a243f51491078fd0151
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/3.x.nix | 70 +++++++++++++++-----------
 1 file changed, 41 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index f8fdf154b7dc..e37a40923d1a 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -129,27 +129,35 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-scanner
   ];
 
-  buildInputs = [
-    libxkbcommon
-    (libepoxy.override { inherit x11Support; })
-    isocodes
-  ]
-  ++ lib.optionals trackerSupport [
-    tinysparql
-  ];
+  buildInputs =
+    lib.optionals (x11Support || waylandSupport) [
+      # TODO: Reorder me on `staging`.
+      libxkbcommon
+    ]
+    ++ [
+      (libepoxy.override { inherit x11Support; })
+    ]
+    ++ lib.optionals (x11Support || waylandSupport) [
+      isocodes
+    ]
+    ++ lib.optionals trackerSupport [
+      tinysparql
+    ];
   #TODO: colord?
 
-  propagatedBuildInputs =
+  propagatedBuildInputs = [
+    at-spi2-atk
+    atk
+    cairo
+    expat
+    fribidi
+    gdk-pixbuf
+    glib
+    gsettings-desktop-schemas
+  ]
+  ++ lib.optionals x11Support (
     with xorg;
     [
-      at-spi2-atk
-      atk
-      cairo
-      expat
-      fribidi
-      gdk-pixbuf
-      glib
-      gsettings-desktop-schemas
       libICE
       libSM
       libXcomposite
@@ -159,19 +167,23 @@ stdenv.mkDerivation (finalAttrs: {
       libXi
       libXrandr
       libXrender
-      pango
     ]
-    ++ lib.optionals waylandSupport [
-      libGL
-      wayland
-      wayland-protocols
-    ]
-    ++ lib.optionals xineramaSupport [
-      libXinerama
-    ]
-    ++ lib.optionals cupsSupport [
-      cups
-    ];
+  )
+  ++ [
+    # TODO: Reorder me on `staging`.
+    pango
+  ]
+  ++ lib.optionals waylandSupport [
+    libGL
+    wayland
+    wayland-protocols
+  ]
+  ++ lib.optionals xineramaSupport [
+    xorg.libXinerama
+  ]
+  ++ lib.optionals cupsSupport [
+    cups
+  ];
 
   mesonFlags = [
     "-Dgtk_doc=${lib.boolToString withIntrospection}"
