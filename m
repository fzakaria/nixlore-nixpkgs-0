From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.scx-loader: init
Date: Sat, 23 May 2026 20:52:04 +0000
Message-ID: <523462.patch.62e65ad348ef@nixpkgs.nixlore.dev>
In-Reply-To: <523462@nixpkgs.nixlore.dev>
References: <523462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523462/commits/62e65ad348efac9cb36b7496527ad50fb639b8ae
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/scx/loader.nix             | 20 ++++++++++++++++++++
 pkgs/by-name/sc/scx-loader/package.nix |  6 +++++-
 3 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/scx/loader.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fa2faafc5054..543e9fd481b6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1493,6 +1493,7 @@ in
   scion-freestanding-deployment = runTest ./scion/freestanding-deployment;
   scrutiny = runTest ./scrutiny.nix;
   scx = runTest ./scx/default.nix;
+  scx-loader = runTest ./scx/loader.nix;
   sddm = import ./sddm.nix { inherit runTest; };
   sdl3 = runTest ./sdl3.nix;
   searx = runTest ./searx.nix;
diff --git a/nixos/tests/scx/loader.nix b/nixos/tests/scx/loader.nix
new file mode 100644
index 000000000000..236e84017be6
--- /dev/null
+++ b/nixos/tests/scx/loader.nix
@@ -0,0 +1,20 @@
+{ pkgs, lib, ... }:
+
+{
+  name = "scx-loader";
+  meta.maintainers = with lib.maintainers; [ ccicnce113424 ];
+
+  nodes.machine = {
+    boot.kernelPackages = pkgs.linuxPackages_latest;
+    services.scx-loader = {
+      enable = true;
+      config.default_sched = "scx_bpfland";
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    output = machine.succeed("scxctl get").strip()
+    assert output == "running Bpfland in Auto mode", f"Unexpected scxctl output: {output!r}"
+  '';
+}
diff --git a/pkgs/by-name/sc/scx-loader/package.nix b/pkgs/by-name/sc/scx-loader/package.nix
index c496eeac6bb4..1e2a932bd164 100644
--- a/pkgs/by-name/sc/scx-loader/package.nix
+++ b/pkgs/by-name/sc/scx-loader/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   lib,
   nix-update-script,
+  nixosTests,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scx-loader";
@@ -36,7 +37,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "/usr/bin/scx_loader" "$out/bin/scx_loader"
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) scx-loader; };
+  };
 
   meta = {
     mainProgram = "scxctl";
