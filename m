From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-scq30: 1.12.0 -> 2.4.0
Date: Fri, 09 Jan 2026 02:36:10 +0000
Message-ID: <478267.patch.6cbc5a148267@nixpkgs.nixlore.dev>
In-Reply-To: <478267@nixpkgs.nixlore.dev>
References: <478267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478267/commits/6cbc5a148267ed95853fca26d17b831b8094e82f
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: İlkecan Bozdoğan <ilkecan@venesis.com.tr>
---
 pkgs/by-name/op/open-scq30/package.nix | 42 +++++++++++++++++++++-----
 1 file changed, 35 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/open-scq30/package.nix b/pkgs/by-name/op/open-scq30/package.nix
index 09a3392ab09c..9de1c2aa4e74 100644
--- a/pkgs/by-name/op/open-scq30/package.nix
+++ b/pkgs/by-name/op/open-scq30/package.nix
@@ -12,25 +12,35 @@
   gtk4,
   libadwaita,
   pango,
-  cargo-make,
+  just,
+  sqlite,
+  wayland,
+  libxkbcommon,
+  libGL,
+  libx11,
+  libxcursor,
+  libxi,
+  autoPatchelfHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "open-scq30";
-  version = "1.12.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "Oppzippy";
     repo = "OpenSCQ30";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DL2hYm1j27K0nnBvE3iGnguqm0m1k56bkuG+6+u4u4c=";
+    hash = "sha256-BSh10x0cbxfds/3m7XrWmVI1/9Li/Uh9OZA6I9gH8qE=";
   };
 
   nativeBuildInputs = [
     pkg-config
     protobuf
     wrapGAppsHook4
-    cargo-make
+    just
+    autoPatchelfHook
   ];
 
   buildInputs = [
@@ -41,23 +51,41 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gtk4
     libadwaita
     pango
+    sqlite
+    libxkbcommon
   ];
 
-  cargoHash = "sha256-3K+/CpTGWSjCRa2vOEcDvLIiZMdntugIqnzkXF4wkng=";
+  # Wayland and X11 libs are required at runtime since winit uses dlopen
+  runtimeDependencies = [
+    wayland
+    libxkbcommon
+    libGL
+    libx11
+    libxcursor
+    libxi
+  ];
+
+  cargoHash = "sha256-410iXY9Ae3CPRX82LmbkWh+huna6YwBV2gtdfc3ap90=";
 
   env.INSTALL_PREFIX = placeholder "out";
 
   # Requires headphones
   doCheck = false;
 
+  postPatch = ''
+    patchShebangs ./gui/scripts ./cli/scripts ./scripts
+  '';
+
   buildPhase = ''
-    cargo make --profile release build
+    just build-cli
+    just build-gui
   '';
 
   installPhase = ''
-    cargo make --profile release install
+    just install ${placeholder "out"}
   '';
 
+  passthru.updateScript = nix-update-script { };
   meta = {
     description = "Cross platform application for controlling settings of Soundcore headphones";
     homepage = "https://github.com/Oppzippy/OpenSCQ30";
