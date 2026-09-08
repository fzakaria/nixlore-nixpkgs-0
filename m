From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/tests/containers-eval: init + improve error messages
Date: Tue, 08 Sep 2026 11:16:21 +0000
Message-ID: <561227.patch.b3f4821490c1@nixpkgs.nixlore.dev>
In-Reply-To: <561227@nixpkgs.nixlore.dev>
References: <561227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561227/commits/b3f4821490c183ef3fd3d1cc6f7d3611646077e0
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualisation/nixos-containers.nix       |  3 +-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/containers-eval.nix               | 81 +++++++++++++++++++
 3 files changed, 84 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/containers-eval.nix

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index f044b7036c26..e8d3f26feee2 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -1014,6 +1014,7 @@ in
             hostNixSocketIsDisabled
             ;
 
+          # Tested in: nixos/tests/containers-eval.nix
           mapper =
             name:
             { cfg, opt }:
@@ -1030,7 +1031,7 @@ in
                   && cfg.config.nix.enable
                   && cfg.config.nix.daemon.enable
                 )
-                "${options.containers}.${strings.escapeNixIdentifier name} requires a Nix daemon but the host does not provide it, as ${hostNixSocketIsDisabled}";
+                "${options.containers}.${strings.escapeNixIdentifier name} has nix.daemon.enable = true, but the host does not provide a nix daemon socket, as ${hostNixSocketIsDisabled}. Disable nix.daemon.enable in the container, or enable the daemon on the host.";
         in
         (lib.concatMap
           # This could be done in mapper but causes a reformat
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c06783aefafb..25f0dd5eca01 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -466,6 +466,7 @@ in
   containers-bridge = runTest ./containers-bridge.nix;
   containers-custom-pkgs = runTest ./containers-custom-pkgs.nix;
   containers-ephemeral = runTest ./containers-ephemeral.nix;
+  containers-eval = import ./containers-eval.nix { inherit pkgs; };
   containers-extra_veth = runTest ./containers-extra_veth.nix;
   containers-gateway = runTest ./containers-gateway.nix;
   containers-hosts = runTest ./containers-hosts.nix;
diff --git a/nixos/tests/containers-eval.nix b/nixos/tests/containers-eval.nix
new file mode 100644
index 000000000000..d7dfe0693aef
--- /dev/null
+++ b/nixos/tests/containers-eval.nix
@@ -0,0 +1,81 @@
+# Given a Nixpkgs, `assert` relevant properties of NixOS container evaluation
+# that aren't exercised by the test framework, such as checking the `assertions`,
+# which makes `toplevel` invalid.
+#
+# Run tests with:
+#   nix-build -A nixosTests.containers-eval
+{
+  pkgs,
+  lib ? pkgs.lib,
+}:
+
+let
+  inherit (lib) concatMap optionals;
+
+  test = rec {
+    nixos =
+      m:
+      pkgs.nixos {
+        imports = [ m ];
+        boot.loader.grub.enable = false;
+        fileSystems."/".device = "bogus";
+        fileSystems."/".fsType = "bogusfs";
+        system.stateVersion = lib.trivial.release;
+      };
+
+    # we'd rather have all messages ready for display than show thunks and length mismatch
+    deepSeqId = a: builtins.deepSeq a a;
+
+    assertionMessages =
+      configuration:
+      deepSeqId (
+        concatMap (ass: optionals (!ass.assertion) [ ass.message ]) configuration.config.assertions
+      );
+
+    flakeContainerOnHostWithoutNix = nixos {
+      nix.enable = false;
+      containers.foo.flake = "github:NixOS/fake-repo";
+
+      # - Does not need nix for startup like flake.
+      # - We can't know whether it needs a socket, so we just let this pass.
+      # So via_path should eval without assertions.
+      containers.via_path.path = "/nix/var/nix/profiles/per-container/foo";
+    };
+
+    flakeContainerOnHostWithoutNixDaemon = nixos {
+      nix.daemon.enable = false;
+
+      # This should eval fine. The host needs nix, but we can't know now whether
+      # the specified container needs a nix daemon socket.
+      containers.foo.flake = "github:NixOS/fake-repo";
+
+      # This container does not disable its daemon socket, so this could be a
+      # problem and we should report it.
+      containers.bar.config = {
+      };
+    };
+
+    conflictingNetwork = nixos {
+      containers.foo.networkNamespace = "/foons";
+      containers.foo.interfaces = [ "veth67" ];
+      containers.foo.config = { };
+    };
+
+    result =
+      assert
+        assertionMessages flakeContainerOnHostWithoutNix == [
+          "containers.foo.flake is defined, so the container is built with nix on the host, but nix.enable is disabled"
+        ];
+      assert
+        assertionMessages flakeContainerOnHostWithoutNixDaemon == [
+          "containers.bar has nix.daemon.enable = true, but the host does not provide a nix daemon socket, as host option nix.daemon.enable is disabled. Disable nix.daemon.enable in the container, or enable the daemon on the host."
+        ];
+      assert
+        assertionMessages conflictingNetwork == [
+          "containers.foo.networkNamespace is mutally exclusive to containers.foo.privateNetwork and containers.foo.interfaces."
+        ];
+
+      pkgs.emptyFile // { details = test; };
+  };
+in
+test.result
