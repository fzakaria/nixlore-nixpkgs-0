From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsLLVM.plasticscm-client-core: improve eval failure
Date: Fri, 26 Dec 2025 22:00:22 +0000
Message-ID: <474447.patch.f51f77aa3aa8@nixpkgs.nixlore.dev>
In-Reply-To: <474447@nixpkgs.nixlore.dev>
References: <474447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474447/commits/f51f77aa3aa8f1345ca80933d11fe5bde310f73c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails with uncatchable error:

    $ nix build --no-link -f. pkgsLLVM.plasticscm-client-core
    error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'plasticscm-client-core-11.0.16.9791'
         whose name attribute is located at pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'plasticscm-client-core-11.0.16.9791'
         at pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a set but found null: null

After the change it's a more typical `throw` failure:

    $ nix build --no-link -f. pkgsLLVM.plasticscm-client-core
    error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'plasticscm-client-core-11.0.16.9791'
         whose name attribute is located at pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'buildCommand' of derivation 'plasticscm-client-core-11.0.16.9791'
         at pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: can't satisfy 'libgcc.lib' attribute
---
 pkgs/by-name/pl/plasticscm-client-core/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plasticscm-client-core/package.nix b/pkgs/by-name/pl/plasticscm-client-core/package.nix
index a6bb4b0e78df..2a7073123872 100644
--- a/pkgs/by-name/pl/plasticscm-client-core/package.nix
+++ b/pkgs/by-name/pl/plasticscm-client-core/package.nix
@@ -25,7 +25,7 @@ buildFHSEnv {
     [
       # Dependencies from the Debian package
       glibc.out
-      libgcc.lib
+      (libgcc.lib or (throw "can't satisfy 'libgcc.lib' attribute"))
       libz
       krb5.lib
       lttng-ust.out
