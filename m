From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pythonMetadataCheckHook: also check applications
Date: Tue, 10 Nov 2026 17:57:21 +0000
Message-ID: <586294.patch.fb280824e3bd@nixpkgs.nixlore.dev>
In-Reply-To: <586294@nixpkgs.nixlore.dev>
References: <586294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586294/commits/fb280824e3bd2b34b52042207d52f50dfb5720f9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 87b7b31f657c..b7884e6c5e9c 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -354,8 +354,6 @@ lib.extendMkDerivation {
           (
             finalAttrs ? "pname"
             && finalAttrs ? "version"
-            # We don't care about the METADATA of Python applications.
-            && isPythonModule finalAttrs.passthru
             # METADATA is unlikely to be correct if pyproject is false or null.
             && pyproject == true
             && !isBootstrapPackage
