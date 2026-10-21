From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cryptography-vectors: unpin uv-build
Date: Wed, 21 Oct 2026 20:34:29 +0000
Message-ID: <576993.patch.3be4a324226d@nixpkgs.nixlore.dev>
In-Reply-To: <576993@nixpkgs.nixlore.dev>
References: <576993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576993/commits/3be4a324226d6867003ee0ddc46526329705d4cc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cryptography/vectors.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/cryptography/vectors.nix b/pkgs/development/python-modules/cryptography/vectors.nix
index 42ae35c663dc..345c0a3da589 100644
--- a/pkgs/development/python-modules/cryptography/vectors.nix
+++ b/pkgs/development/python-modules/cryptography/vectors.nix
@@ -13,6 +13,11 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/vectors";
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.7.19,<0.13.0' uv_build
+  '';
+
   build-system = [ uv-build ];
 
   # No tests included
