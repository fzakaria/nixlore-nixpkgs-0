From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pyca: use substituteInPlace instead of sed
Date: Fri, 17 Jul 2026 23:39:10 +0000
Message-ID: <543086.patch.03554790322b@nixpkgs.nixlore.dev>
In-Reply-To: <543086@nixpkgs.nixlore.dev>
References: <543086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543086/commits/03554790322b52ab7b92d88e4df0064dfdbf3a69
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyca/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pyca/package.nix b/pkgs/by-name/py/pyca/package.nix
index eb49de9056d9..3b618cf628eb 100644
--- a/pkgs/by-name/py/pyca/package.nix
+++ b/pkgs/by-name/py/pyca/package.nix
@@ -77,7 +77,10 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   postPatch = ''
-    sed -i -e 's#static_folder=.*#static_folder="${frontend}/static")#' pyca/ui/__init__.py
+    substituteInPlace pyca/ui/__init__.py \
+      --replace-fail \
+        'static_folder=' \
+        'static_folder="${frontend}/static") #'
   '';
 
   pythonImportsCheck = [ "pyca" ];
