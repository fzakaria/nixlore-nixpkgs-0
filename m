From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pgformatter: auto update
Date: Sun, 14 Sep 2025 19:22:15 +0000
Message-ID: <442981.patch.e2c28e8c2699@nixpkgs.nixlore.dev>
In-Reply-To: <442981@nixpkgs.nixlore.dev>
References: <442981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442981/commits/e2c28e8c2699f3166d4391025d2e94eca20f0bf8
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgformatter/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pg/pgformatter/package.nix b/pkgs/by-name/pg/pgformatter/package.nix
index 6a70d626eece..bf5cb923c99b 100644
--- a/pkgs/by-name/pg/pgformatter/package.nix
+++ b/pkgs/by-name/pg/pgformatter/package.nix
@@ -4,6 +4,7 @@
   perlPackages,
   fetchFromGitHub,
   shortenPerlShebang,
+  nix-update-script,
 }:
 
 perlPackages.buildPerlPackage rec {
@@ -40,6 +41,8 @@ perlPackages.buildPerlPackage rec {
 
   doCheck = false;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "PostgreSQL SQL syntax beautifier that can work as a console program or as a CGI";
     homepage = "https://github.com/darold/pgFormatter";
