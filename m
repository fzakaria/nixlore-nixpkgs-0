From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/55] redlib: use cacert setup hook
Date: Mon, 02 Nov 2026 06:19:59 +0000
Message-ID: <582104.patch.07695e7dde3d@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/07695e7dde3df5b5f9101bdc20b1ec517154b8e4
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redlib/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/redlib/package.nix b/pkgs/by-name/re/redlib/package.nix
index 0520efa884e9..93264079f7c3 100644
--- a/pkgs/by-name/re/redlib/package.nix
+++ b/pkgs/by-name/re/redlib/package.nix
@@ -60,9 +60,7 @@ rustPlatform.buildRustPackage {
     "--skip=oauth::test_mobile_spoof_backend"
   ];
 
-  env = {
-    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-  };
+  nativeBuildInputs = [ cacert ];
 
   passthru = {
     tests = nixosTests.redlib;
