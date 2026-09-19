From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] nixos/typedb: use Console 3 transaction syntax; fix test order
Date: Sat, 19 Sep 2026 23:13:23 +0000
Message-ID: <565068.patch.47e515028387@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/47e515028387e0633703d525bb20043a4a323835
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Console 3.x starts transactions as 'transaction TYPE DB'. Move the registered test to keep-sorted order.
---
 nixos/tests/all-tests.nix | 2 +-
 nixos/tests/typedb.nix    | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d65d08598126..9b0a5cc25931 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1531,11 +1531,11 @@ in
   tuptime = runTest ./tuptime.nix;
   turbovnc-headless-server = runTest ./turbovnc-headless-server.nix;
   turn-rs = runTest ./turn-rs.nix;
-  typedb = runTest ./typedb.nix;
   tusd = runTest ./tusd/default.nix;
   tuxguitar = runTest ./tuxguitar.nix;
   twingate = runTest ./twingate.nix;
   txredisapi = runTest ./txredisapi.nix;
+  typedb = runTest ./typedb.nix;
   typesense = runTest ./typesense.nix;
   tzupdate = runTest ./tzupdate.nix;
   ucarp = runTest ./ucarp.nix;
diff --git a/nixos/tests/typedb.nix b/nixos/tests/typedb.nix
index ba80587ece40..c95a4391ce71 100644
--- a/nixos/tests/typedb.nix
+++ b/nixos/tests/typedb.nix
@@ -29,13 +29,13 @@
     out = server.succeed(
         f"{console}"
         " --command 'database create testdb'"
-        " --command 'transaction testdb schema'"
+        " --command 'transaction schema testdb'"
         " --command 'define entity person, owns name; attribute name, value string;'"
         " --command 'commit'"
-        " --command 'transaction testdb write'"
+        " --command 'transaction write testdb'"
         " --command 'insert $p isa person, has name \"ada\";'"
         " --command 'commit'"
-        " --command 'transaction testdb read'"
+        " --command 'transaction read testdb'"
         " --command 'match $p isa person, has name $n; select $n;'"
     )
     assert "ada" in out, f"console query output should contain the inserted name: {out}"
@@ -47,7 +47,7 @@
     server.wait_for_open_port(1729)
     out = server.succeed(
         f"{console}"
-        " --command 'transaction testdb read'"
+        " --command 'transaction read testdb'"
         " --command 'match $p isa person, has name $n; select $n;'"
     )
     assert "ada" in out, f"post-reboot query should still contain the inserted name: {out}"
