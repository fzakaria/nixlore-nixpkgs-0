From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix: add systemd credential support
Date: Mon, 22 Jun 2026 16:37:22 +0000
Message-ID: <534307.patch.77e9387bcc48@nixpkgs.nixlore.dev>
In-Reply-To: <534307@nixpkgs.nixlore.dev>
References: <534307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534307/commits/77e9387bcc4883ae8bc1ddc67c9cce8c4508b067
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: claude-code_2-1-148_agent:claude-opus-4.7
---
 nixos/modules/config/nix.nix | 21 ++++++++++++++++++++-
 nixos/tests/nix-config.nix   |  8 ++++++++
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
index 9dfc4a1e664e..4c562a2e00c1 100644
--- a/nixos/modules/config/nix.nix
+++ b/nixos/modules/config/nix.nix
@@ -153,7 +153,11 @@ in
 
       extraOptions = mkOption {
         type = types.lines;
-        default = "";
+        default = ''
+          # /etc/nix/provision.conf provisioned by the org.nixos.nix.settings
+          # systemd credential. It is ignored when it does not exist.
+          !include /etc/nix/provision.conf
+        '';
         example = ''
           keep-outputs = true
           keep-derivations = true
@@ -373,5 +377,20 @@ in
       substituters = mkAfter [ "https://cache.nixos.org/" ];
       system-features = defaultSystemFeatures;
     };
+
+    systemd.services.systemd-tmpfiles-setup = {
+      serviceConfig.ImportCredential = [ "org.nixos.nix.settings" ];
+    };
+
+    systemd.services.systemd-tmpfiles-resetup = {
+      serviceConfig.ImportCredential = [ "org.nixos.nix.settings" ];
+    };
+
+    systemd.tmpfiles.settings."nix-provision"."/etc/nix/provision.conf"."f^" = {
+      user = "root";
+      group = "root";
+      mode = "0644";
+      argument = "org.nixos.nix.settings";
+    };
   };
 }
diff --git a/nixos/tests/nix-config.nix b/nixos/tests/nix-config.nix
index 005dd71b2f63..8401513a6d0c 100644
--- a/nixos/tests/nix-config.nix
+++ b/nixos/tests/nix-config.nix
@@ -9,6 +9,12 @@
         extra-nix-path = [ "extra=/etc/value.nix" ];
       };
       environment.etc."value.nix".text = "42";
+
+      users.users.alice.isNormalUser = true;
+
+      virtualisation.credentials."org.nixos.nix.settings".text = ''
+        extra-nix-path = credential=/etc/value.nix
+      '';
     };
   testScript = ''
     start_all()
@@ -17,5 +23,7 @@
     # unset NIX_PATH because environtment overrides the config
     print(machine.succeed("env -u NIX_PATH nix-instantiate --find-file extra"))
     print(machine.succeed("env -u NIX_PATH nix-instantiate --find-file nonextra"))
+    print(machine.succeed("env -u NIX_PATH nix-instantiate --find-file credential"))
+    print(machine.succeed("su - alice -c 'env -u NIX_PATH nix-instantiate --find-file credential'"))
   '';
 }
