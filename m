From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/systemd-binfmt: chroot: Assert extra-sandbox-path == []
Date: Fri, 27 Feb 2026 05:13:31 +0000
Message-ID: <494593.patch.d3120123aa50@nixpkgs.nixlore.dev>
In-Reply-To: <494593@nixpkgs.nixlore.dev>
References: <494593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494593/commits/d3120123aa5088476378fb9ed53817648a92d974
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-binfmt.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/systemd-binfmt.nix b/nixos/tests/systemd-binfmt.nix
index 33d6cdf51de2..bab073954a9a 100644
--- a/nixos/tests/systemd-binfmt.nix
+++ b/nixos/tests/systemd-binfmt.nix
@@ -103,7 +103,12 @@ in
   chroot = makeTest {
     name = "systemd-binfmt-chroot";
     nodes.machine =
-      { pkgs, lib, ... }:
+      {
+        pkgs,
+        lib,
+        config,
+        ...
+      }:
       {
         boot.binfmt.emulatedSystems = [
           "aarch64-linux"
@@ -121,6 +126,13 @@ in
             echo 42 | chroot /tmp/chroot /yaml2json | grep 42
           '')
         ];
+
+        assertions = [
+          {
+            assertion = config.nix.settings.extra-sandbox-paths == [ ];
+            message = "Using binfmt_misc with static emulators, nix.settings.extra-sandbox-paths should be empty";
+          }
+        ];
       };
     testScript = ''
       machine.start()
