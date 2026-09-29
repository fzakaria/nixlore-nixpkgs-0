From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixosTests.syncthing-no-settings: test service
Date: Tue, 29 Sep 2026 12:45:07 +0000
Message-ID: <568245.patch.1fa65aa6f97d@nixpkgs.nixlore.dev>
In-Reply-To: <568245@nixpkgs.nixlore.dev>
References: <568245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568245/commits/1fa65aa6f97dd00e72c3be2c92dfaf73b423b0d7
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running the syncthing-no-settings test, check that the Syncthing
service correctly starts, and therefore the reason there is no NixOS
config unit isn't because Syncthing is entirely absent.
---
 nixos/tests/syncthing/no-settings.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/syncthing/no-settings.nix b/nixos/tests/syncthing/no-settings.nix
index 87c9a557819f..2797e104ef6a 100644
--- a/nixos/tests/syncthing/no-settings.nix
+++ b/nixos/tests/syncthing/no-settings.nix
@@ -14,6 +14,7 @@
   #
   testScript = # python
     ''
+      a.wait_for_unit("syncthing.service")
       a.succeed("systemctl list-unit-files | awk '$1 == \"syncthing-init.service\" {exit 1;}'")
     '';
 }
