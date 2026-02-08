From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.py-evm: ignore deprecation warnings
Date: Sun, 08 Feb 2026 13:21:04 +0000
Message-ID: <488331.patch.94131c9b3e05@nixpkgs.nixlore.dev>
In-Reply-To: <488331@nixpkgs.nixlore.dev>
References: <488331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488331/commits/94131c9b3e0554ad981b36bb47d047fb0df68a03
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-evm/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/py-evm/default.nix b/pkgs/development/python-modules/py-evm/default.nix
index 9b78ea9c6180..c3aa5f9f4607 100644
--- a/pkgs/development/python-modules/py-evm/default.nix
+++ b/pkgs/development/python-modules/py-evm/default.nix
@@ -59,6 +59,11 @@ buildPythonPackage rec {
   ]
   ++ eth-hash.optional-dependencies.pycryptodome;
 
+  pytestFlags = [
+    # 'asyncio.iscoroutinefunction' is deprecated and slated for removal in Python 3.16; use inspect.iscoroutinefunction() instead
+    "-Wignore::DeprecationWarning"
+  ];
+
   disabledTests = [
     # side-effect: runs pip online check and is blocked by sandbox
     "test_install_local_wheel"
