From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird-proxy: init at 0.71.4
Date: Thu, 14 May 2026 07:53:05 +0000
Message-ID: <520039.patch.32684cb62899@nixpkgs.nixlore.dev>
In-Reply-To: <520039@nixpkgs.nixlore.dev>
References: <520039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520039/commits/32684cb62899a271e75e5834d650150b1b4c872b
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbird-proxy/package.nix | 7 +++++++
 pkgs/by-name/ne/netbird/package.nix       | 7 +++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/ne/netbird-proxy/package.nix

diff --git a/pkgs/by-name/ne/netbird-proxy/package.nix b/pkgs/by-name/ne/netbird-proxy/package.nix
new file mode 100644
index 000000000000..7511d25a03ab
--- /dev/null
+++ b/pkgs/by-name/ne/netbird-proxy/package.nix
@@ -0,0 +1,7 @@
+# nixpkgs-update: no auto update
+# updated via the parent 'netbird' derivation
+{ netbird }:
+
+netbird.override {
+  componentName = "proxy";
+}
diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index d2b9c19e7bba..9b054b132adf 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -14,6 +14,7 @@
   libxxf86vm,
   versionCheckHook,
   netbird-management,
+  netbird-proxy,
   netbird-relay,
   netbird-signal,
   netbird-ui,
@@ -62,6 +63,11 @@ let
       binaryName = "netbird-relay";
       license = lib.licenses.agpl3Only;
     };
+    proxy = {
+      module = "proxy/cmd/proxy";
+      binaryName = "netbird-proxy";
+      license = lib.licenses.agpl3Only;
+    };
   };
   component = availableComponents.${componentName};
 in
@@ -149,6 +155,7 @@ buildGoModule (finalAttrs: {
         netbird-signal
         netbird-ui
         netbird-upload
+        netbird-proxy
         ;
     };
     updateScript = nix-update-script { };
