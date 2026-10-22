From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.daft: enable __darwinAllowLocalNetworking to fix tests on darwin
Date: Thu, 22 Oct 2026 08:40:25 +0000
Message-ID: <577239.patch.d5357f5d20fa@nixpkgs.nixlore.dev>
In-Reply-To: <577239@nixpkgs.nixlore.dev>
References: <577239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577239/commits/d5357f5d20fa840a78a9003f39a390d554cc8aae
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daft/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/daft/default.nix b/pkgs/development/python-modules/daft/default.nix
index cbb957fa85b3..47f32d06f3da 100644
--- a/pkgs/development/python-modules/daft/default.nix
+++ b/pkgs/development/python-modules/daft/default.nix
@@ -360,6 +360,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "daft" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Distributed dataframes for multimodal data";
     homepage = "https://github.com/Eventual-Inc/Daft";
