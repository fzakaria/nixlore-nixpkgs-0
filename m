From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cryptography.vectors: unpin uv-build
Date: Mon, 27 Apr 2026 14:49:51 +0000
Message-ID: <514058.patch.cb4c5b50109c@nixpkgs.nixlore.dev>
In-Reply-To: <514058@nixpkgs.nixlore.dev>
References: <514058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514058/commits/cb4c5b50109cdfc9c59835a4b1f06f47d3e15bed
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cryptography/vectors.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/cryptography/vectors.nix b/pkgs/development/python-modules/cryptography/vectors.nix
index 42ae35c663dc..2167e96f5fbe 100644
--- a/pkgs/development/python-modules/cryptography/vectors.nix
+++ b/pkgs/development/python-modules/cryptography/vectors.nix
@@ -13,6 +13,11 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/vectors";
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.7.19,<0.11.0" uv_build
+  '';
+
   build-system = [ uv-build ];
 
   # No tests included
