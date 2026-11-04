From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.sigstore: unpin uv-build
Date: Wed, 04 Nov 2026 23:33:10 +0000
Message-ID: <583382.patch.2147073251c1@nixpkgs.nixlore.dev>
In-Reply-To: <583382@nixpkgs.nixlore.dev>
References: <583382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583382/commits/2147073251c1d70a35cdcd99ea81fff4e169f530
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sigstore/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/sigstore/default.nix b/pkgs/development/python-modules/sigstore/default.nix
index fed182d732f8..c1bde6218c26 100644
--- a/pkgs/development/python-modules/sigstore/default.nix
+++ b/pkgs/development/python-modules/sigstore/default.nix
@@ -41,6 +41,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-YpqkKyhgr8cZ3NxVGVmTkv1Wz+lqkBikHY4N2LVK/UI=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.12.0,<0.13.0' uv_build
+  '';
+
   build-system = [ uv-build ];
 
   pythonRelaxDeps = [
