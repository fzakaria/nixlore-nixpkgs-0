From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ironcalc: refactor derivations
Date: Wed, 04 Nov 2026 19:38:42 +0000
Message-ID: <583298.patch.c4319f2b1648@nixpkgs.nixlore.dev>
In-Reply-To: <583298@nixpkgs.nixlore.dev>
References: <583298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583298/commits/c4319f2b1648be5267aa4327089aaeb86c07d2b0
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ir/ironcalc/frontend.nix         | 182 ------------------
 .../by-name/ir/ironcalc/frontend/frontend.nix |  42 ++++
 pkgs/by-name/ir/ironcalc/frontend/wasm.nix    |  85 ++++++++
 .../by-name/ir/ironcalc/frontend/workbook.nix |  38 ++++
 pkgs/by-name/ir/ironcalc/package.nix          |  10 +-
 5 files changed, 168 insertions(+), 189 deletions(-)
 delete mode 100644 pkgs/by-name/ir/ironcalc/frontend.nix
 create mode 100644 pkgs/by-name/ir/ironcalc/frontend/frontend.nix
 create mode 100644 pkgs/by-name/ir/ironcalc/frontend/wasm.nix
 create mode 100644 pkgs/by-name/ir/ironcalc/frontend/workbook.nix

diff --git a/pkgs/by-name/ir/ironcalc/frontend.nix b/pkgs/by-name/ir/ironcalc/frontend.nix
deleted file mode 100644
index 923da17505dd..000000000000
--- a/pkgs/by-name/ir/ironcalc/frontend.nix
+++ /dev/null
@@ -1,182 +0,0 @@
-{
-  rustPlatform,
-  buildNpmPackage,
-  python3,
-  pkg-config,
-  binaryen,
-  bzip2,
-  zstd,
-  esbuild,
-  wasm-bindgen-cli_0_2_129,
-  wasm-pack,
-  nodejs,
-  typescript_7,
-  lld,
-  writableTmpDirAsHomeHook,
-
-  ironcalc,
-}:
-let
-  inherit (ironcalc)
-    version
-    src
-    cargoHash
-    ;
-
-  wasm = rustPlatform.buildRustPackage {
-    pname = "ironcalc-wasm";
-    inherit
-      version
-      src
-      cargoHash
-      ;
-
-    nativeBuildInputs = [
-      binaryen
-      pkg-config
-      python3
-      wasm-bindgen-cli_0_2_129
-      wasm-pack
-      nodejs
-      typescript_7
-      lld
-      writableTmpDirAsHomeHook
-    ];
-
-    buildInputs = [
-      bzip2
-      zstd
-    ];
-
-    buildPhase = ''
-      cd bindings/wasm
-      make tests
-
-      wasm-pack build --target web --scope ironcalc --release
-      cp README.pkg.md pkg/README.md
-      tsc types.ts --target esnext --module esnext
-      python3 fix_types.py
-      rm -f types.js
-
-      # wasm-pack generates a package.json, we must provide one
-      cat > pkg/package.json <<EOF
-      {
-        "name": "@ironcalc/wasm",
-        "version": "${ironcalc.version}",
-        "type": "module",
-        "files": [
-          "wasm_bg.wasm",
-          "wasm.js",
-          "wasm.d.ts"
-        ],
-        "main": "wasm.js",
-        "module": "wasm.js",
-        "types": "wasm.d.ts",
-        "exports": {
-          ".": {
-            "types": "./wasm.d.ts",
-            "import": "./wasm.js"
-          }
-        },
-        "sideEffects": false
-      }
-      EOF
-    '';
-
-    doCheck = true;
-
-    installPhase = ''
-      cp -r pkg $out
-    '';
-
-    __structuredAttrs = true;
-
-    meta = ironcalc.meta // {
-      description = "Ironcalc wasm bindings";
-    };
-  };
-
-  workbook = buildNpmPackage {
-    pname = "ironcalc-workbook";
-    inherit version src;
-    sourceRoot = "source";
-
-    postPatch = ''
-      cd webapp/IronCalc
-      chmod -R u+w ../../..
-      mkdir -p ../../bindings/wasm/pkg
-      echo '{"name": "@ironcalc/wasm", "version": "${ironcalc.version}"}' > ../../bindings/wasm/pkg/package.json
-    '';
-
-    npmDepsHash = "sha256-PEBcOScgBxcskT+vrjM8/MMhGAofYbTR2vN6gQLWRh4=";
-
-    preConfigure = ''
-      cp -rv ${wasm}/. ../../bindings/wasm/pkg/
-    '';
-
-    buildPhase = ''
-      npm run build
-    '';
-
-    installPhase = ''
-      mkdir -p $out
-      cp -r . $out
-    '';
-
-    __structuredAttrs = true;
-    strictDeps = true;
-
-    meta = ironcalc.meta // {
-      description = "Ironcalc frontend workbook package";
-    };
-  };
-
-  frontend = buildNpmPackage {
-    pname = "ironcalc-frontend";
-    inherit version src;
-    sourceRoot = "source";
-
-    postPatch = ''
-      cd webapp/app.ironcalc.com/frontend
-      chmod -R u+w ../../..
-
-      # wasm location fix
-      mkdir -p ../../../bindings/wasm/pkg
-      cp -rv ${wasm}/. ../../../bindings/wasm/pkg/
-
-      rm -rf ../../IronCalc
-      cp -r ${workbook} ../../IronCalc
-      chmod -R u+w ../../IronCalc
-
-      substituteInPlace src/components/WorkbookTitle.tsx \
-        --replace-warn 'onInput={handleChange}' 'onChange={handleChange}'
-    '';
-
-    npmDepsHash = "sha256-MntYuLaw4svpAU+0JQE0GnKjLFfZnrdreUGbMdT2o+Y=";
-
-    preBuild = ''
-      # wasm resolution fix
-      mkdir -p node_modules/@ironcalc
-      cp -rv ${wasm}/. node_modules/@ironcalc/wasm
-    '';
-
-    installPhase = ''
-      mkdir -p $out
-      cp -r dist/. $out
-    '';
-
-    __structuredAttrs = true;
-    strictDeps = true;
-
-    meta = ironcalc.meta // {
-      description = "Ironcalc frontend package";
-    };
-  };
-in
-{
-  inherit
-    wasm
-    workbook
-    frontend
-    ;
-}
diff --git a/pkgs/by-name/ir/ironcalc/frontend/frontend.nix b/pkgs/by-name/ir/ironcalc/frontend/frontend.nix
new file mode 100644
index 000000000000..51daf418c645
--- /dev/null
+++ b/pkgs/by-name/ir/ironcalc/frontend/frontend.nix
@@ -0,0 +1,42 @@
+{
+  buildNpmPackage,
+  ironcalc,
+}:
+buildNpmPackage {
+  pname = "ironcalc-frontend";
+  inherit (ironcalc) version src;
+  sourceRoot = "source";
+
+  postPatch = ''
+    cd webapp/app.ironcalc.com/frontend
+    chmod -R u+w ../../..
+
+    # wasm location fix
+    mkdir -p ../../../bindings/wasm/pkg
+    cp -rv ${ironcalc.wasm}/. ../../../bindings/wasm/pkg/
+
+    rm -rf ../../IronCalc
+    cp -r ${ironcalc.workbook} ../../IronCalc
+    chmod -R u+w ../../IronCalc
+  '';
+
+  npmDepsHash = "sha256-MntYuLaw4svpAU+0JQE0GnKjLFfZnrdreUGbMdT2o+Y=";
+
+  preBuild = ''
+    # wasm resolution fix
+    mkdir -p node_modules/@ironcalc
+    cp -rv ${ironcalc.wasm}/. node_modules/@ironcalc/wasm
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r dist/. $out
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = ironcalc.meta // {
+    description = "Ironcalc frontend package";
+  };
+}
diff --git a/pkgs/by-name/ir/ironcalc/frontend/wasm.nix b/pkgs/by-name/ir/ironcalc/frontend/wasm.nix
new file mode 100644
index 000000000000..73114e0263e6
--- /dev/null
+++ b/pkgs/by-name/ir/ironcalc/frontend/wasm.nix
@@ -0,0 +1,85 @@
+{
+  rustPlatform,
+  python3,
+  pkg-config,
+  binaryen,
+  bzip2,
+  zstd,
+  wasm-bindgen-cli_0_2_129,
+  wasm-pack,
+  nodejs,
+  typescript_7,
+  lld,
+  writableTmpDirAsHomeHook,
+
+  ironcalc,
+}:
+rustPlatform.buildRustPackage {
+  pname = "ironcalc-wasm";
+  inherit (ironcalc) version src cargoHash;
+
+  nativeBuildInputs = [
+    binaryen
+    pkg-config
+    python3
+    wasm-bindgen-cli_0_2_129
+    wasm-pack
+    nodejs
+    typescript_7
+    lld
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = [
+    bzip2
+    zstd
+  ];
+
+  buildPhase = ''
+    cd bindings/wasm
+    make tests
+
+    wasm-pack build --target web --scope ironcalc --release
+    cp README.pkg.md pkg/README.md
+    tsc types.ts --target esnext --module esnext
+    python3 fix_types.py
+    rm -f types.js
+
+    # wasm-pack generates a package.json, we must provide one
+    cat > pkg/package.json <<EOF
+    {
+      "name": "@ironcalc/wasm",
+      "version": "${ironcalc.version}",
+      "type": "module",
+      "files": [
+        "wasm_bg.wasm",
+        "wasm.js",
+        "wasm.d.ts"
+      ],
+      "main": "wasm.js",
+      "module": "wasm.js",
+      "types": "wasm.d.ts",
+      "exports": {
+        ".": {
+          "types": "./wasm.d.ts",
+          "import": "./wasm.js"
+        }
+      },
+      "sideEffects": false
+    }
+    EOF
+  '';
+
+  doCheck = true;
+
+  installPhase = ''
+    cp -r pkg $out
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = ironcalc.meta // {
+    description = "Ironcalc wasm bindings";
+  };
+}
diff --git a/pkgs/by-name/ir/ironcalc/frontend/workbook.nix b/pkgs/by-name/ir/ironcalc/frontend/workbook.nix
new file mode 100644
index 000000000000..6da5a68b7bff
--- /dev/null
+++ b/pkgs/by-name/ir/ironcalc/frontend/workbook.nix
@@ -0,0 +1,38 @@
+{
+  buildNpmPackage,
+  ironcalc,
+}:
+buildNpmPackage {
+  pname = "ironcalc-workbook";
+  inherit (ironcalc) version src;
+  sourceRoot = "source";
+
+  postPatch = ''
+    cd webapp/IronCalc
+    chmod -R u+w ../../..
+    mkdir -p ../../bindings/wasm/pkg
+    echo '{"name": "@ironcalc/wasm", "version": "${ironcalc.version}"}' > ../../bindings/wasm/pkg/package.json
+  '';
+
+  npmDepsHash = "sha256-PEBcOScgBxcskT+vrjM8/MMhGAofYbTR2vN6gQLWRh4=";
+
+  preConfigure = ''
+    cp -rv ${ironcalc.wasm}/. ../../bindings/wasm/pkg/
+  '';
+
+  buildPhase = ''
+    npm run build
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r . $out
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = ironcalc.meta // {
+    description = "Ironcalc frontend workbook package";
+  };
+}
diff --git a/pkgs/by-name/ir/ironcalc/package.nix b/pkgs/by-name/ir/ironcalc/package.nix
index 52f3a9123ea5..d9f5a34ac769 100644
--- a/pkgs/by-name/ir/ironcalc/package.nix
+++ b/pkgs/by-name/ir/ironcalc/package.nix
@@ -71,13 +71,9 @@ let
     };
   };
 
-  frontend_packages = callPackage ./frontend.nix { };
-
-  inherit (frontend_packages)
-    frontend
-    wasm
-    workbook
-    ;
+  wasm = callPackage ./frontend/wasm.nix { };
+  workbook = callPackage ./frontend/workbook.nix { };
+  frontend = callPackage ./frontend/frontend.nix { };
 
   tools = rustPlatform.buildRustPackage {
     pname = "ironcalc-tools";
