From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/patroni: use postgresql_18 in test
Date: Wed, 11 Nov 2026 11:44:30 +0000
Message-ID: <586683.patch.0945587af47d@nixpkgs.nixlore.dev>
In-Reply-To: <586683@nixpkgs.nixlore.dev>
References: <586683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586683/commits/0945587af47de104667a9e7575176aa35342e934
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/patroni.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/patroni.nix b/nixos/tests/patroni.nix
index 63f8413e41f9..6d2ebbd1b1a0 100644
--- a/nixos/tests/patroni.nix
+++ b/nixos/tests/patroni.nix
@@ -34,7 +34,7 @@ import ./make-test-python.nix (
 
           enable = true;
 
-          postgresqlPackage = pkgs.postgresql_14.withPackages (p: [ p.pg_safeupdate ]);
+          postgresqlPackage = pkgs.postgresql_15.withPackages (p: [ p.pg_safeupdate ]);
 
           scope = "cluster1";
           name = "node${toString (index + 1)}";
@@ -129,7 +129,7 @@ import ./make-test-python.nix (
       client =
         { pkgs, ... }:
         {
-          environment.systemPackages = [ pkgs.postgresql_14 ];
+          environment.systemPackages = [ pkgs.postgresql_15 ];
 
           networking.interfaces.eth1.ipv4.addresses = pkgs.lib.mkOverride 0 [
             {
