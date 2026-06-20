From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inject: 5.3.0-unstable-2026-01-05 -> 5.4.0
Date: Sat, 20 Jun 2026 15:45:14 +0000
Message-ID: <533643.patch.01408971cf3e@nixpkgs.nixlore.dev>
In-Reply-To: <533643@nixpkgs.nixlore.dev>
References: <533643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533643/commits/01408971cf3ed91b5a5348843112e1e64926a7bf
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inject/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/inject/default.nix b/pkgs/development/python-modules/inject/default.nix
index 50e2d5c8352e..80e13c306ca4 100644
--- a/pkgs/development/python-modules/inject/default.nix
+++ b/pkgs/development/python-modules/inject/default.nix
@@ -9,20 +9,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "inject";
-  version = "5.3.0-unstable-2026-01-05";
+  version = "5.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ivankorobkov";
     repo = "python-inject";
-    rev = "2ca60abc5370cd91d87e5a21ac373d0ca710f76d";
-    hash = "sha256-FumossBUGwp1XxWthx3gpIietvZsmPpkd52y9jjVKjQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ITnqTGCOPLzATisAcPi52cpxsm9/Adj/Xb53jd18IWo=";
   };
 
-  env.SETUPTOOLS_SCM_PRETEND_VERSION =
-    assert lib.hasInfix "unstable" finalAttrs.version;
-    builtins.head (lib.splitString "-" finalAttrs.version);
-
   build-system = [
     hatchling
     hatch-vcs
@@ -37,7 +33,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python dependency injection framework";
     homepage = "https://github.com/ivankorobkov/python-inject";
-    changelog = "https://github.com/ivankorobkov/python-inject/blob/${finalAttrs.src.rev}/CHANGES.md";
+    changelog = "https://github.com/ivankorobkov/python-inject/blob/${finalAttrs.src.tag}/CHANGES.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ PerchunPak ];
   };
