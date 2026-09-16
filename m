From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.shacl2code: allow local networking on darwin to fix sandbox build
Date: Wed, 16 Sep 2026 15:08:54 +0000
Message-ID: <563941.patch.cf6b8face9d2@nixpkgs.nixlore.dev>
In-Reply-To: <563941@nixpkgs.nixlore.dev>
References: <563941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563941/commits/cf6b8face9d244975d9e6e15fc2db75e996bc204
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shacl2code/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/shacl2code/default.nix b/pkgs/development/python-modules/shacl2code/default.nix
index c6457fe187e3..c393957b98c7 100644
--- a/pkgs/development/python-modules/shacl2code/default.nix
+++ b/pkgs/development/python-modules/shacl2code/default.nix
@@ -67,6 +67,8 @@ buildPythonPackage (finalAttrs: {
     "tests/test_rust.py"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Convert SHACL model to code bindings";
     homepage = "https://github.com/JPEWdev/shacl2code";
