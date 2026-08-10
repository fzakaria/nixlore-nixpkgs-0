From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.array-api-compat: set CUPY_CACHE_DIR to fix tests
Date: Mon, 10 Aug 2026 07:37:11 +0000
Message-ID: <551032.patch.13615fe56f77@nixpkgs.nixlore.dev>
In-Reply-To: <551032@nixpkgs.nixlore.dev>
References: <551032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551032/commits/13615fe56f775625fcadfe0c8170547d0029bda0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/array-api-compat/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/array-api-compat/default.nix b/pkgs/development/python-modules/array-api-compat/default.nix
index f976a35514ae..383dd9cc332b 100644
--- a/pkgs/development/python-modules/array-api-compat/default.nix
+++ b/pkgs/development/python-modules/array-api-compat/default.nix
@@ -52,6 +52,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "array_api_compat" ];
 
+  # Otherwise, cupy will try to write in $HOME (/homeless-shelter)
+  preCheck = ''
+    export CUPY_CACHE_DIR=$(mktemp -d)
+  '';
+
   disabledTests = [
     # CUDA (used via cupy) is not available in the testing sandbox
     "cupy"
