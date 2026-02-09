From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.spyder-kernels: fix tests on darwin (allow local networking)
Date: Mon, 09 Feb 2026 14:51:14 +0000
Message-ID: <488749.patch.4d87f7d939da@nixpkgs.nixlore.dev>
In-Reply-To: <488749@nixpkgs.nixlore.dev>
References: <488749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488749/commits/4d87f7d939dab9744a1166430c270f78430c3d76
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spyder-kernels/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/spyder-kernels/default.nix b/pkgs/development/python-modules/spyder-kernels/default.nix
index ce2e69e5329f..e92b5f9d6212 100644
--- a/pkgs/development/python-modules/spyder-kernels/default.nix
+++ b/pkgs/development/python-modules/spyder-kernels/default.nix
@@ -94,6 +94,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "spyder_kernels" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Jupyter kernels for Spyder's console";
     homepage = "https://docs.spyder-ide.org/current/ipythonconsole.html";
