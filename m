From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/55] fnox: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:09 +0000
Message-ID: <582104.patch.7b53078da617@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/7b53078da61738755c02eb5d115909a35291c3b0
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fn/fnox/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/fn/fnox/package.nix b/pkgs/by-name/fn/fnox/package.nix
index 0a3ac6c3609c..e6bc6e37ce95 100644
--- a/pkgs/by-name/fn/fnox/package.nix
+++ b/pkgs/by-name/fn/fnox/package.nix
@@ -44,10 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [ cacert ];
 
-  env = {
-    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-    OPENSSL_NO_VENDOR = 1;
-  };
+  env.OPENSSL_NO_VENDOR = 1;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
