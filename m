From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.mlx-bin: symlink mlx-metal include and share directories
Date: Tue, 26 May 2026 15:35:54 +0000
Message-ID: <524484.patch.47bdbbda4fb1@nixpkgs.nixlore.dev>
In-Reply-To: <524484@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484/commits/47bdbbda4fb1ea123feb4cc36c623f9a05ec2a69
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx/bin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
index 6f95e064d93b..8e48a1411eea 100644
--- a/pkgs/development/python-modules/mlx/bin.nix
+++ b/pkgs/development/python-modules/mlx/bin.nix
@@ -53,10 +53,10 @@ buildPythonPackage (finalAttrs: {
     [ mlx-metal ];
 
   postInstall = ''
-    # The Python wheel expects libmlx.dylib and mlx.metallib to live under
-    # mlx/lib next to the extension module, but those files are shipped by the
-    # separate mlx-metal wheel.
+    # Nix installs the wheels separately, but MLX expects their files in the same package directory.
     ln -s ${mlx-metal}/${python.sitePackages}/mlx/lib $out/${python.sitePackages}/mlx/lib
+    ln -s ${mlx-metal}/${python.sitePackages}/mlx/include $out/${python.sitePackages}/mlx/include
+    ln -s ${mlx-metal}/${python.sitePackages}/mlx/share $out/${python.sitePackages}/mlx/share
   '';
 
   pythonImportsCheck = [ "mlx" ];
