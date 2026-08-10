From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.flashinfer-jit-cache: init at 0.6.16.post3
Date: Mon, 10 Aug 2026 16:38:07 +0000
Message-ID: <551189.patch.eead93556225@nixpkgs.nixlore.dev>
In-Reply-To: <551189@nixpkgs.nixlore.dev>
References: <551189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551189/commits/eead935562253fff2fb0d8d86970173416f4f870
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flashinfer-jit-cache/default.nix          | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/flashinfer-jit-cache/default.nix

diff --git a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
new file mode 100644
index 000000000000..cdd5e70336e6
--- /dev/null
+++ b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
@@ -0,0 +1,30 @@
+{
+  flashinfer-python,
+  symlinkJoin,
+  cudaPackages,
+}:
+
+flashinfer-python.overrideAttrs (oldAttrs: {
+  pname = "flashinfer-jit-cache";
+
+  sourceRoot = "${oldAttrs.src.name}/flashinfer-jit-cache";
+  postUnpack = ''
+    # Since we have set `sourceRoot` to a subdir of the actual upstream
+    # source, stdenv performs `u+w` recursively only on `sourceRoot`.
+    # But, we need parts of `src` to be writeable so lets' just do it
+    # indiscriminately.
+    chmod -R u+w ${oldAttrs.src.name}
+  '';
+
+  env = (oldAttrs.env) // {
+    # Though setting `CUDA_HOME` to `${cudaPackages.cuda_nvcc}.out`
+    # might work elsewhere, it fails here because flashinfer does some
+    # hardcoding. Easier to just create a custom environment than
+    # fixing flashinfer's behaviour.
+    CUDA_HOME = symlinkJoin {
+      name = "cuda-home";
+      paths = oldAttrs.buildInputs ++ [ cudaPackages.cuda_nvcc ];
+      postBuild = "ln -s lib $out/lib64";
+    };
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8ab3b1da44cc..4e45d9584c34 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6131,6 +6131,8 @@ self: super: with self; {
 
   flash-mla = callPackage ../development/python-modules/flash-mla { };
 
+  flashinfer-jit-cache = callPackage ../development/python-modules/flashinfer-jit-cache { };
+
   flashinfer-python = callPackage ../development/python-modules/flashinfer-python { };
 
   flashtext = callPackage ../development/python-modules/flashtext { };
