From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.nixpkgs-xdg.{config,overlays}: init
Date: Tue, 04 Nov 2025 08:11:17 +0000
Message-ID: <458378.patch.cf8cc77bdf57@nixpkgs.nixlore.dev>
In-Reply-To: <458378@nixpkgs.nixlore.dev>
References: <458378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458378/commits/cf8cc77bdf57131ee950a902badb8738910157b8
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix   |  8 ++++++
 nixos/tests/nixpkgs-xdg.nix | 49 +++++++++++++++++++++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 nixos/tests/nixpkgs-xdg.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2c604f9f3bc2..4335b83b7228 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -19,6 +19,7 @@ let
   inherit (lib)
     isAttrs
     isFunction
+    genAttrs
     mapAttrs
     elem
     meta
@@ -1288,6 +1289,13 @@ in
   nixpkgs-config-allow-unfree-packages-and-predicate =
     pkgs.callPackage ../../pkgs/stdenv/generic/check-meta-test.nix
       { };
+  nixpkgs-xdg = genAttrs [ "config" "overlays" ] (
+    feature:
+    runTest {
+      imports = [ ./nixpkgs-xdg.nix ];
+      _module.args = { inherit feature; };
+    }
+  );
   nixseparatedebuginfod2 = runTest ./nixseparatedebuginfod2.nix;
   nmtrust = runTest ./nmtrust.nix;
   node-red = runTest ./node-red.nix;
diff --git a/nixos/tests/nixpkgs-xdg.nix b/nixos/tests/nixpkgs-xdg.nix
new file mode 100644
index 000000000000..73fc62205f66
--- /dev/null
+++ b/nixos/tests/nixpkgs-xdg.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  feature,
+  ...
+}:
+{
+  name = "xdg-impure-${feature}";
+  meta.maintainers = with lib.maintainers; [
+    acidbong
+  ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      nix.nixPath = lib.mkOrder 0 [
+        "nixpkgs=${lib.cleanSource pkgs.path}"
+      ];
+    };
+
+  testScript =
+    let
+      key = "xdgConfigHome";
+      finalKey = if (feature == "overlays") then key else "config.${key}";
+      settings = ''{{ ${key} = \"{path}\"; }}'';
+      finalSettings = if (feature == "config") then settings else "[(final: prev: ${settings})]";
+    in
+    /* py */ ''
+      xdg_configs = dict(unset="", default="~/.config", custom="~/.cfg")
+      yellow = "\033[0;33m"
+      bold = "\033[1m"
+      reset = "\033[0m"
+
+      machine.wait_for_unit("nix-daemon.socket")
+      for status, path in xdg_configs.items():
+          print(
+              f"{yellow}XDG_CONFIG_HOME is {bold}{status}{yellow} ({path or f"should default to {xdg_configs["default"]}"}){reset}"
+          )
+          machine.execute(f"mkdir -pv {path or xdg_configs["default"]}/nixpkgs")
+          machine.execute(
+              f"echo '${finalSettings}' > {path or xdg_configs["default"]}/nixpkgs/${feature}.nix"
+          )
+          pathFromNix = machine.succeed(
+              f"env XDG_CONFIG_HOME={path} nix-instantiate --eval -E '(import <nixpkgs> {{}}).${finalKey}'"
+          ).strip('"\n')
+          print(f"{bold}expected:{reset} '{path}'")
+          print(f"{bold}got:{reset} '{pathFromNix}'")
+          assert path == pathFromNix
+    '';
+}
