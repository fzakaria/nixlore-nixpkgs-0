From: "Jo-Blade" <bladeur13@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.raven: init at 1.0.0_alpha3
Date: Fri, 19 Jun 2026 15:54:55 +0000
Message-ID: <533334.patch.e711b70ce4ad@nixpkgs.nixlore.dev>
In-Reply-To: <533334@nixpkgs.nixlore.dev>
References: <533334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533334/commits/e711b70ce4ad54891bac44eef86a2d729f44a924
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/raven/default.nix           | 52 ++++++++++++++++++
 pkgs/development/ocaml-modules/raven/fehu.nix | 38 +++++++++++++
 .../development/ocaml-modules/raven/hugin.nix | 44 +++++++++++++++
 pkgs/development/ocaml-modules/raven/kaun.nix | 46 ++++++++++++++++
 pkgs/development/ocaml-modules/raven/nx.nix   | 50 +++++++++++++++++
 pkgs/development/ocaml-modules/raven/rune.nix | 54 +++++++++++++++++++
 .../ocaml-modules/raven/sowilo.nix            | 38 +++++++++++++
 .../development/ocaml-modules/raven/talon.nix | 38 +++++++++++++
 pkgs/top-level/ocaml-packages.nix             | 16 ++++++
 9 files changed, 376 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/raven/default.nix
 create mode 100644 pkgs/development/ocaml-modules/raven/fehu.nix
 create mode 100644 pkgs/development/ocaml-modules/raven/hugin.nix
 create mode 100644 pkgs/development/ocaml-modules/raven/kaun.nix
 create mode 100644 pkgs/development/ocaml-modules/raven/nx.nix
 create mode 100644 pkgs/development/ocaml-modules/raven/rune.nix
 create mode 100644 pkgs/development/ocaml-modules/raven/sowilo.nix
 create mode 100644 pkgs/development/ocaml-modules/raven/talon.nix

diff --git a/pkgs/development/ocaml-modules/raven/default.nix b/pkgs/development/ocaml-modules/raven/default.nix
new file mode 100644
index 000000000000..e5b8b67cbcfc
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildDunePackage,
+  raven-fehu,
+  raven-hugin,
+  raven-kaun,
+  raven-nx,
+  raven-rune,
+  raven-sowilo,
+  raven-talon,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "raven";
+  version = "1.0.0_alpha3";
+
+  src = fetchFromGitHub {
+    owner = "raven-ml";
+    repo = "raven";
+    tag = finalAttrs.version;
+    hash = "sha256-7YUpbjrh3O6isWF3R1orfGi/C5FLg2b8YpB1ON4s3p4=";
+  };
+
+  # remove docs to prevent pulling unnecessary dependencies during check phase
+  postUnpack = ''
+    rm -r $sourceRoot/{doc,www}
+  '';
+
+  propagatedBuildInputs = [
+    raven-fehu
+    raven-hugin
+    raven-kaun
+    raven-nx
+    raven-rune
+    raven-sowilo
+    raven-talon
+  ];
+
+  meta = {
+    description = "Meta package for the Raven ML ecosystem";
+    longDescription = ''
+      Raven is a comprehensive machine learning ecosystem for OCaml.
+      This meta package installs all Raven components including
+      Nx (tensors), Hugin (plotting), Quill (notebooks),
+      Rune (autodiff), Kaun (neural networks), and Sowilo (computer vision).
+    '';
+    homepage = "https://raven-ml.dev";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.stepbrobd ];
+  };
+})
diff --git a/pkgs/development/ocaml-modules/raven/fehu.nix b/pkgs/development/ocaml-modules/raven/fehu.nix
new file mode 100644
index 000000000000..16fbf47f1854
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/fehu.nix
@@ -0,0 +1,38 @@
+{
+  buildDunePackage,
+  windtrap,
+  raven,
+  raven-nx,
+  mdx,
+  logs,
+}:
+
+buildDunePackage {
+  pname = "fehu";
+
+  inherit (raven) version src postUnpack;
+
+  propagatedBuildInputs = [
+    raven-nx
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    mdx.bin
+    (mdx.override { inherit logs; })
+  ];
+
+  checkInputs = [
+    windtrap
+    mdx
+  ];
+
+  meta = raven.meta // {
+    description = "Reinforcement learning framework for OCaml";
+    longDescription = ''
+      Fehu is a reinforcement learning framework built on Raven's ecosystem,
+      providing environments, algorithms, and training utilities
+    '';
+  };
+}
diff --git a/pkgs/development/ocaml-modules/raven/hugin.nix b/pkgs/development/ocaml-modules/raven/hugin.nix
new file mode 100644
index 000000000000..04fadb6ce986
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/hugin.nix
@@ -0,0 +1,44 @@
+{
+  buildDunePackage,
+  SDL2,
+  cairo,
+  dune-configurator,
+  pkg-config,
+  raven,
+  raven-nx,
+  windtrap,
+}:
+
+buildDunePackage {
+  pname = "hugin";
+
+  inherit (raven) version src postUnpack;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dune-configurator
+    SDL2
+  ];
+
+  propagatedBuildInputs = [
+    cairo
+    raven-nx
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    windtrap
+  ];
+
+  meta = raven.meta // {
+    description = "Visualization library for OCaml";
+    longDescription = ''
+      Hugin is a powerful visualization library for OCaml that produces publication-quality plots and charts.
+      It integrates with the Raven ecosystem to provide visualization of Nx data.
+    '';
+  };
+}
diff --git a/pkgs/development/ocaml-modules/raven/kaun.nix b/pkgs/development/ocaml-modules/raven/kaun.nix
new file mode 100644
index 000000000000..34fbb9eab396
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/kaun.nix
@@ -0,0 +1,46 @@
+{
+  buildDunePackage,
+  raven,
+  bytesrw,
+  jsont,
+  raven-nx,
+  raven-rune,
+  windtrap,
+  mdx,
+  logs,
+}:
+
+buildDunePackage {
+  pname = "kaun";
+
+  inherit (raven) version src postUnpack;
+
+  propagatedBuildInputs = [
+    bytesrw
+    jsont
+    raven-nx
+    raven-rune
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    mdx.bin
+    (mdx.override { inherit logs; })
+  ];
+
+  checkInputs = [
+    windtrap
+    mdx
+  ];
+
+  meta = raven.meta // {
+    description = "Flax-inspired neural network library for OCaml";
+    longDescription = ''
+      Kaun brings modern deep learning to OCaml with a flexible,
+      type-safe API for building and training neural networks.
+      It leverages Rune for automatic differentiation and computation graph optimization
+      while maintaining OCaml's functional programming advantages.
+    '';
+  };
+}
diff --git a/pkgs/development/ocaml-modules/raven/nx.nix b/pkgs/development/ocaml-modules/raven/nx.nix
new file mode 100644
index 000000000000..c0179f298bf3
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/nx.nix
@@ -0,0 +1,50 @@
+{
+  buildDunePackage,
+  raven,
+  dune-configurator,
+  pkg-config,
+  openblas,
+  zlib,
+  windtrap,
+  mdx,
+  logs,
+}:
+
+buildDunePackage {
+  pname = "nx";
+
+  inherit (raven) version src postUnpack;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dune-configurator
+  ];
+
+  propagatedBuildInputs = [
+    openblas.dev
+    zlib
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    mdx.bin
+    (mdx.override { inherit logs; })
+  ];
+
+  checkInputs = [
+    windtrap
+    mdx
+  ];
+
+  meta = raven.meta // {
+    description = "High-performance N-dimensional array library for OCaml";
+    longDescription = ''
+      Nx is the core component of the Raven ecosystem providing efficient numerical computation with multi-device support.
+      It offers NumPy-like functionality with the benefits of OCaml's type system.
+    '';
+  };
+}
diff --git a/pkgs/development/ocaml-modules/raven/rune.nix b/pkgs/development/ocaml-modules/raven/rune.nix
new file mode 100644
index 000000000000..60db13638a18
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/rune.nix
@@ -0,0 +1,54 @@
+{
+  buildDunePackage,
+  raven,
+  lib,
+  stdenv,
+  dune-configurator,
+  raven-nx,
+  windtrap,
+  mdx,
+  logs,
+}:
+
+buildDunePackage {
+  pname = "rune";
+
+  inherit (raven) version src postUnpack;
+
+  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    (allow iokit-open)
+    (allow file-read* (subpath "/System/Library/Extensions"))
+    (allow mach-lookup (global-name "com.apple.MTLCompilerService"))
+  '';
+
+  buildInputs = [
+    dune-configurator
+  ];
+
+  propagatedBuildInputs = [
+    raven-nx
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    mdx.bin
+    (mdx.override { inherit logs; })
+  ];
+
+  checkInputs = [
+    windtrap
+    mdx
+  ];
+
+  meta = raven.meta // {
+    description = "Automatic differentiation and JIT compilation for OCaml";
+    longDescription = ''
+      Rune provides automatic differentiation capabilities and
+      experimental JIT compilation for the Raven ecosystem.
+      It enables gradient-based optimization and supports
+      functional transformations like grad, value_and_grad,
+      and vmap, making it the foundation for deep learning in OCaml.
+    '';
+  };
+}
diff --git a/pkgs/development/ocaml-modules/raven/sowilo.nix b/pkgs/development/ocaml-modules/raven/sowilo.nix
new file mode 100644
index 000000000000..48bd2abfc7de
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/sowilo.nix
@@ -0,0 +1,38 @@
+{
+  buildDunePackage,
+  raven,
+  raven-rune,
+  windtrap,
+  mdx,
+  logs,
+}:
+
+buildDunePackage {
+  pname = "sowilo";
+
+  inherit (raven) version src postUnpack;
+
+  propagatedBuildInputs = [
+    raven-rune
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    mdx.bin
+    (mdx.override { inherit logs; })
+  ];
+
+  checkInputs = [
+    windtrap
+    mdx
+  ];
+
+  meta = raven.meta // {
+    description = "Computer vision extensions for Rune";
+    longDescription = ''
+      Computer vision operations and algorithms built on top of the Rune library.
+      Provides image processing, feature extraction, and other vision-related functionality.
+    '';
+  };
+}
diff --git a/pkgs/development/ocaml-modules/raven/talon.nix b/pkgs/development/ocaml-modules/raven/talon.nix
new file mode 100644
index 000000000000..158fc5848b21
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/talon.nix
@@ -0,0 +1,38 @@
+{
+  buildDunePackage,
+  raven,
+  raven-nx,
+  windtrap,
+  mdx,
+  logs,
+}:
+
+buildDunePackage {
+  pname = "talon";
+
+  inherit (raven) version src postUnpack;
+
+  propagatedBuildInputs = [
+    raven-nx
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    mdx.bin
+    (mdx.override { inherit logs; })
+  ];
+
+  checkInputs = [
+    windtrap
+    mdx
+  ];
+
+  meta = raven.meta // {
+    description = "A dataframe library for OCaml";
+    longDescription = ''
+      Talon provides efficient tabular data manipulation with
+      heterogeneous column types, inspired by pandas and polars.
+    '';
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index c2157ed3316c..48b263ade573 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1916,6 +1916,22 @@ let
 
         randomconv = callPackage ../development/ocaml-modules/randomconv { };
 
+        raven = callPackage ../development/ocaml-modules/raven { };
+
+        raven-fehu = callPackage ../development/ocaml-modules/raven/fehu.nix { };
+
+        raven-hugin = callPackage ../development/ocaml-modules/raven/hugin.nix { };
+
+        raven-kaun = callPackage ../development/ocaml-modules/raven/kaun.nix { };
+
+        raven-nx = callPackage ../development/ocaml-modules/raven/nx.nix { };
+
+        raven-rune = callPackage ../development/ocaml-modules/raven/rune.nix { };
+
+        raven-sowilo = callPackage ../development/ocaml-modules/raven/sowilo.nix { };
+
+        raven-talon = callPackage ../development/ocaml-modules/raven/talon.nix { };
+
         raylib = callPackage ../development/ocaml-modules/raylib { };
 
         raygui = callPackage ../development/ocaml-modules/raylib/raygui.nix { };
