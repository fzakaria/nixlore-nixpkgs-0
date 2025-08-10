From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] secret contract: init
Date: Sun, 10 Aug 2025 13:48:03 +0000
Message-ID: <432529.patch.1990c0b0566f@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529/commits/1990c0b0566fe9ce422a70fa341ec6dd8743df4c
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/contracts/secret.nix | 51 ++++++++++++++++++++++++++++++
 nixos/modules/module-list.nix      |  1 +
 2 files changed, 52 insertions(+)
 create mode 100644 nixos/modules/contracts/secret.nix

diff --git a/nixos/modules/contracts/secret.nix b/nixos/modules/contracts/secret.nix
new file mode 100644
index 000000000000..acfaf4d00471
--- /dev/null
+++ b/nixos/modules/contracts/secret.nix
@@ -0,0 +1,51 @@
+{ lib, ... }:
+let
+  inherit (lib) mkOption;
+  inherit (lib.types) str path;
+in
+{
+  contracts.secret = {
+    meta = {
+      maintainers = [ lib.maintainers.ibizaman ];
+      description = ''
+        Contract for secrets handling where a consumer requests a secret
+        and a provider provides it at runtime at a given file path.
+      '';
+    };
+
+    input = {
+      options.mode = mkOption {
+        description = ''
+          Mode of the secret file.
+        '';
+        type = str;
+      };
+
+      options.owner = mkOption {
+        description = ''
+          Linux user owning the secret file.
+        '';
+        type = str;
+      };
+
+      options.group = mkOption {
+        description = ''
+          Linux group owning the secret file.
+        '';
+        type = str;
+      };
+    };
+
+    output = {
+      options.path = mkOption {
+        type = path;
+        description = ''
+          Path to the file containing the secret generated out of band.
+
+          This path will exist after deploying to a target host,
+          it is not available through the nix store.
+        '';
+      };
+    };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ccb720078b83..d797a7f4a98a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -49,6 +49,7 @@
   ./config/xdg/terminal-exec.nix
   ./config/zram.nix
   ./contracts/default.nix
+  ./contracts/secret.nix
   ./hardware/acpilight.nix
   ./hardware/all-firmware.nix
   ./hardware/all-hardware.nix
