From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] ocamlPackages.raven-rune: init at 1.0.0_alpha2
Date: Mon, 22 Sep 2025 11:47:09 +0000
Message-ID: <445206.patch.b08bb2b795b3@nixpkgs.nixlore.dev>
In-Reply-To: <445206@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206/commits/b08bb2b795b349d403c1d6e8e7ca7dd925c9c40a
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/raven/rune.nix | 57 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/raven/rune.nix

diff --git a/pkgs/development/ocaml-modules/raven/rune.nix b/pkgs/development/ocaml-modules/raven/rune.nix
new file mode 100644
index 000000000000..39ced223bb1f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/rune.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  buildDunePackage,
+  alcotest,
+  ctypes,
+  ctypes-foreign,
+  dune-configurator,
+  integers,
+  libllvm,
+  raven,
+  raven-nx,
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
+  nativeBuildInputs = [
+    libllvm
+  ];
+
+  buildInputs = [
+    dune-configurator
+  ];
+
+  propagatedBuildInputs = [
+    raven-nx
+    ctypes
+    ctypes-foreign
+    integers
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    alcotest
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
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 848a669d7434..5e5af9d4d9aa 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1823,6 +1823,8 @@ let
 
         raven-nx-datasets = callPackage ../development/ocaml-modules/raven/nx-datasets.nix { };
 
+        raven-rune = callPackage ../development/ocaml-modules/raven/rune.nix { };
+
         raven-saga = callPackage ../development/ocaml-modules/raven/saga.nix { };
 
         raylib = callPackage ../development/ocaml-modules/raylib { };
