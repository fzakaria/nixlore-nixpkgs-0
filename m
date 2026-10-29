From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmodsecurity: fix `tests` eval
Date: Thu, 29 Oct 2026 21:21:41 +0000
Message-ID: <580685.patch.71dc38415742@nixpkgs.nixlore.dev>
In-Reply-To: <580685@nixpkgs.nixlore.dev>
References: <580685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580685/commits/71dc38415742b0601ed1520045c96a0fe8ada7d9
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails in `master` as:

```
$ nix build --no-link -f. libmodsecurity.tests
error:
       … while evaluating the attribute 'nginx-modsecurity'
         at pkgs/by-name/li/libmodsecurity/package.nix:100:5:
           99|   passthru.tests = {
          100|     nginx-modsecurity = nixosTests.nginx-modsecurity;
             |     ^
          101|   };

       error: attribute 'nginx-modsecurity' missing
       at pkgs/by-name/li/libmodsecurity/package.nix:100:25:
           99|   passthru.tests = {
          100|     nginx-modsecurity = nixosTests.nginx-modsecurity;
             |                         ^
          101|   };
```
---
 pkgs/by-name/li/libmodsecurity/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libmodsecurity/package.nix b/pkgs/by-name/li/libmodsecurity/package.nix
index 22fe832b6cce..30453ff1ccd9 100644
--- a/pkgs/by-name/li/libmodsecurity/package.nix
+++ b/pkgs/by-name/li/libmodsecurity/package.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   passthru.tests = {
-    nginx-modsecurity = nixosTests.nginx-modsecurity;
+    nginx-modsecurity = nixosTests.nginx.mainline.modsecurity;
   };
 
   meta = {
