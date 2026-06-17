From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.pyhanko.testData: fix version in pyproject.toml
Date: Wed, 17 Jun 2026 20:52:34 +0000
Message-ID: <532778.patch.b29ec61921f7@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/b29ec61921f769e6aaf8a2ee0e24f915dd2327b5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhanko/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyhanko/default.nix b/pkgs/development/python-modules/pyhanko/default.nix
index 575cd470b4da..0b18e48eb38c 100644
--- a/pkgs/development/python-modules/pyhanko/default.nix
+++ b/pkgs/development/python-modules/pyhanko/default.nix
@@ -153,6 +153,10 @@ buildPythonPackage (finalAttrs: {
 
       build-system = [ setuptools ];
 
+      nativeBuildInputs = [
+        pyprojectVersionPatchHook
+      ];
+
       dependencies = [
         certomancer
         pyhanko-certvalidator
