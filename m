From: "Tim van Herpen" <tim@timvherpen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] nixosTests.turnstone: fix test and register
Date: Wed, 17 Jun 2026 10:04:19 +0000
Message-ID: <532604.patch.b56bfd213cc5@nixpkgs.nixlore.dev>
In-Reply-To: <532604@nixpkgs.nixlore.dev>
References: <532604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532604/commits/b56bfd213cc5401f427e19de72e0d68623fa0f34
X-GitHub-Login: TimvHerpen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/turnstone.nix | 12 +++++-------
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f321b6872c5a..046a81b8e11a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1915,5 +1915,6 @@ in
   zrepl = runTest ./zrepl.nix;
   zwave-js = runTest ./zwave-js.nix;
   zwave-js-ui = runTest ./zwave-js-ui.nix;
+  turnstone = runTest ./turnstone.nix;
   # keep-sorted end
 }
diff --git a/nixos/tests/turnstone.nix b/nixos/tests/turnstone.nix
index a04c02fa947f..750dd9f45e91 100644
--- a/nixos/tests/turnstone.nix
+++ b/nixos/tests/turnstone.nix
@@ -1,8 +1,7 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
-  {
-    name = "turnstone";
-    meta.maintainers = with lib.maintainers; [ timvherpen ];
+{ pkgs, lib, ... }:
+{
+  name = "turnstone";
+    # meta.maintainers = with lib.maintainers; [ timvherpen ];
 
     nodes.sqlite =
       { pkgs, ... }:
@@ -88,5 +87,4 @@ import ./make-test-python.nix (
       with subtest("postgresql: database exists"):
           postgresql.succeed("sudo -u postgres psql -lqt | grep -q turnstone")
     '';
-  }
-)
+}
