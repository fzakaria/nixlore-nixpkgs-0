From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird-combined: init at 0.77.1
Date: Thu, 20 Aug 2026 20:48:37 +0000
Message-ID: <554815.patch.19cda8457497@nixpkgs.nixlore.dev>
In-Reply-To: <554815@nixpkgs.nixlore.dev>
References: <554815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554815/commits/19cda8457497c487d570c8e442221739761f05b7
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a combined binary that upstream advertises as the newer way to configure a self-hosted server.
---
 pkgs/by-name/ne/netbird-combined/package.nix | 7 +++++++
 pkgs/by-name/ne/netbird/package.nix          | 7 +++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbird-combined/package.nix

diff --git a/pkgs/by-name/ne/netbird-combined/package.nix b/pkgs/by-name/ne/netbird-combined/package.nix
new file mode 100644
index 000000000000..76d2894d8321
--- /dev/null
+++ b/pkgs/by-name/ne/netbird-combined/package.nix
@@ -0,0 +1,7 @@
+# nixpkgs-update: no auto update
+# updated via the parent 'netbird' derivation
+{ netbird }:
+
+netbird.override {
+  componentName = "combined";
+}
diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index fbeff3bd71e9..23edf5f03fdc 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -68,6 +68,11 @@ let
       binaryName = "netbird-proxy";
       license = lib.licenses.agpl3Only;
     };
+    combined = {
+      module = "combined";
+      binaryName = "netbird-server";
+      license = lib.licenses.agpl3Only;
+    };
   };
   component = availableComponents.${componentName};
 in
@@ -75,6 +80,8 @@ buildGoModule (finalAttrs: {
   pname = "netbird-${componentName}";
   version = "0.77.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "netbirdio";
     repo = "netbird";
