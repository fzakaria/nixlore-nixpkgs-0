From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xarray: enable local networking on darwin to fix tests
Date: Sat, 15 Aug 2026 19:56:18 +0000
Message-ID: <553089.patch.7fc4785fac07@nixpkgs.nixlore.dev>
In-Reply-To: <553089@nixpkgs.nixlore.dev>
References: <553089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553089/commits/7fc4785fac07f070ccd10fce9147bf3a13515af1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xarray/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index 0c20185fabe1..bb4ffd542d8d 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -128,6 +128,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "xarray" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     changelog = "https://github.com/pydata/xarray/blob/${finalAttrs.src.tag}/doc/whats-new.rst";
     description = "N-D labeled arrays and datasets in Python";
