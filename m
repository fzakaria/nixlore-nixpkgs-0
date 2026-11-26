From: "Robin Rittsteiger" <robinrittsteiger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos/versitygw: test module configuration guards
Date: Thu, 26 Nov 2026 21:54:01 +0000
Message-ID: <593874.patch.201b3cc422ff@nixpkgs.nixlore.dev>
In-Reply-To: <593874@nixpkgs.nixlore.dev>
References: <593874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593874/commits/201b3cc422ffdf5f3c8c9fc0905c543e72693a33
X-GitHub-Login: rrittste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi 1.5.2 (openai-codex/gpt-6.1-sol)
---
 pkgs/by-name/ve/versitygw/package.nix     |  1 +
 pkgs/by-name/ve/versitygw/test-module.nix | 63 +++++++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ve/versitygw/test-module.nix

diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
index 441f6041e321..0899c6a4e7e0 100644
--- a/pkgs/by-name/ve/versitygw/package.nix
+++ b/pkgs/by-name/ve/versitygw/package.nix
@@ -84,6 +84,7 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      module = callPackage ./test-module.nix { };
       nixos = nixosTests.versitygw.extendNixOS {
         module.services.versitygw.package = finalAttrs.finalPackage;
       };
diff --git a/pkgs/by-name/ve/versitygw/test-module.nix b/pkgs/by-name/ve/versitygw/test-module.nix
new file mode 100644
index 000000000000..3a1482f49217
--- /dev/null
+++ b/pkgs/by-name/ve/versitygw/test-module.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  nixos,
+  runCommand,
+}:
+
+let
+  evaluate =
+    extra:
+    (nixos {
+      imports = [ extra ];
+      system.stateVersion = lib.trivial.release;
+    }).config;
+  disabled = evaluate { };
+  service = {
+    enable = true;
+    rootDirectory = "/srv/versitygw";
+    environmentFile = "/run/secrets/versitygw.env";
+  };
+  valid = evaluate {
+    services.versitygw = service // {
+      settings = {
+        VGW_QUIET = true;
+        VGW_MAX_CONNECTIONS = 100;
+        VGW_UNUSED = null;
+      };
+    };
+  };
+  failures =
+    settings:
+    lib.filter (assertion: !assertion.assertion && lib.hasPrefix "services.versitygw" assertion.message)
+      (evaluate {
+        services.versitygw = service // {
+          inherit settings;
+        };
+      }).assertions;
+in
+assert !(disabled.systemd.services ? versitygw);
+assert !(disabled.users.users ? versitygw);
+assert valid.systemd.services.versitygw.environment.VGW_QUIET == "true";
+assert valid.systemd.services.versitygw.environment.VGW_MAX_CONNECTIONS == "100";
+assert !(valid.systemd.services.versitygw.environment ? VGW_UNUSED);
+assert valid.networking.firewall.allowedTCPPorts == [ ];
+assert failures { } == [ ];
+assert lib.all
+  (
+    key:
+    lib.assertMsg (
+      lib.length (failures {
+        ${key} = "fixture";
+      }) == 1
+    ) "The VersityGW module must reject ${key} in settings"
+  )
+  [
+    "VGW_IAM_DIR"
+    "ROOT_ACCESS_KEY"
+    "ROOT_ACCESS_KEY_ID"
+    "ROOT_SECRET_KEY"
+    "ROOT_SECRET_ACCESS_KEY"
+  ];
+runCommand "versitygw-test-module" { } ''
+  touch "$out"
+''
