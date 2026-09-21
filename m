From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] monetdb: Fix test
Date: Mon, 21 Sep 2026 15:52:49 +0000
Message-ID: <565592.patch.32786bc01a43@nixpkgs.nixlore.dev>
In-Reply-To: <565592@nixpkgs.nixlore.dev>
References: <565592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565592/commits/32786bc01a4348910c36b1613a021ee3596ec658
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The database is already created by the service.
Root is now not allowed to create a database.
---
 nixos/tests/monetdb.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/tests/monetdb.nix b/nixos/tests/monetdb.nix
index 0ea2d2843635..29b1987616e8 100644
--- a/nixos/tests/monetdb.nix
+++ b/nixos/tests/monetdb.nix
@@ -62,8 +62,6 @@ in
   testScript = ''
     machine.start()
     machine.wait_for_unit("monetdb")
-    machine.succeed("monetdbd create mydbfarm")
-    machine.succeed("monetdbd start mydbfarm")
     machine.succeed("monetdb create voc")
     machine.succeed("monetdb release voc")
     machine.succeed("cp ${creds} ./.monetdb")
@@ -74,6 +72,5 @@ in
     machine.succeed("mclient -d voc ${vocData}/voc_dump.sql")
     assert "8131" in machine.succeed("mclient -d voc -s \"SELECT count(*) FROM voyages\"")
     assert "${onboardExpected}" in machine.succeed("mclient -d voc ${onboardPeople}")
-
   '';
 }
