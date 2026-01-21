From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php8{2,3,4}Extensions.memprof: use judy correctly
Date: Wed, 21 Jan 2026 11:23:56 +0000
Message-ID: <482252.patch.596390832b62@nixpkgs.nixlore.dev>
In-Reply-To: <482252@nixpkgs.nixlore.dev>
References: <482252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482252/commits/596390832b62e34ebd79926753c523db993a3571
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/memprof/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/memprof/default.nix b/pkgs/development/php-packages/memprof/default.nix
index 3834fd396ba7..9538529a680d 100644
--- a/pkgs/development/php-packages/memprof/default.nix
+++ b/pkgs/development/php-packages/memprof/default.nix
@@ -19,7 +19,12 @@ buildPecl {
     hash = "sha256-gq+txAU2Fw+Zm1aIu0lwPUHRqtccNcHFpp0fm3f7BnQ=";
   };
 
-  configureFlags = [ "--with-judy-dir=${judy}" ];
+  buildInputs = [
+    judy
+  ];
+  configureFlags = [
+    "--with-judy-dir=${lib.getDev judy}"
+  ];
 
   doCheck = true;
 
