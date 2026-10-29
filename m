From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailcap: fix `tests` eval
Date: Thu, 29 Oct 2026 21:42:54 +0000
Message-ID: <580695.patch.a18ef983b470@nixpkgs.nixlore.dev>
In-Reply-To: <580695@nixpkgs.nixlore.dev>
References: <580695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580695/commits/a18ef983b4706a41158672bd6ad104428fd5c032
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails in `master` as:

```
$ nix build --no-link -f. mailcap.tests
error:
       … while evaluating the attribute 'nginx-mime'
         at pkgs/by-name/ma/mailcap/package.nix:59:3:
           58|
           59|   passthru.tests.nginx-mime = nixosTests.nginx-mime;
             |   ^
           60|

       error: attribute 'nginx-mime' missing
       at pkgs/by-name/ma/mailcap/package.nix:59:31:
           58|
           59|   passthru.tests.nginx-mime = nixosTests.nginx-mime;
             |                               ^
           60|
```
---
 pkgs/by-name/ma/mailcap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mailcap/package.nix b/pkgs/by-name/ma/mailcap/package.nix
index 96428bde7317..78cb29c0ec79 100644
--- a/pkgs/by-name/ma/mailcap/package.nix
+++ b/pkgs/by-name/ma/mailcap/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     exec nix-update --version "$VERSION" "$@"
   '';
 
-  passthru.tests.nginx-mime = nixosTests.nginx-mime;
+  passthru.tests.nginx-mime = nixosTests.nginx.mainline.mime;
 
   __structuredAttrs = true;
 
