From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/man-db: create empty cache output
Date: Thu, 16 Jul 2026 16:30:22 +0000
Message-ID: <542640.patch.34728245c197@nixpkgs.nixlore.dev>
In-Reply-To: <542640@nixpkgs.nixlore.dev>
References: <542640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542640/commits/34728245c19790eac78117340c6cc282ce9fc28a
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mandb does not create its target directory when there are no manual pages to index, leaving the derivation without its declared output.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 nixos/modules/misc/man-db.nix |  1 +
 nixos/tests/man.nix           | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
index 9fd686c43db1..96dfc1dbc532 100644
--- a/nixos/modules/misc/man-db.nix
+++ b/nixos/modules/misc/man-db.nix
@@ -89,6 +89,7 @@ in
                     preferLocalBuild = true;
                   }
                   ''
+                    mkdir -p "$out"
                     echo "MANDB_MAP ${cfg.manualPages}/share/man $out" > man.conf
                     mandb -C man.conf -pscq
                   ''
diff --git a/nixos/tests/man.nix b/nixos/tests/man.nix
index 69881acac0f7..dff5a93cab08 100644
--- a/nixos/tests/man.nix
+++ b/nixos/tests/man.nix
@@ -7,6 +7,10 @@ let
 
   machineNames = map machineSafe manImplementations;
 
+  emptyManualPages = pkgs.runCommand "empty-man-pages" { } ''
+    mkdir -p "$out/share/man"
+  '';
+
   makeConfig = useImpl: {
     # Note: mandoc currently can't index symlinked section directories.
     # So if a man section comes from one package exclusively (e. g.
@@ -47,12 +51,27 @@ in
       name = machineSafe i;
       value = makeConfig i;
     }) manImplementations
+    ++ [
+      {
+        name = "empty_man_db_cache";
+        value.documentation.man = {
+          enable = true;
+          cache.enable = true;
+          man-db.manualPages = emptyManualPages;
+        };
+      }
+    ]
   );
 
   testScript = ''
     import re
     start_all()
 
+    with subtest("Test empty build-time man-db cache"):
+      empty_man_db_cache.succeed(
+        "test -d $(grep '^MANDB_MAP ' /etc/man_db.conf | cut -d' ' -f3)"
+      )
+
     def match_man_k(page, section, haystack):
       """
       Check if the man page {page}({section}) occurs in
