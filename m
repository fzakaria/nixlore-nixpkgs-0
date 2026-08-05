From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos.security: remove option unprivilegedUsernsClone
Date: Wed, 05 Aug 2026 17:52:32 +0000
Message-ID: <549611.patch.a22147a37769@nixpkgs.nixlore.dev>
In-Reply-To: <549611@nixpkgs.nixlore.dev>
References: <549611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549611/commits/a22147a377692e0baa85858a2e872d8e43aa71ac
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sysctl "kernel.unprivilegedUsernsClone" is a non-mainline feature
that was only available using the hardened kernels, that disable unprivileged
namespaces by default.
Since hardened kernels and profile have been removed the option doesn't have an
purpose anymore and might only confuse users by implying that unprivileged namespaces
are disabled by default, when that option is actually controlled by setting
"user.max_user_namespaces".
---
 .../manual/release-notes/rl-2611.section.md   |  3 +++
 nixos/modules/programs/benchexec.nix          |  3 ---
 nixos/modules/security/misc.nix               | 24 ++++++++-----------
 3 files changed, 13 insertions(+), 17 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 850007a70f66..beb40e6fe2a1 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -139,6 +139,9 @@
 
 - `services.firezone.server.provision` has been removed due to it being unmaintanable. Remove all uses of provisioning and use the WebUI to configure firezone.
 
+- `security.unprivilegedUsernsClone` has been removed. The option controls a sysctl only provided by the removed -hardened kernels. The removal should only affect users running custom hardened kernels.
+  Disabling user-namespace is possible by setting `boot.kernel.sysctl."user.max_user_namespaces"` to zero, but not generally advised, as browsers, like firefox and chrome, and many other user tools use namespaces for sandboxing.
+
 - The `services.syncthing` module now updates the Syncthing REST API using partial updates (`PATCH`) instead of full replacements (`PUT`) for general settings. Updating these settings was broken and prone to errors after updates, see [#428808](https://github.com/NixOS/nixpkgs/issues/428808) and [#528889](https://github.com/NixOS/nixpkgs/issues/528889). As a result, settings modified manually through the Syncthing Web UI that are not explicitly defined in your Nix configuration will now persist across rebuilds.
 
 - `services.plantuml-server.packages.jetty` now supports `jetty_12`, it no longer supports `jetty_11`.
diff --git a/nixos/modules/programs/benchexec.nix b/nixos/modules/programs/benchexec.nix
index e60f657e4788..8135c49ea750 100644
--- a/nixos/modules/programs/benchexec.nix
+++ b/nixos/modules/programs/benchexec.nix
@@ -86,9 +86,6 @@ in
     programs = {
       cpu-energy-meter.enable = lib.mkDefault true;
     };
-
-    # See <https://github.com/sosy-lab/benchexec/blob/3.18/doc/INSTALL.md#kernel-requirements>.
-    security.unprivilegedUsernsClone = true;
   };
 
   meta.maintainers = with lib.maintainers; [ lorenzleutgeb ];
diff --git a/nixos/modules/security/misc.nix b/nixos/modules/security/misc.nix
index 72fa61c54845..0f672030e483 100644
--- a/nixos/modules/security/misc.nix
+++ b/nixos/modules/security/misc.nix
@@ -9,6 +9,16 @@
       [ "security" "virtualization" "flushL1DataCache" ]
       [ "security" "virtualisation" "flushL1DataCache" ]
     )
+    (lib.mkRemovedOptionModule
+      [
+        "security"
+        "unprivilegedUsernsClone"
+      ]
+      ''
+        to disable or enable unprivileged user namespaces please use
+        the sysctl "user.max_user_namespaces".
+      ''
+    )
   ];
 
   options = {
@@ -31,16 +41,6 @@
       '';
     };
 
-    security.unprivilegedUsernsClone = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = ''
-        When disabled, unprivileged users will not be able to create new namespaces.
-        By default unprivileged user namespaces are disabled.
-        This option only works in a hardened profile.
-      '';
-    };
-
     security.protectKernelImage = lib.mkOption {
       type = lib.types.bool;
       default = false;
@@ -121,10 +121,6 @@
       ];
     })
 
-    (lib.mkIf config.security.unprivilegedUsernsClone {
-      boot.kernel.sysctl."kernel.unprivileged_userns_clone" = lib.mkDefault true;
-    })
-
     (lib.mkIf config.security.protectKernelImage {
       # Disable hibernation (allows replacing the running kernel)
       boot.kernelParams = [ "nohibernate" ];
