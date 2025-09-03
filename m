From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dissect-fve: unbreak, relax build dep
Date: Wed, 03 Sep 2025 15:06:04 +0000
Message-ID: <439886.patch.7457ef125a0b@nixpkgs.nixlore.dev>
In-Reply-To: <439886@nixpkgs.nixlore.dev>
References: <439886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439886/commits/7457ef125a0b5fe0283e5ebe77b863f33edeca96
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/305643092
---
 pkgs/development/python-modules/dissect-fve/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dissect-fve/default.nix b/pkgs/development/python-modules/dissect-fve/default.nix
index a7608a4012af..cf05f4451e78 100644
--- a/pkgs/development/python-modules/dissect-fve/default.nix
+++ b/pkgs/development/python-modules/dissect-fve/default.nix
@@ -27,6 +27,10 @@ buildPythonPackage rec {
     hash = "sha256-OgagTnt4y6Fzd7jbsCgbkTzcsdnozImfdKI9ew9JaqI=";
   };
 
+  pythonRelaxDeps = [
+    "pycryptodome"
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
