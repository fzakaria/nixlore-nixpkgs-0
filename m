From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.cupy: fix build
Date: Mon, 19 Oct 2026 21:11:07 +0000
Message-ID: <576123.patch.b6ad62df1305@nixpkgs.nixlore.dev>
In-Reply-To: <576123@nixpkgs.nixlore.dev>
References: <576123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576123/commits/b6ad62df1305513f67beb59e2a9b477a897443cf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cupy/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index cd14c844dd99..4f69dcf291f3 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -38,8 +38,15 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   ];
 
   postPatch =
-    # Inject absolute path to nvcc instead of relying on runtime discovery heuristics
+    # Relax cython constraint
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail \
+          '"Cython>=3.2,<3.3",' \
+          '"Cython>=3.2",'
     ''
+    # Inject absolute path to nvcc instead of relying on runtime discovery heuristics
+    + ''
       substituteInPlace cupy/_environment.py \
         --replace-fail \
           "nvcc_path = os.environ.get('NVCC', None)" \
