From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snakemake-interface-common: fix build
Date: Sat, 09 May 2026 11:34:42 +0000
Message-ID: <518357.patch.0d6dea628428@nixpkgs.nixlore.dev>
In-Reply-To: <518357@nixpkgs.nixlore.dev>
References: <518357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518357/commits/0d6dea6284285abf4f6c0b9b827ccc1f7b9b00a0
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/snakemake/snakemake-interface-common/pull/89

Hydra: https://hydra.nixos.org/build/328595509
---
 .../snakemake-interface-common/default.nix             | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/snakemake-interface-common/default.nix b/pkgs/development/python-modules/snakemake-interface-common/default.nix
index e4a6edb0d0ae..4ff7030078fb 100644
--- a/pkgs/development/python-modules/snakemake-interface-common/default.nix
+++ b/pkgs/development/python-modules/snakemake-interface-common/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   configargparse,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
 }:
 
@@ -19,6 +20,15 @@ buildPythonPackage rec {
     hash = "sha256-D3vktJmn1CifdiEg5UPGpBuuigEIb+ja4yklHZA6ytQ=";
   };
 
+  patches = [
+    # Upstream PR: https://github.com/snakemake/snakemake-interface-common/pull/89
+    (fetchpatch {
+      name = "relax-packaging-dependency.patch";
+      url = "https://github.com/snakemake/snakemake-interface-common/commit/d585b5c0c7c0ec0df60a1a26d5d413f3ee88e63f.patch";
+      hash = "sha256-mZ03mx7W5XpdNzr1aNVyQm7/hPdD7yuYqk7DCR9y7Fw=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
