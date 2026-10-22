From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] multipath-tools: fix `tests` eval
Date: Thu, 22 Oct 2026 11:20:43 +0000
Message-ID: <577289.patch.614796474da2@nixpkgs.nixlore.dev>
In-Reply-To: <577289@nixpkgs.nixlore.dev>
References: <577289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577289/commits/614796474da2f6e5c3d497085dd52a4641e2a291
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails on` master` as:

```
$ nix build --no-link -f. multipath-tools.tests
error:
       … while evaluating the attribute 'iscsi-multipath-root'
         at pkgs/by-name/mu/multipath-tools/package.nix:74:43:
           73|
           74|   passthru.tests = { inherit (nixosTests) iscsi-multipath-root; };
             |                                           ^
           75|

       error: attribute 'iscsi-multipath-root' missing
       at pkgs/by-name/mu/multipath-tools/package.nix:74:43:
           73|
           74|   passthru.tests = { inherit (nixosTests) iscsi-multipath-root; };
             |                                           ^
           75|
```
---
 pkgs/by-name/mu/multipath-tools/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mu/multipath-tools/package.nix b/pkgs/by-name/mu/multipath-tools/package.nix
index 3d0a8371226a..9ee7bbaeeadb 100644
--- a/pkgs/by-name/mu/multipath-tools/package.nix
+++ b/pkgs/by-name/mu/multipath-tools/package.nix
@@ -71,8 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
-  passthru.tests = { inherit (nixosTests) iscsi-multipath-root; };
-
   meta = {
     description = "Tools for the Linux multipathing storage driver";
     homepage = "http://christophe.varoqui.free.fr/";
