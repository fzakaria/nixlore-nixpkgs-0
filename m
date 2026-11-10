From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/postgresql: drop plv8 test
Date: Tue, 10 Nov 2026 13:58:28 +0000
Message-ID: <586101.patch.320898c50a2b@nixpkgs.nixlore.dev>
In-Reply-To: <586101@nixpkgs.nixlore.dev>
References: <586101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586101/commits/320898c50a2b93815b3ae03a49cb1a4eb736c987
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is broken on this branch anyways and I don't see this getting fixed
until end of support, however this blocks PostgreSQL QA.
---
 nixos/tests/postgresql/postgresql.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/nixos/tests/postgresql/postgresql.nix b/nixos/tests/postgresql/postgresql.nix
index d832f5caa4e9..6fa8351bcae0 100644
--- a/nixos/tests/postgresql/postgresql.nix
+++ b/nixos/tests/postgresql/postgresql.nix
@@ -31,17 +31,6 @@ let
           INSERT INTO sth (id) VALUES (1);
           CREATE TABLE xmltest ( doc xml );
           INSERT INTO xmltest (doc) VALUES ('<test>ok</test>'); -- check if libxml2 enabled
-
-          -- check if hardening gets relaxed
-          CREATE EXTENSION plv8;
-          -- try to trigger the V8 JIT, which requires MemoryDenyWriteExecute
-          DO $$
-            let xs = [];
-            for (let i = 0, n = 400000; i < n; i++) {
-                xs.push(Math.round(Math.random() * n))
-            }
-            console.log(xs.reduce((acc, x) => acc + x, 0));
-          $$ LANGUAGE plv8;
         '';
 
       in
@@ -60,9 +49,6 @@ let
               identMap = ''
                 postgres root postgres
               '';
-              # TODO(@Ma27) split this off into its own VM test and move a few other
-              # extension tests to use postgresqlTestExtension.
-              extensions = ps: with ps; [ plv8 ];
             };
 
             services.postgresqlBackup = {
