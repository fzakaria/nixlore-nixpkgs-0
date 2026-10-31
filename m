From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] croc: fix passthrough tests
Date: Sat, 31 Oct 2026 14:49:32 +0000
Message-ID: <581426.patch.803adedfb58a@nixpkgs.nixlore.dev>
In-Reply-To: <581426@nixpkgs.nixlore.dev>
References: <581426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581426/commits/803adedfb58addc413c4451183eebebba12837cd
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both tests target a specific relay on purpose, so the local-relay path is
not what we want to exercise. Passing ``--no-local` on the sender disables
the ephemeral local relay and LAN discovery, forcing the transfer through
the relay under test and making the tests deterministic again.

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
(cherry picked from commit 4dd23d9a4a94271f861628a1cf7ae1779fa3d197)
---
 nixos/tests/croc.nix                      | 4 ++--
 pkgs/by-name/cr/croc/test-local-relay.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/croc.nix b/nixos/tests/croc.nix
index f5eec96d6cc3..571a64f736ba 100644
--- a/nixos/tests/croc.nix
+++ b/nixos/tests/croc.nix
@@ -12,8 +12,8 @@ in
   meta = with pkgs.lib.maintainers; {
     maintainers = [
       equirosa
-      SuperSandro2000
       ryan4yin
+      kaynetik
     ];
   };
 
@@ -45,7 +45,7 @@ in
     sender.execute("echo Hello World > testfile01.txt")
     sender.execute("echo Hello Earth > testfile02.txt")
     sender.execute(
-        "env CROC_SECRET=topSecret croc --pass ${pass} --relay relay send testfile01.txt testfile02.txt >&2 &"
+        "env CROC_SECRET=topSecret croc --pass ${pass} --relay relay send --no-local testfile01.txt testfile02.txt >&2 &"
     )
 
     # receive the testfiles and check them
diff --git a/pkgs/by-name/cr/croc/test-local-relay.nix b/pkgs/by-name/cr/croc/test-local-relay.nix
index f0a66fcaba82..a9d0b36455db 100644
--- a/pkgs/by-name/cr/croc/test-local-relay.nix
+++ b/pkgs/by-name/cr/croc/test-local-relay.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
 
     # start sender in background
     MSG="See you later, alligator!"
-    croc --relay localhost:11111 send --code correct-horse-battery-staple --text "$MSG" &
+    croc --relay localhost:11111 send --no-local --code correct-horse-battery-staple --text "$MSG" &
 
     # wait for things to settle
     sleep 1
