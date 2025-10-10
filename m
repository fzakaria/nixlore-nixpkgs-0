From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixos-init: add more strict assertions for required config
Date: Fri, 10 Oct 2025 19:59:10 +0000
Message-ID: <450775.patch.8f5d10fd7e94@nixpkgs.nixlore.dev>
In-Reply-To: <450775@nixpkgs.nixlore.dev>
References: <450775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450775/commits/8f5d10fd7e949baef8fb7a6f9e78812aef381360
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/nixos-init.nix | 10 +++++++++-
 nixos/tests/activation/nixos-init.nix          |  8 +++-----
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/activation/nixos-init.nix b/nixos/modules/system/activation/nixos-init.nix
index 8b54724d7372..5fc2f1bf0e07 100644
--- a/nixos/modules/system/activation/nixos-init.nix
+++ b/nixos/modules/system/activation/nixos-init.nix
@@ -24,7 +24,15 @@ in
     assertions = [
       {
         assertion = config.boot.initrd.systemd.enable;
-        message = "nixos-init can only be used with systemd initrd";
+        message = "nixos-init can only be used with boot.initrd.systemd.enable";
+      }
+      {
+        assertion = config.system.etc.overlay.enable;
+        message = "nixos-init can only be used with system.etc.overlay.enable";
+      }
+      {
+        assertion = config.services.userborn.enable || config.systemd.sysusers.enable;
+        message = "nixos-init can only be used with services.userborn.enable or systemd.sysusers.enable";
       }
     ];
   };
diff --git a/nixos/tests/activation/nixos-init.nix b/nixos/tests/activation/nixos-init.nix
index 091b4727e76a..0635efba28b8 100644
--- a/nixos/tests/activation/nixos-init.nix
+++ b/nixos/tests/activation/nixos-init.nix
@@ -8,11 +8,9 @@
   nodes.machine =
     { modulesPath, ... }:
     {
-      imports = [
-        "${modulesPath}/profiles/perlless.nix"
-      ];
-      virtualisation.mountHostNixStore = false;
-      virtualisation.useNixStoreImage = true;
+      boot.initrd.systemd.enable = true;
+      system.etc.overlay.enable = true;
+      services.userborn.enable = true;
 
       system.nixos-init.enable = true;
       # Forcibly set this to only these specific values.
