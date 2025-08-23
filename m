From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "froide: fix initdb not being in PATH"
Date: Sat, 23 Aug 2025 13:24:57 +0000
Message-ID: <436193.patch.3826354ada46@nixpkgs.nixlore.dev>
In-Reply-To: <436193@nixpkgs.nixlore.dev>
References: <436193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436193/commits/3826354ada46746c4099208e3553ff4943566ccd
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ae730b371bcd426f2e2aee4c532d3be76949d855.

The underlying issue was properly fixed in
https://github.com/NixOS/nixpkgs/pull/426704.
The commit this reverts was a temporary workaround.
---
 pkgs/by-name/fr/froide/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/froide/package.nix b/pkgs/by-name/fr/froide/package.nix
index e4cf9a7cbcc2..8b5e9ffc64d9 100644
--- a/pkgs/by-name/fr/froide/package.nix
+++ b/pkgs/by-name/fr/froide/package.nix
@@ -135,7 +135,7 @@ python.pkgs.buildPythonApplication rec {
   '';
 
   nativeCheckInputs = with python.pkgs; [
-    (postgresql.withPackages (p: [ p.postgis ])).out
+    (postgresql.withPackages (p: [ p.postgis ]))
     postgresqlTestHook
     pytest-django
     pytest-playwright
