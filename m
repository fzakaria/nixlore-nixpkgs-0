From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xen: add basic documentation
Date: Sat, 24 Jan 2026 06:46:34 +0000
Message-ID: <483279.patch.a24d6665783c@nixpkgs.nixlore.dev>
In-Reply-To: <483279@nixpkgs.nixlore.dev>
References: <483279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483279/commits/a24d6665783ca313f739d92e35c6e68d56713b1e
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This very basic documentation page contains a small introduction to Xen taken from my previous writeup at the NixOS Wiki, and some instructions on how to import the domU profile and enable Dom0.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/doc/manual/redirects.json           | 12 +++++
 nixos/modules/virtualisation/xen-dom0.nix |  5 +-
 nixos/modules/virtualisation/xen.md       | 62 +++++++++++++++++++++++
 3 files changed, 78 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/virtualisation/xen.md

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 0344a0aa2f3c..89800b309fe9 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -76,6 +76,18 @@
   "module-services-tandoor-recipes-migrating-media-option-disallow-access": [
     "index.html#module-services-tandoor-recipes-migrating-media-option-disallow-access"
   ],
+  "module-virtualisation-xen": [
+    "index.html#module-virtualisation-xen"
+  ],
+  "module-virtualisation-xen-installation-dom0": [
+    "index.html#module-virtualisation-xen-installation-dom0"
+  ],
+  "module-virtualisation-xen-installation-domU": [
+    "index.html#module-virtualisation-xen-installation-domU"
+  ],
+  "module-virtualisation-xen-introduction": [
+    "index.html#module-virtualisation-xen-introduction"
+  ],
   "sec-override-nixos-test": [
     "index.html#sec-override-nixos-test"
   ],
diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
index 409a3ec30dbb..bbd6bfb57751 100644
--- a/nixos/modules/virtualisation/xen-dom0.nix
+++ b/nixos/modules/virtualisation/xen-dom0.nix
@@ -935,5 +935,8 @@ in
       };
     };
   };
-  meta.maintainers = teams.xen.members;
+  meta = {
+    doc = ./xen.md;
+    maintainers = teams.xen.members;
+  };
 }
diff --git a/nixos/modules/virtualisation/xen.md b/nixos/modules/virtualisation/xen.md
new file mode 100644
index 000000000000..89a0fa55237a
--- /dev/null
+++ b/nixos/modules/virtualisation/xen.md
@@ -0,0 +1,62 @@
+# Xen Project Hypervisor {#module-virtualisation-xen}
+
+## Introduction {#module-virtualisation-xen-introduction}
+
+The [**Xen Project Hypervisor**](https://xenproject.org/) is an open-source
+type-1 virtual machine manager which allows multiple virtual machines, known as
+*domains*, to run concurrently with the host on the physical machine. This is
+unlike a typical type-2 hypervisor, such as QEMU, where the virtual machines run
+as applications on top of the host. NixOS runs as the privileged *Domain 0*, and
+can paravirtualise (PV Mode) or fully virtualise (HVM Mode) unprivileged domains
+(`domUs`).
+
+Xen is security-supported in NixOS. All
+[Xen Security Advisories](https://xenbits.xenproject.org/xsa) are patched within
+hours of release, and generally reach the binary cache channels within a couple
+of days.
+
+## Domain 0 Installation {#module-virtualisation-xen-installation-dom0}
+
+Xen may be used as a Domain 0 since
+[NixOS 24.11](#sec-release-24.11-highlights), using the
+{option}`virtualisation.xen.enable` option. There are various hardware and
+software requirements to running a Xen Domain 0; the module is configured to
+prevent running Xen on a NixOS system that does not meet the software
+requirements. (i.e. a NixOS system that uses the legacy, scripted initial
+ramdisk.) The module does not yet check if the hardware requirements are met:
+please manually ensure that the target machine supports
+[SLAT](Second_Level_Address_Translation) and
+[IOMMU](https://en.wikipedia.org/wiki/Input%E2%80%93output_memory_management_unit),
+the latter being required only for non-PV domains to be virtualised.
+
+The boot menu on a Xen-enabled NixOS system will show duplicate entries for each
+generation: one boots a normal NixOS system, and the other boots into the Xen
+Project Hypervisor. The [`systemd-boot`](#opt-boot.loader.systemd-boot.enable)
+and [Limine](#opt-boot.loader.limine.enable) bootloaders are the only supported
+boot methods at this time.
+
+Xen may be managed through various frontend configuration systems. `libxenlight`
+is one such configuration system, and is built into all Xen systems. The `xl`
+command is the primary command-line interface to `libxenlight`, and is capable
+of managing a NixOS Domain 0.
+
+## Unprivileged Domain Installation {#module-virtualisation-xen-installation-domU}
+
+Known generically as guests, unprivileged domains running NixOS may import the
+[`xen-domU.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/xen-domU.nix)
+profile in their configurations to automatically enable various recommended
+optimisations which are relevant for unprivileged domains.
+
+:::{.example}
+
+# Import the Xen Unprivileged Domain profile into a NixOS configuration
+
+```nix
+{
+  imports = [
+    <nixpkgs/nixos/modules/virtualisation/xen-domU.nix>
+  ];
+}
+```
+
+:::
