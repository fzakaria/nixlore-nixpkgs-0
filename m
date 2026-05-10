From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycddl: fix build with python 3.14
Date: Sun, 10 May 2026 10:57:14 +0000
Message-ID: <518656.patch.5fbb08d2e1e3@nixpkgs.nixlore.dev>
In-Reply-To: <518656@nixpkgs.nixlore.dev>
References: <518656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518656/commits/5fbb08d2e1e3f18137cb90cc203ffad99d865796
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycddl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pycddl/default.nix b/pkgs/development/python-modules/pycddl/default.nix
index 6a332d0ee02e..1d01d14538dd 100644
--- a/pkgs/development/python-modules/pycddl/default.nix
+++ b/pkgs/development/python-modules/pycddl/default.nix
@@ -41,6 +41,8 @@ buildPythonPackage rec {
     hash = "sha256-cEpvkSqe/wRCxEajmM148jbo6a346x2t81pMRpKEJyE=";
   };
 
+  env.PYO3_USE_ABI3_FORWARD_COMPATIBILITY = 1;
+
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
