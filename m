From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.DBDOracle: fix darwin build
Date: Thu, 15 Oct 2026 13:33:37 +0000
Message-ID: <574460.patch.0acf0cb2740a@nixpkgs.nixlore.dev>
In-Reply-To: <574460@nixpkgs.nixlore.dev>
References: <574460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574460/commits/0acf0cb2740aa7ddb182787d15ec794dd4597742
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DBD-Oracle 1.83 adds an rpath to ORACLE_HOME on Oracle.bundle. This causes a duplicate path issue when `postBuild` makes `install_name_tool`
fail with "would duplicate path".

https://github.com/perl5-dbi/DBD-Oracle/pull/129

Assisted-by: Claude-Code
---
 pkgs/top-level/perl-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index adcc3d0b9898..737ac1905ad3 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -10116,9 +10116,6 @@ with self;
     ];
     propagatedBuildInputs = [ DBI ];
 
-    postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
-      install_name_tool -add_rpath "${pkgs.oracle-instantclient.lib}/lib" blib/arch/auto/DBD/Oracle/Oracle.bundle
-    '';
     meta = {
       description = "Oracle database driver for the DBI module";
       license = with lib.licenses; [
