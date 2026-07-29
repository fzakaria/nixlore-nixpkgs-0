From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] nixos-vars: Add a flake example
Date: Wed, 29 Jul 2026 18:51:13 +0000
Message-ID: <547171.patch.5007ad2f6e83@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/5007ad2f6e833418613e18b56335137466d5dcee
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 .../ni/nixos-vars/example/flake/flake.lock    | 27 +++++++++++++++++++
 .../ni/nixos-vars/example/flake/flake.nix     | 19 +++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixos-vars/example/flake/flake.lock
 create mode 100644 pkgs/by-name/ni/nixos-vars/example/flake/flake.nix

diff --git a/pkgs/by-name/ni/nixos-vars/example/flake/flake.lock b/pkgs/by-name/ni/nixos-vars/example/flake/flake.lock
new file mode 100644
index 000000000000..d4b79319f784
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/example/flake/flake.lock
@@ -0,0 +1,27 @@
+{
+  "nodes": {
+    "nixpkgs": {
+      "locked": {
+        "lastModified": 1781577229,
+        "narHash": "sha256-lrp67w8AulE9Ks53n27I45ADSzbOCn4H+CNW1Ck8B+8=",
+        "owner": "nixos",
+        "repo": "nixpkgs",
+        "rev": "567a49d1913ce81ac6e9582e3553dd90a955875f",
+        "type": "github"
+      },
+      "original": {
+        "owner": "nixos",
+        "ref": "nixos-unstable",
+        "repo": "nixpkgs",
+        "type": "github"
+      }
+    },
+    "root": {
+      "inputs": {
+        "nixpkgs": "nixpkgs"
+      }
+    }
+  },
+  "root": "root",
+  "version": 7
+}
diff --git a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
new file mode 100644
index 000000000000..1edb23ea4156
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
@@ -0,0 +1,19 @@
+{
+  inputs.nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
+
+  outputs = inputs: {
+    nixosConfigurations.example = inputs.nixpkgs.lib.nixosSystem {
+      system = "x86_64-linux";
+
+      modules = [
+        ../../src/nix/module.nix
+        ../config.nix
+      ];
+    };
+
+    varsConfigurations.differentTargetArch = import ../../src/nix/jsonify.nix {
+      config = inputs.self.nixosConfigurations.example;
+      pkgsTarget = inputs.nixpks.legacyPackages.aarch64-linux;
+    };
+  };
+}
