From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nvidia-cutlass-dsl-libs-base: fix installation for proper discoverability
Date: Tue, 26 May 2026 19:03:10 +0000
Message-ID: <524544.patch.83b3213dda2f@nixpkgs.nixlore.dev>
In-Reply-To: <524544@nixpkgs.nixlore.dev>
References: <524544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524544/commits/83b3213dda2f120d7a9d9025b3fae0cef1046f7a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nvidia-cutlass-dsl-libs-base/default.nix   | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
index cd5c4659f1ac..acee32ae26f2 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl-libs-base/default.nix
@@ -81,10 +81,20 @@ buildPythonPackage (finalAttrs: {
     "libcuda.so.1"
   ];
 
-  # This wheel ships the `cutlass` module via `nvidia_cutlass_dsl.pth`.
-  # Python only processes `.pth` files in dirs that `site.py` registers as site-packages, not in
-  # PYTHONPATH entries so pythonImportsCheck (which uses PYTHONPATH) can't see `cutlass`.
-  dontUsePythonImportsCheck = true;
+  # This wheel ships the `cutlass` module nested under `nvidia_cutlass_dsl/python_packages/`,
+  # exposed at the top level via `nvidia_cutlass_dsl.pth`.
+  # Python only processes `.pth` files in directories registered as site dirs by `site.py`, not in
+  # PYTHONPATH entries.
+  # In nixpkgs, `buildPythonPackage` propagates dependencies via PYTHONPATH
+  # (see python's setup-hook), so any downstream consumer (e.g. flash-attn) would not see the
+  # `cutlass` module.
+  # `withPackages` envs work fine because they merge everything into a real site dir.
+  # Symlinking `cutlass` to the site-packages root makes it importable in both modes.
+  postFixup = ''
+    ln -s nvidia_cutlass_dsl/python_packages/cutlass $out/${python.sitePackages}/cutlass
+  '';
+
+  pythonImportsCheck = [ "cutlass" ];
 
   # No tests in the Pypi archive
   doCheck = false;
