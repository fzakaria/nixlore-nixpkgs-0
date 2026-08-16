From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.jupyterlab: relax local networking to fix darwin build
Date: Sun, 16 Aug 2026 21:18:56 +0000
Message-ID: <553444.patch.f1f6a3acf81b@nixpkgs.nixlore.dev>
In-Reply-To: <553444@nixpkgs.nixlore.dev>
References: <553444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553444/commits/f1f6a3acf81b19a33075ac655f5464031686d0e4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyterlab/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
index d9aab0affa3b..d5f914a3d8ee 100644
--- a/pkgs/development/python-modules/jupyterlab/default.nix
+++ b/pkgs/development/python-modules/jupyterlab/default.nix
@@ -125,6 +125,8 @@ buildPythonPackage (finalAttrs: {
     "TestBuildAPI"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Jupyter lab environment notebook server extension";
     homepage = "https://jupyter.org/";
