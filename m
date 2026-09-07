From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nspawn-container: move sandbox workarounds to testing module
Date: Mon, 07 Sep 2026 19:06:06 +0000
Message-ID: <560992.patch.f0080831a806@nixpkgs.nixlore.dev>
In-Reply-To: <560992@nixpkgs.nixlore.dev>
References: <560992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560992/commits/f0080831a8067db9adccb3b8cd1b1414ac7bc1b5
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/nodes.nix                         | 13 +++++++++++++
 .../virtualisation/nspawn-container/default.nix     | 11 -----------
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 6a90990b1829..f731bd18d5ad 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -90,6 +90,19 @@ let
       {
         key = "base-nspawn";
 
+        # systemd-nspawn does some cleverness to mount a procfs and sysfs in an
+        # unprivileged container, see
+        # <https://github.com/systemd/systemd/blob/v258.2/src/nspawn/nspawn.c#L4341-L4349>.
+        # Unfortunately, this doesn't work in the Nix build sandbox as we do not
+        # have permission to mount filesystems of type `sysfs` nor `procfs`.
+        # Fortunately, the build sandbox does provide a `/proc` and `/sys` that
+        # we can just forward onto the container.
+        virtualisation.systemd-nspawn.options = [
+          "--private-users=no"
+          "--bind=/proc:/run/host/proc"
+          "--bind=/sys:/run/host/sys"
+        ];
+
         # PAM requires setuid and doesn't work in the build sandbox.
         # https://github.com/NixOS/nix/blob/959c244a1265f4048390f3ad21679219d7b27a99/src/libstore/unix/build/linux-derivation-builder.cc#L63
         services.openssh.settings.UsePAM = false;
diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
index 621f2bcb9f33..3e8c45a10cf6 100644
--- a/nixos/modules/virtualisation/nspawn-container/default.nix
+++ b/nixos/modules/virtualisation/nspawn-container/default.nix
@@ -88,17 +88,6 @@ in
       "--machine=${config.system.name}"
       "--bind-ro=/nix/store:/nix/store"
 
-      # systemd-nspawn does some cleverness to mount a procfs and sysfs in an
-      # unprivileged container, see
-      # <https://github.com/systemd/systemd/blob/v258.2/src/nspawn/nspawn.c#L4341-L4349>.
-      # Unfortunately, this doesn't work in the Nix build sandbox as we do not
-      # have permission to mount filesystems of type `sysfs` nor `procfs`.
-      # Fortunately, the build sandbox does provide a `/proc` and `/sys` that
-      # we can just forward onto the container.
-      "--private-users=no"
-      "--bind=/proc:/run/host/proc"
-      "--bind=/sys:/run/host/sys"
-
       # From `man systemd-nspawn`:
       # > Use --keep-unit and --register=no in combination to disable any
       # > kind of unit allocation or registration with systemd-machined.
