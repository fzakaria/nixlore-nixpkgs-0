From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/48] python3Packages.flit-core: enable structuredAttrs, use finalAttrs
Date: Mon, 27 Jul 2026 10:42:30 +0000
Message-ID: <546248.patch.cfa8af6768ee@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/cfa8af6768eec6cd8e0a6affa08ec6d24a5cd411
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flit-core/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/flit-core/default.nix b/pkgs/development/python-modules/flit-core/default.nix
index bd48a212f19c..e5c34a1b1ea2 100644
--- a/pkgs/development/python-modules/flit-core/default.nix
+++ b/pkgs/development/python-modules/flit-core/default.nix
@@ -4,7 +4,7 @@
   flit,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "flit-core";
   inherit (flit) version;
   pyproject = true;
@@ -20,11 +20,13 @@ buildPythonPackage rec {
     inherit flit;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Distribution-building parts of Flit. See flit package for more information";
     homepage = "https://github.com/pypa/flit";
-    changelog = "https://github.com/pypa/flit/blob/${src.rev}/doc/history.rst";
+    changelog = "https://github.com/pypa/flit/blob/${finalAttrs.src.tag}/doc/history.rst";
     license = lib.licenses.bsd3;
     teams = [ lib.teams.python ];
   };
-}
+})
