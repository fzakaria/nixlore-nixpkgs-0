From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] unrar-wrapper: migrate to pyproject
Date: Thu, 25 Jun 2026 14:15:31 +0000
Message-ID: <535288.patch.efe00033e89c@nixpkgs.nixlore.dev>
In-Reply-To: <535288@nixpkgs.nixlore.dev>
References: <535288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535288/commits/efe00033e89c285a0a91a5c6d2fe9736402d15ea
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unrar-wrapper/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unrar-wrapper/package.nix b/pkgs/by-name/un/unrar-wrapper/package.nix
index be377311d30c..a2fd05464733 100644
--- a/pkgs/by-name/un/unrar-wrapper/package.nix
+++ b/pkgs/by-name/un/unrar-wrapper/package.nix
@@ -8,7 +8,7 @@
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "unrar-wrapper";
   version = "1.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -19,6 +19,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     sha256 = "sha256-HjrUif8MrbtLjRQMAPZ/Y2o43rGSDj0HHY4fZQfKz5w=";
   };
 
+  build-system = [
+    python3Packages.setuptools
+  ];
+
   makeWrapperArgs = [
     "--prefix"
     "PATH"
