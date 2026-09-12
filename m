From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] invoice2data: add versionCheckHook, reactivate tests
Date: Sat, 12 Sep 2026 20:19:14 +0000
Message-ID: <562681.patch.08748a292f5d@nixpkgs.nixlore.dev>
In-Reply-To: <562681@nixpkgs.nixlore.dev>
References: <562681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562681/commits/08748a292f5dddb72ecb368b79ecca743d19b686
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/invoice2data/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/invoice2data/package.nix b/pkgs/by-name/in/invoice2data/package.nix
index 860ec7f9b44e..8bea63632449 100644
--- a/pkgs/by-name/in/invoice2data/package.nix
+++ b/pkgs/by-name/in/invoice2data/package.nix
@@ -6,6 +6,7 @@
   poppler-utils,
   python3,
   tesseract5,
+  versionCheckHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -48,8 +49,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     ])
   ];
 
-  # Tests fails even when ran manually on my ubuntu machine !!
-  doCheck = false;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   pythonImportsCheck = [
     "invoice2data"
