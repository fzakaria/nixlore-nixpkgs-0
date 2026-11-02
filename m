From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/55] python3Packages.nvchecker: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:22 +0000
Message-ID: <582104.patch.3c86ff94655a@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/3c86ff94655acd8df74d74cd61eb9a616a16da75
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nvchecker/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nvchecker/default.nix b/pkgs/development/python-modules/nvchecker/default.nix
index 5fc9e3275336..0bb37dfb0e32 100644
--- a/pkgs/development/python-modules/nvchecker/default.nix
+++ b/pkgs/development/python-modules/nvchecker/default.nix
@@ -66,11 +66,8 @@ buildPythonPackage (finalAttrs: {
     git_dulwich = [ dulwich ];
   };
 
-  env = lib.optionalAttrs finalAttrs.doInstallCheck {
-    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-  };
-
   nativeCheckInputs = [
+    cacert
     flaky
     pytest-asyncio
     pytest-httpbin
