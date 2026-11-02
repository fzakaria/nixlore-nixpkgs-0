From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/55] nix-playground: use cacert setup hook
Date: Mon, 02 Nov 2026 06:19:55 +0000
Message-ID: <582104.patch.65e0f149e395@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/65e0f149e395454c21e7830774cee2e733a3b1b1
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-playground/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-playground/package.nix b/pkgs/by-name/ni/nix-playground/package.nix
index 8beb4f1a4438..51c7defac24d 100644
--- a/pkgs/by-name/ni/nix-playground/package.nix
+++ b/pkgs/by-name/ni/nix-playground/package.nix
@@ -36,9 +36,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "tests/acceptance/"
   ];
 
-  # Tests require certificates
-  # https://github.com/NixOS/nixpkgs/pull/72544#issuecomment-582674047
-  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  nativeBuildInputs = [ cacert ];
 
   pythonImportsCheck = [ "nix_playground" ];
 
