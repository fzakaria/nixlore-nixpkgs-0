From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cryptolyzer: remove python bytecode from package
Date: Wed, 17 Sep 2025 13:01:13 +0000
Message-ID: <443734.patch.ed45aa092a07@nixpkgs.nixlore.dev>
In-Reply-To: <443734@nixpkgs.nixlore.dev>
References: <443734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443734/commits/ed45aa092a079672a2decb6718553c0bcdedb897
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove `__pycache__` directories:

```
./result/lib/python3.13/site-packages/tools/__pycache__
./result/lib/python3.13/site-packages/cryptolyzer/common/__pycache__
./result/lib/python3.13/site-packages/cryptolyzer/dnsrec/__pycache__
./result/lib/python3.13/site-packages/cryptolyzer/hassh/__pycache__
./result/lib/python3.13/site-packages/cryptolyzer/ssh/__pycache__
./result/lib/python3.13/site-packages/cryptolyzer/tls/__pycache__
./result/lib/python3.13/site-packages/cryptolyzer/ja3/__pycache__
./result/lib/python3.13/site-packages/cryptolyzer/httpx/__pycache__
./result/lib/python3.13/site-packages/cryptolyzer/__pycache__
```
---
 pkgs/development/python-modules/cryptolyzer/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
index 917990075ff0..c927696f8e90 100644
--- a/pkgs/development/python-modules/cryptolyzer/default.nix
+++ b/pkgs/development/python-modules/cryptolyzer/default.nix
@@ -59,6 +59,14 @@ buildPythonPackage rec {
   # Tests require networking
   doCheck = false;
 
+  postInstall = ''
+    find $out -name "__pycache__" -type d | xargs rm -rv
+
+    # Prevent creating more binary byte code later (e.g. during
+    # pythonImportsCheck)
+    export PYTHONDONTWRITEBYTECODE=1
+  '';
+
   pythonImportsCheck = [ "cryptolyzer" ];
 
   meta = {
