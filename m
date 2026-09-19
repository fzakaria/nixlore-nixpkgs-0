From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] nixos/typedb: run the integration test from console scripts
Date: Sat, 19 Sep 2026 23:13:24 +0000
Message-ID: <565068.patch.66d42893ca51@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/66d42893ca51631cfb6443d2a2b57776e9b47c2a
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non-interactive --command strings cannot terminate multiline TypeQL queries. Script blank lines provide the required terminators.
---
 nixos/tests/typedb.nix | 52 +++++++++++++++++++++++++-----------------
 1 file changed, 31 insertions(+), 21 deletions(-)

diff --git a/nixos/tests/typedb.nix b/nixos/tests/typedb.nix
index c95a4391ce71..2822b4629742 100644
--- a/nixos/tests/typedb.nix
+++ b/nixos/tests/typedb.nix
@@ -6,6 +6,32 @@
   pkgs,
   ...
 }:
+let
+  # Console `--command` executes each string as one non-interactive command,
+  # which cannot supply the empty-line terminator a transaction query needs.
+  # Use script files instead; their blank lines terminate each TypeQL query.
+  setupScript = pkgs.writeText "typedb-test-setup.tqls" ''
+    database create testdb
+    transaction schema testdb
+    define entity person, owns name; attribute name, value string;
+
+    commit
+    transaction write testdb
+    insert $p isa person, has name "ada";
+
+    commit
+    transaction read testdb
+    match $p isa person, has name $n; select $n;
+
+    close
+  '';
+  readScript = pkgs.writeText "typedb-test-read.tqls" ''
+    transaction read testdb
+    match $p isa person, has name $n; select $n;
+
+    close
+  '';
+in
 {
   name = "typedb";
 
@@ -23,33 +49,17 @@
 
     console = "typedb-console --address 127.0.0.1:1729 --tls-disabled --username admin --password password"
 
-    # Schema + write + read through the Console client. TypeQL variables
-    # stay inside single quotes so the guest shell passes `$p` and `$n`
-    # through unchanged.
-    out = server.succeed(
-        f"{console}"
-        " --command 'database create testdb'"
-        " --command 'transaction schema testdb'"
-        " --command 'define entity person, owns name; attribute name, value string;'"
-        " --command 'commit'"
-        " --command 'transaction write testdb'"
-        " --command 'insert $p isa person, has name \"ada\";'"
-        " --command 'commit'"
-        " --command 'transaction read testdb'"
-        " --command 'match $p isa person, has name $n; select $n;'"
-    )
-    assert "ada" in out, f"console query output should contain the inserted name: {out}"
+    # Schema + write + read through the Console client.
+    out = server.succeed(f"{console} --script ${setupScript}")
+    assert "Successfully committed transaction" in out, f"setup script should commit: {out}"
+    assert "ada" in out, f"setup script output should contain the inserted name: {out}"
 
     # Restart persistence: reboot, same query still answers.
     server.shutdown()
     server.start()
     server.wait_for_unit("typedb.service")
     server.wait_for_open_port(1729)
-    out = server.succeed(
-        f"{console}"
-        " --command 'transaction read testdb'"
-        " --command 'match $p isa person, has name $n; select $n;'"
-    )
+    out = server.succeed(f"{console} --script ${readScript}")
     assert "ada" in out, f"post-reboot query should still contain the inserted name: {out}"
   '';
 
