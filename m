From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/55] gallia: use cacert setup hook
Date: Mon, 02 Nov 2026 06:19:45 +0000
Message-ID: <582104.patch.a72a69536531@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/a72a69536531509a78c46cea91c43d26e8926cf1
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gallia/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gallia/package.nix b/pkgs/by-name/ga/gallia/package.nix
index c204d17a6ec3..098f41c3f16f 100644
--- a/pkgs/by-name/ga/gallia/package.nix
+++ b/pkgs/by-name/ga/gallia/package.nix
@@ -32,7 +32,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     zstandard
   ];
 
-  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  nativeBuildInputs = [ cacert ];
 
   nativeCheckInputs =
     with python3.pkgs;
