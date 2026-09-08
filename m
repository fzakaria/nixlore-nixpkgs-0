From: "NCBlizzard" <173630231+NCBlizzard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] apollo: add NixOS module test and register it
Date: Tue, 08 Sep 2026 13:22:49 +0000
Message-ID: <561261.patch.6fc1c455ae1d@nixpkgs.nixlore.dev>
In-Reply-To: <561261@nixpkgs.nixlore.dev>
References: <561261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561261/commits/6fc1c455ae1de882a469ebe532c47696883f107e
X-GitHub-Login: AIBlizzard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a NixOS module test (nixos/tests/apollo.nix) that starts apollo in a real
X11 desktop session and verifies its endpoints (stream port 48010, config UI
47990) come up and the binary runs. Register it in all-tests.nix and expose it
as apollo.passthru.tests.apollo (the nixosTests by-name idiom, as in
sunshine/draupnir/send).

Assisted-by: Hermes Agent (Nous Research), Qwen 3.8
---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/apollo.nix             | 45 ++++++++++++++++++++++++++++++
 pkgs/by-name/ap/apollo/package.nix |  2 ++
 3 files changed, 48 insertions(+)
 create mode 100644 nixos/tests/apollo.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5b2eb1e4fc9d..422cbe313e3f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -287,6 +287,7 @@ in
   anuko-time-tracker = runTest ./anuko-time-tracker.nix;
   apcupsd = runTest ./apcupsd.nix;
   apfs = runTest ./apfs.nix;
+  apollo = runTest ./apollo.nix;
   apparmor = runTest ./apparmor;
   appliance-repart-image = runTest ./appliance-repart-image.nix;
   appliance-repart-image-verity-store = runTest ./appliance-repart-image-verity-store.nix;
diff --git a/nixos/tests/apollo.nix b/nixos/tests/apollo.nix
new file mode 100644
index 000000000000..d149a35e21b3
--- /dev/null
+++ b/nixos/tests/apollo.nix
@@ -0,0 +1,45 @@
+{ pkgs, lib, ... }:
+{
+  name = "apollo";
+
+  meta = {
+    maintainers = [ lib.maintainers.NCBlizzard ];
+    timeout = 600;
+  };
+
+  # Apollo is a Sunshine-derived game-stream host. This module test checks
+  # that the service starts in a real (X11) desktop session and that its
+  # network endpoints come up — the same approach as the sunshine test,
+  # without the OCR/pairing steps.
+  nodes.apollo = { config, pkgs, ... }: {
+    imports = [
+      ./common/x11.nix
+    ];
+
+    virtualisation.memorySize = 4096;
+
+    services.apollo = {
+      enable = true;
+      openFirewall = true;
+      settings = {
+        capture = "x11";
+        encoder = "software";
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    # The apollo service starts in the auto-logged-in graphical session and
+    # opens its base-port endpoints. 48010 is base (47989) + 21, the port the
+    # stream listens on; it only opens once the service is running.
+    apollo.wait_for_open_port(48010, "localhost")
+
+    # The configuration UI (base + 1) is reachable while the service is up.
+    apollo.wait_for_open_port(47990, "localhost")
+
+    # The packaged binary is present and runs.
+    apollo.succeed("${pkgs.apollo}/bin/apollo --help")
+  '';
+}
diff --git a/pkgs/by-name/ap/apollo/package.nix b/pkgs/by-name/ap/apollo/package.nix
index 4cc82fb8c40a..1573ce0eda27 100644
--- a/pkgs/by-name/ap/apollo/package.nix
+++ b/pkgs/by-name/ap/apollo/package.nix
@@ -10,6 +10,7 @@
   autoPatchelfHook,
   autoAddDriverRunpath,
   udevCheckHook,
+  nixosTests,
   # system deps
   boost,
   curl,
@@ -213,6 +214,7 @@ stdenv'.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = ./updater.sh;
+    tests = { inherit (nixosTests) apollo; };
   };
 
   meta = with lib; {
