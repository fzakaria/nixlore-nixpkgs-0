From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/61] nixos/test-driver: Drop systemd stage 1 assertion
Date: Mon, 12 Oct 2026 01:05:45 +0000
Message-ID: <573038.patch.f080cc6ccd07@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/f080cc6ccd079c39b90a99bb5d3e390a4fe283bb
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 3 +--
 nixos/modules/testing/test-instrumentation.nix            | 6 ------
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 596627a79491..870754e822f3 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1558,8 +1558,7 @@ class QemuMachine(BaseMachine):
     def switch_root(self) -> None:
         """
         Transition from stage 1 to stage 2. This requires the
-        machine to be configured with `testing.initrdBackdoor = true`
-        and `boot.initrd.systemd.enable = true`.
+        machine to be configured with `testing.initrdBackdoor = true`.
         """
         self.wait_for_unit("initrd.target")
         self.execute(
diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index 47890479a4c9..441b84591fc0 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -105,12 +105,6 @@ in
   config = {
 
     assertions = [
-      {
-        assertion = cfg.initrdBackdoor -> config.boot.initrd.systemd.enable;
-        message = ''
-          `testing.initrdBackdoor` requires `boot.initrd.systemd.enable` to be enabled.
-        '';
-      }
       {
         assertion = config.boot.isContainer -> !cfg.backdoor;
         message = ''
