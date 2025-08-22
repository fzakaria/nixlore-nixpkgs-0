From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] nixos/tests/systemd-shutdown: Explicit systemdStage1 arg
Date: Fri, 22 Aug 2025 05:45:27 +0000
Message-ID: <435781.patch.8a6ac4af8d43@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781/commits/8a6ac4af8d4301a0aac6e582627abeae997a85f9
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        | 5 ++++-
 nixos/tests/systemd-shutdown.nix | 2 --
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 02f1fd0e5583..99c897c23bbe 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1608,7 +1608,10 @@ in
   systemd-pstore = runTest ./systemd-pstore.nix;
   systemd-repart = handleTest ./systemd-repart.nix { };
   systemd-resolved = runTest ./systemd-resolved.nix;
-  systemd-shutdown = runTest ./systemd-shutdown.nix;
+  systemd-shutdown = runTest {
+    imports = [ ./systemd-shutdown.nix ];
+    _module.args.systemdStage1 = false;
+  };
   systemd-ssh-proxy = runTest ./systemd-ssh-proxy.nix;
   systemd-sysupdate = runTest ./systemd-sysupdate.nix;
   systemd-sysusers-immutable = runTest ./systemd-sysusers-immutable.nix;
diff --git a/nixos/tests/systemd-shutdown.nix b/nixos/tests/systemd-shutdown.nix
index 827cbac300d8..7439c9331182 100644
--- a/nixos/tests/systemd-shutdown.nix
+++ b/nixos/tests/systemd-shutdown.nix
@@ -11,8 +11,6 @@ in
   name = "systemd-shutdown";
   meta.maintainers = with lib.maintainers; [ das_j ];
 
-  _module.args.systemdStage1 = lib.mkDefault false;
-
   nodes.machine = {
     imports = [ ../modules/profiles/minimal.nix ];
     systemd.shutdownRamfs.contents."/etc/systemd/system-shutdown/shutdown-message".source =
