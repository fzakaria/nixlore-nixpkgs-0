From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] compare50: fix build error
Date: Sun, 13 Sep 2026 10:39:14 +0000
Message-ID: <562849.patch.8dbf93ccf64e@nixpkgs.nixlore.dev>
In-Reply-To: <562849@nixpkgs.nixlore.dev>
References: <562849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562849/commits/8dbf93ccf64eba6fc3e0d01cd961ebc74f891c3a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/compare50/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/compare50/package.nix b/pkgs/by-name/co/compare50/package.nix
index a486c3892a38..a0b697dcd1f5 100644
--- a/pkgs/by-name/co/compare50/package.nix
+++ b/pkgs/by-name/co/compare50/package.nix
@@ -23,6 +23,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # auto included in current python version, no install needed
     substituteInPlace setup.py --replace-fail \
       'importlib' ' '
+    # Fix "AttributeError: module 'importlib' has no attribute 'resources'"
+    substituteInPlace compare50/passes.py \
+      --replace-fail "import importlib" "import importlib, importlib.resources"
   '';
 
   build-system = [
