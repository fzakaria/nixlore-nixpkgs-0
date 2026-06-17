From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.stups-tokens: fix version in tokens/__init__.py
Date: Wed, 17 Jun 2026 20:52:05 +0000
Message-ID: <532778.patch.9650af3a296d@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/9650af3a296de326de9f4cbf850c58aea9a930b9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stups-tokens/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/stups-tokens/default.nix b/pkgs/development/python-modules/stups-tokens/default.nix
index a2614e55969e..8a0f9cebad98 100644
--- a/pkgs/development/python-modules/stups-tokens/default.nix
+++ b/pkgs/development/python-modules/stups-tokens/default.nix
@@ -22,6 +22,11 @@ buildPythonPackage rec {
     sha256 = "09z3l3xzdlwpivbi141gk1k0zd9m75mjwbdy81zc386rr9k8s0im";
   };
 
+  postPatch = ''
+    substituteInPlace tokens/__init__.py \
+      --replace-fail "__version__ = '0.8'" "__version__ = '${version}'"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ requests ];
