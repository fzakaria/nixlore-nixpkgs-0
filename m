From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cryptoparser: remove python bytecode from package
Date: Wed, 17 Sep 2025 12:30:02 +0000
Message-ID: <443724.patch.71e5534ac5aa@nixpkgs.nixlore.dev>
In-Reply-To: <443724@nixpkgs.nixlore.dev>
References: <443724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443724/commits/71e5534ac5aad2ca6445e22b906c94106b7d130e
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove `__pycache__` directories:

```
./result/lib/python3.13/site-packages/cryptoparser/common/__pycache__
./result/lib/python3.13/site-packages/cryptoparser/dnsrec/__pycache__
./result/lib/python3.13/site-packages/cryptoparser/ssh/__pycache__
./result/lib/python3.13/site-packages/cryptoparser/tls/__pycache__
./result/lib/python3.13/site-packages/cryptoparser/httpx/__pycache__
./result/lib/python3.13/site-packages/cryptoparser/__pycache__
```
---
 pkgs/development/python-modules/cryptoparser/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/cryptoparser/default.nix b/pkgs/development/python-modules/cryptoparser/default.nix
index ad87757592ee..3535b79d30d1 100644
--- a/pkgs/development/python-modules/cryptoparser/default.nix
+++ b/pkgs/development/python-modules/cryptoparser/default.nix
@@ -42,6 +42,14 @@ buildPythonPackage rec {
     urllib3
   ];
 
+  postInstall = ''
+    find $out -name "__pycache__" -type d | xargs rm -rv
+
+    # Prevent creating more binary byte code later (e.g. during
+    # pythonImportsCheck)
+    export PYTHONDONTWRITEBYTECODE=1
+  '';
+
   pythonImportsCheck = [ "cryptoparser" ];
 
   meta = with lib; {
