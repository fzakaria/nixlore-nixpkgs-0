From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python3Packages.syrupy: fix version in pyproject.toml
Date: Wed, 17 Jun 2026 20:51:53 +0000
Message-ID: <532778.patch.20f348252a33@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/20f348252a33b338ad28c722b56f6d86e51f4793
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/syrupy/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/syrupy/default.nix b/pkgs/development/python-modules/syrupy/default.nix
index c4f84e150699..84939fcf0ab4 100644
--- a/pkgs/development/python-modules/syrupy/default.nix
+++ b/pkgs/development/python-modules/syrupy/default.nix
@@ -5,6 +5,7 @@
   hatchling,
   hypothesis,
   pydantic,
+  pyprojectVersionPatchHook,
   pytest,
   pytest-xdist,
   invoke,
@@ -24,6 +25,11 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ hatchling ];
 
+  nativeBuildInputs = [
+    # the commit updating the version happens only after tagging
+    pyprojectVersionPatchHook
+  ];
+
   buildInputs = [ pytest ];
 
   nativeCheckInputs = [
