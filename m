From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sudachipy: disable with python 3.14+
Date: Sun, 01 Feb 2026 16:30:51 +0000
Message-ID: <485964.patch.7c155d960fc4@nixpkgs.nixlore.dev>
In-Reply-To: <485964@nixpkgs.nixlore.dev>
References: <485964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485964/commits/7c155d960fc44c5cca5851881615076b57f9f006
X-GitHub-Login: mdaniels5757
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
