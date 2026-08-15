From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.shtab: test with fish and zsh too
Date: Sat, 15 Aug 2026 16:07:53 +0000
Message-ID: <553025.patch.e802e67de45d@nixpkgs.nixlore.dev>
In-Reply-To: <553025@nixpkgs.nixlore.dev>
References: <553025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553025/commits/e802e67de45d548901068ea4f6438883b059d9d4
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shtab/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/shtab/default.nix b/pkgs/development/python-modules/shtab/default.nix
index 66409183b9d6..9e7d941391ac 100644
--- a/pkgs/development/python-modules/shtab/default.nix
+++ b/pkgs/development/python-modules/shtab/default.nix
@@ -7,6 +7,8 @@
   setuptools,
   setuptools-scm,
   bashInteractive,
+  fish,
+  zsh,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -28,8 +30,10 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     bashInteractive
+    fish
     pytestCheckHook
     pytest-cov-stub
+    zsh
   ];
 
   pythonImportsCheck = [ "shtab" ];
