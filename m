From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firewall-nftables: add flowtableOffload option
Date: Sun, 12 Apr 2026 13:22:51 +0000
Message-ID: <509262.patch.d7a7ddf7d771@nixpkgs.nixlore.dev>
In-Reply-To: <509262@nixpkgs.nixlore.dev>
References: <509262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509262/commits/d7a7ddf7d771c67f11d4392110e01d0bfa08df6a
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables nf_flowtable offloading for forwarded connections - declares a
flowtable with offload flags enabled and a flow rule addition at the top
of the forward chain.
---
 .../manual/release-notes/rl-2705.section.md   |  2 ++
 .../services/networking/firewall-nftables.nix | 25 +++++++++++++++++++
 2 files changed, 27 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..85dadc72d5b7 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -47,3 +47,5 @@
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
+
+- The nftables-based firewall now supports [nf_flowtable](https://docs.kernel.org/networking/nf_flowtable.html) offloading via [`networking.firewall.flowtableOffload`](#opt-networking.firewall.flowtableOffload), offloading established forwarded connections to the kernel flowtable fast path (with opportunistic hardware offload where supported). It requires [`networking.firewall.filterForward`](#opt-networking.firewall.filterForward) to be enabled.
diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
index 093160e78dbf..deb191b8eea4 100644
--- a/nixos/modules/services/networking/firewall-nftables.nix
+++ b/nixos/modules/services/networking/firewall-nftables.nix
@@ -56,6 +56,16 @@ in
           This option only works with the nftables based firewall.
         '';
       };
+
+      flowtableOffload = lib.mkEnableOption ''
+        nf_flowtable offloading for forwarded connections. Established
+        connections traversing the forward chain are offloaded to the
+        kernel flowtable fast path, with opportunistic hardware offload
+        where the NIC driver supports it.
+
+        This option only works with the nftables based firewall and
+        requires {option}`networking.firewall.filterForward` to be enabled
+      '';
     };
   };
 
@@ -77,6 +87,10 @@ in
         assertion = config.networking.nftables.rulesetFile == null;
         message = "networking.nftables.rulesetFile conflicts with the firewall";
       }
+      {
+        assertion = !cfg.flowtableOffload || cfg.filterForward;
+        message = "networking.firewall.flowtableOffload requires networking.firewall.filterForward to be enabled";
+      }
     ];
 
     environment.systemPackages = [ pkgs.nixos-firewall-tool ];
@@ -181,9 +195,20 @@ in
       }
 
       ${lib.optionalString cfg.filterForward ''
+        ${lib.optionalString cfg.flowtableOffload ''
+          flowtable f {
+            hook ingress priority filter
+            flags offload
+          }
+        ''}
+
         chain forward {
           type filter hook forward priority filter; policy drop;
 
+          ${lib.optionalString cfg.flowtableOffload ''
+            ct state established flow add @f
+          ''}
+
           ct state vmap {
             invalid : drop,
             established : accept,
