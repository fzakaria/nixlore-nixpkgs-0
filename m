From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docuseal.tests: fix the eval
Date: Mon, 13 Oct 2025 09:50:32 +0000
Message-ID: <451620.patch.300e0f70eb28@nixpkgs.nixlore.dev>
In-Reply-To: <451620@nixpkgs.nixlore.dev>
References: <451620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451620/commits/300e0f70eb289bd181668aaf2d32d38dfeaae5f5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix build --no-link -f. docuseal.tests
    error:
       … while evaluating the attribute 'docuseal-postgresql'
         at pkgs/by-name/do/docuseal/package.nix:121:28:
          120|     tests = {
          121|       inherit (nixosTests) docuseal-postgresql docuseal-sqlite;
             |                            ^
          122|     };

       error: attribute 'docuseal-postgresql' missing
       at pkgs/by-name/do/docuseal/package.nix:121:28:
          120|     tests = {
          121|       inherit (nixosTests) docuseal-postgresql docuseal-sqlite;
             |                            ^
          122|     };
---
 pkgs/by-name/do/docuseal/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/docuseal/package.nix b/pkgs/by-name/do/docuseal/package.nix
index fe9cd755e6d1..e161f5ea0708 100644
--- a/pkgs/by-name/do/docuseal/package.nix
+++ b/pkgs/by-name/do/docuseal/package.nix
@@ -118,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = {
-      inherit (nixosTests) docuseal-postgresql docuseal-sqlite;
+      inherit (nixosTests) docuseal-psql docuseal-sqlite;
     };
     updateScript = ./update.sh;
   };
