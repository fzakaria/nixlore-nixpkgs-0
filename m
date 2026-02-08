From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.sudachipy: disable with python 3.14+
Date: Sun, 08 Feb 2026 13:21:40 +0000
Message-ID: <488331.patch.7d4a2f637938@nixpkgs.nixlore.dev>
In-Reply-To: <488331@nixpkgs.nixlore.dev>
References: <488331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488331/commits/7d4a2f637938ebfee53b6ab71a62cadea70cbe30
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sudachipy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/sudachipy/default.nix b/pkgs/development/python-modules/sudachipy/default.nix
index 9420c5d20b8b..e517bc836a67 100644
--- a/pkgs/development/python-modules/sudachipy/default.nix
+++ b/pkgs/development/python-modules/sudachipy/default.nix
@@ -9,6 +9,7 @@
   sudachi-rs,
   setuptools-rust,
   pytestCheckHook,
+  pythonAtLeast,
   sudachidict-core,
   tokenizers,
   sudachipy,
@@ -19,6 +20,8 @@ buildPythonPackage rec {
   pname = "sudachipy";
   inherit (sudachi-rs) src version;
 
+  disabled = pythonAtLeast "3.14"; # The pyo3 version used does not support 3.14+
+
   patches = sudachi-rs.cargoPatches;
 
   cargoDeps = rustPlatform.fetchCargoVendor {
