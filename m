From: "Nathan Gill" <nathan.j.gill@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.qutip: drop removed `setup.cfg` from postPatch
Date: Sun, 01 Mar 2026 19:32:08 +0000
Message-ID: <495590.patch.41f2fbf1986e@nixpkgs.nixlore.dev>
In-Reply-To: <495590@nixpkgs.nixlore.dev>
References: <495590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495590/commits/41f2fbf1986e38ba3131b245d3d993cdc3b43ca1
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove `setup.cfg` from `substituteInPlace` invocation, this file
    was removed in v5.2.2
---
 pkgs/development/python-modules/qutip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
index 4014c1310060..145a7410d8f3 100644
--- a/pkgs/development/python-modules/qutip/default.nix
+++ b/pkgs/development/python-modules/qutip/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   postPatch =
     # build-time constraint, used to ensure forward and backward compat
     ''
-      substituteInPlace pyproject.toml setup.cfg \
+      substituteInPlace pyproject.toml \
         --replace-fail "numpy>=2.0.0" "numpy"
     '';
 
