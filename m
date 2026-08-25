From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python314Packages.sudachipy: remove broken marker
Date: Tue, 25 Aug 2026 13:08:06 +0000
Message-ID: <556403.patch.24cc2c69ccc9@nixpkgs.nixlore.dev>
In-Reply-To: <556403@nixpkgs.nixlore.dev>
References: <556403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556403/commits/24cc2c69ccc973031855e7c851d29f6ba90da3fa
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should have been done with bump to 0.6.11, as per release notes: https://github.com/WorksApplications/sudachi.rs/releases/tag/v0.6.11

Assisted-by: dirge/0.24+ollama/library/qwen3.8
---
 pkgs/development/python-modules/sudachipy/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/sudachipy/default.nix b/pkgs/development/python-modules/sudachipy/default.nix
index e7a14128397e..3efd9a8fdf7e 100644
--- a/pkgs/development/python-modules/sudachipy/default.nix
+++ b/pkgs/development/python-modules/sudachipy/default.nix
@@ -9,7 +9,6 @@
   sudachi-rs,
   setuptools-rust,
   pytestCheckHook,
-  pythonAtLeast,
   sudachidict-core,
   tokenizers,
   sudachipy,
@@ -20,8 +19,6 @@ buildPythonPackage rec {
   pname = "sudachipy";
   inherit (sudachi-rs) src version;
 
-  disabled = pythonAtLeast "3.14"; # The pyo3 version used does not support 3.14+
-
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
     hash = "sha256-qWuFY97qPoKVxWp29ywaMEr2fTc0Y4wDR9LK+40r6QI";
