From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devpi-common: add missing dep packaging-legacy
Date: Thu, 10 Dec 2026 12:31:23 +0000
Message-ID: <600325.patch.682f47e04b96@nixpkgs.nixlore.dev>
In-Reply-To: <600325@nixpkgs.nixlore.dev>
References: <600325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600325/commits/682f47e04b96cb60941d0a6344ad9545b768649b
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, devpi-client fails `devpi upload foo.whl` with

```
ModuleNotFoundError: No module named 'packaging_legacy'
```
---
 pkgs/development/python-modules/devpi-common/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
index 25777bb64fe6..edcb6a037431 100644
--- a/pkgs/development/python-modules/devpi-common/default.nix
+++ b/pkgs/development/python-modules/devpi-common/default.nix
@@ -43,6 +43,7 @@ buildPythonPackage (finalAttrs: {
     lazy
     requests
     tomli
+    packaging-legacy
   ];
 
   nativeCheckInputs = [
