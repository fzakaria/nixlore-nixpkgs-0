From: "KaoriLovesCakes" <self.bqnguyen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kanata.services.default: add test
Date: Wed, 25 Feb 2026 14:33:17 +0000
Message-ID: <494052.patch.95892d922b2e@nixpkgs.nixlore.dev>
In-Reply-To: <494052@nixpkgs.nixlore.dev>
References: <494052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494052/commits/95892d922b2ecd1762ce970c3fa717205d6f016a
X-GitHub-Login: KaoriLovedCakes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix |  5 +++
 nixos/tests/all-tests.nix       |  1 +
 nixos/tests/kanata-modular.nix  | 58 +++++++++++++++++++++++++++++++++
 3 files changed, 64 insertions(+)
 create mode 100644 nixos/tests/kanata-modular.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 07748eb80747..f97f994e6d02 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13573,6 +13573,11 @@
     githubId = 56224949;
     name = "Mia Kanashi";
   };
+  kaorilovescakes = {
+    name = "KaoriLovesCakes";
+    github = "KaoriLovesCakes";
+    githubId = 110009919;
+  };
   kaptcha0 = {
     name = "J'C Kabunga";
     github = "kaptcha0";
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 89c15211cf8b..19beaada6807 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -818,6 +818,7 @@ in
   };
   kafka = handleTest ./kafka { };
   kaidan = runTest ./kaidan;
+  kanata-modular = runTest ./kanata-modular.nix;
   kanboard = runTest ./web-apps/kanboard.nix;
   kanidm = runTest ./kanidm.nix;
   kanidm-provisioning = runTest ./kanidm-provisioning.nix;
diff --git a/nixos/tests/kanata-modular.nix b/nixos/tests/kanata-modular.nix
new file mode 100644
index 000000000000..ff2d16745022
--- /dev/null
+++ b/nixos/tests/kanata-modular.nix
@@ -0,0 +1,58 @@
+{ lib, ... }:
+{
+  _class = "nixosTest";
+
+  name = "kanata-modular";
+
+  nodes = {
+    kanata =
+      { pkgs, ... }:
+      {
+        services.kanata.enable = true;
+
+        system.services.my-kanata = {
+          imports = [ pkgs.kanata.services.default ];
+
+          # https://github.com/jtroo/kanata/blob/main/cfg_samples/minimal.kbd
+          kanata.config = ''
+            (defsrc
+              caps grv         i
+                          j    k    l
+              lsft rsft
+            )
+
+            (deflayer default
+              @cap @grv        _
+                          _    _    _
+              _    _
+            )
+
+            (deflayer arrows
+              _    _           up
+                          left down rght
+              _    _
+            )
+
+            (defalias
+              cap (tap-hold-press 200 200 caps lctl)
+              grv (tap-hold-press 200 200 grv (layer-toggle arrows))
+            )
+          '';
+        };
+      };
+  };
+
+  testScript = ''
+    service_name = "my-kanata"
+    machine.wait_for_unit(f"{service_name}.service")
+
+    with subtest("kanata is running"):
+         machine.succeed(f"systemctl status {service_name}")
+    with subtest("kanata symlink is created"):
+         machine.wait_for_file(f"/run/{service_name}/{service_name}", timeout=5)
+  '';
+
+  meta.maintainers = with lib.maintainers; [
+    kaorilovescakes
+  ];
+}
