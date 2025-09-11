From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyroaring: relax cython
Date: Thu, 11 Sep 2025 20:26:19 +0000
Message-ID: <442181.patch.c92de0a516ea@nixpkgs.nixlore.dev>
In-Reply-To: <442181@nixpkgs.nixlore.dev>
References: <442181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442181/commits/c92de0a516ea1ace0cad87a744e3ffe02986b6ca
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyroaring/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyroaring/default.nix b/pkgs/development/python-modules/pyroaring/default.nix
index cf7186e34ab9..a0ee27e8a5d4 100644
--- a/pkgs/development/python-modules/pyroaring/default.nix
+++ b/pkgs/development/python-modules/pyroaring/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-g+xpQ2DuVn8b0DiIOY69QOH6iwOYHG4bltX1zbDemdI=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "cython>=3.0.2,<3.1.0" "cython"
+  '';
+
   build-system = [
     cython
     setuptools
