From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wpa_supplicant: warn about ext: PSKs not working with SAE H2E
Date: Thu, 24 Sep 2026 15:32:57 +0000
Message-ID: <566548.patch.2600da59f695@nixpkgs.nixlore.dev>
In-Reply-To: <566548@nixpkgs.nixlore.dev>
References: <566548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566548/commits/2600da59f69507cf00bc0b93b5fd23df73517bd9
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wpa_supplicant only resolves ext_password_backend secrets (networking.wireless.networks.<name>.pskRaw = "ext:...") for the classic, non-H2E SAE exchange in wpa_supplicant/sme.c: wpa_s_get_sae_commit()/wpa_s_setup_sae_pt() read ssid->sae_password/ssid->passphrase directly and never consult ext_password_backend.

Access points that require SAE Hash-to-Element (mandatory on the 6 GHz band, and increasingly enabled elsewhere for Dragonblood hardening) then fail such networks with "SAE: Could not find PT for group ..." and keep disconnecting/reassociating instead of connecting, even though the identical ext: reference works fine for plain WPA-PSK and for SAE against access points that still allow hunting-and-pecking.

Warn at build time so this silent, hard-to-diagnose failure mode is caught before deployment, and document the extraConfigFiles-based workaround (a literal, still out-of-the-Nix-store network block) on pskRaw and extraConfigFiles.

Verified against wpa_supplicant 2.12 source and confirmed the warning fires exactly on the nixosTests.wpa_supplicant.saeOnly/mixedUsingSae/imperative scenarios that use pskRaw = "ext:..." with SAE, and not on any WPA-PSK-only scenario; all existing nixosTests.wpa_supplicant.* still build unmodified.
---
 .../manual/release-notes/rl-2611.section.md   |  9 +++
 .../services/networking/wpa_supplicant.nix    | 58 +++++++++++++++++++
 2 files changed, 67 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 35cd86eba702..47dcdd95f3d7 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -308,6 +308,15 @@
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
+- `networking.wireless` (wpa_supplicant) now warns at build time when a
+  network combines an `ext:`-referenced [](#opt-networking.wireless.networks._name_.pskRaw)
+  with an SAE or FT-SAE (WPA3) auth protocol. wpa_supplicant only resolves
+  such secrets for the classic (non-H2E) SAE exchange, not when deriving
+  the SAE Hash-to-Element password element, so authentication to access
+  points that require H2E (mandatory on the 6 GHz band) fails with
+  `SAE: Could not find PT for group …` and repeatedly
+  disconnects/reassociates. Use [](#opt-networking.wireless.extraConfigFiles)
+  with a literal password for affected networks instead.
 
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
 
diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 9f6e0af18515..85f2b29acc66 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -79,6 +79,26 @@ let
       }
     '';
 
+  # Networks whose PSK is deferred via `ext:secretname` (resolved at
+  # runtime through ext_password_backend) can fail to authenticate via
+  # SAE/FT-SAE: wpa_supplicant only consults ext_password_backend for
+  # the classic (non-H2E) SAE exchange (wpa_supplicant/sme.c), not
+  # when deriving the SAE Hash-to-Element password element, which
+  # only reads ssid->sae_password/ssid->passphrase
+  # (wpa_s_setup_sae_pt() in wpa_supplicant/wpa_supplicant.c). Access
+  # points that require H2E (mandatory on the 6 GHz band) then fail
+  # these networks with "SAE: Could not find PT for group …" and keep
+  # disconnecting/reassociating instead of connecting.
+  saeExtPasswordNetworks = filter (
+    name:
+    let
+      opts = cfg.networks.${name};
+    in
+    opts.pskRaw != null
+    && hasPrefix "ext:" opts.pskRaw
+    && !mutuallyExclusive opts.authProtocols wpa3Protocols
+  ) (attrNames cfg.networks);
+
   hasDeclarative = lib.any id [
     (cfg.networks != { })
     (cfg.extraConfig != "")
@@ -438,6 +458,21 @@ in
                     passphrase or the raw pre-shared key.
                     :::
 
+                    ::: {.warning}
+                    An `ext:` reference can fail to authenticate for
+                    networks using SAE or FT-SAE (WPA3) in
+                    {var}`authProtocols` when the access point requires
+                    SAE Hash-to-Element (mandatory on the 6 GHz band, and
+                    increasingly enabled elsewhere): wpa_supplicant only
+                    resolves `ext_password_backend` secrets for the
+                    classic (non-H2E) SAE exchange, not when deriving the
+                    H2E password element, so such attempts fail with
+                    "SAE: Could not find PT for group …". If you hit
+                    this, use
+                    [](#opt-networking.wireless.extraConfigFiles) with a
+                    literal password instead for the affected network.
+                    :::
+
                     ::: {.note}
                     Mutually exclusive with {var}`psk` and {var}`auth`.
                     :::
@@ -717,6 +752,15 @@ in
         default = [ ];
         description = ''
           Extra wpa_supplicant configuration files to load.
+
+          This is one way to declare a network with a literal (rather than
+          `ext:`-referenced) secret without putting it in the Nix store:
+          point this at a file rendered by your secrets manager containing
+          `network={ … }` blocks. This works around a limitation of
+          SAE/FT-SAE (WPA3) networks, where
+          [](#opt-networking.wireless.networks._name_.pskRaw)'s `ext:`
+          mechanism can fail against access points that require SAE
+          Hash-to-Element; see its documentation.
         '';
       };
     };
@@ -786,6 +830,20 @@ in
         }
       ];
 
+    warnings = optional (saeExtPasswordNetworks != [ ]) ''
+      The following networking.wireless.networks use `pskRaw = "ext:…"` together
+      with an SAE/FT-SAE auth protocol: ${concatStringsSep ", " saeExtPasswordNetworks}.
+      wpa_supplicant only resolves `ext_password_backend` secrets for the classic
+      (non-H2E) SAE exchange; it ignores them when deriving the SAE
+      Hash-to-Element password element, which access points can require (this is
+      mandatory on the 6 GHz band). Affected networks then fail to authenticate
+      with "SAE: Could not find PT for group …" and keep
+      disconnecting/reassociating whenever an H2E BSSID is tried. If you hit
+      this, supply the password as a literal network block via
+      `networking.wireless.extraConfigFiles` instead (still outside the Nix
+      store, e.g. rendered by your secrets manager).
+    '';
+
     users.groups.wpa_supplicant = { };
     users.users.wpa_supplicant = {
       isSystemUser = true;
