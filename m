From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <niklas@benaco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/security/pki: add `caCertificateBlocklistIgnoreNonMatching`
Date: Sun, 01 Nov 2026 22:49:22 +0000
Message-ID: <581985.patch.be1307bd22aa@nixpkgs.nixlore.dev>
In-Reply-To: <581985@nixpkgs.nixlore.dev>
References: <581985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581985/commits/be1307bd22aa960ef2324cd9bb5a87f451f0b7e8
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Names in it that match no certificate in the Mozilla Trust Store only
produce a build-time warning instead of failing the system build.

Motivation:
Upstream regularly removes CAs from the Mozilla Trust Store, and those
are exactly the CAs users are most likely to blocklist.
Failing the build in that case broke system builds, and with them
`system.autoUpgrade`, thus stopping all automatic security updates until
somebody edited the blocklist by hand.
It also meant that blocklists could not be shared across NixOS releases.

`caCertificateBlacklist` keeps its strict behaviour, as a deprecated
alias of the new `caCertificateBlocklistFailOnNonMatching`.
Its deprecation warning explains that drawback and recommends
`caCertificateBlocklistIgnoreNonMatching`.

Fixes https://github.com/NixOS/nixpkgs/issues/249080

Assisted-By: Claude Opus 5.5, human review
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/security/ca.nix                 | 64 +++++++++++++++++--
 2 files changed, 62 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index fbc2e5129f6c..cfe2fc9f478b 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -524,6 +524,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- The new option [](#opt-security.pki.caCertificateBlocklistIgnoreNonMatching) distrusts CAs like `security.pki.caCertificateBlacklist`, but names that match no certificate in the Mozilla Trust Store only produce a warning in the build log, instead of failing the system build. With `security.pki.caCertificateBlacklist`, upstream removing a blocklisted CA breaks system builds, and with them `system.autoUpgrade` ([#249080](https://github.com/NixOS/nixpkgs/issues/249080)), so consider moving its entries to the new option. `security.pki.caCertificateBlacklist` is deprecated, with a warning explaining this; it keeps its behaviour, as an alias of the new [](#opt-security.pki.caCertificateBlocklistFailOnNonMatching).
+
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
 - `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
index 1741e30c7e86..b4a114ec0a99 100644
--- a/nixos/modules/security/ca.nix
+++ b/nixos/modules/security/ca.nix
@@ -1,6 +1,7 @@
 {
   config,
   lib,
+  options,
   pkgs,
   ...
 }:
@@ -8,10 +9,11 @@ let
   cfg = config.security.pki;
 
   cacertPackage = pkgs.cacert.override {
-    blacklist = cfg.caCertificateBlacklist ++ [
+    blocklistFailOnNonMatching = cfg.caCertificateBlocklistFailOnNonMatching ++ [
       # CVE-2026-111943
       "Comodo AAA Services root"
     ];
+    blocklistIgnoreNonMatching = cfg.caCertificateBlocklistIgnoreNonMatching;
     extraCertificateFiles = cfg.certificateFiles;
     extraCertificateStrings = cfg.certificates;
   };
@@ -22,6 +24,25 @@ in
 
 {
 
+  imports = [
+    # Deprecated, with a custom warning in `config` that explains why.
+    (lib.doRename {
+      from = [
+        "security"
+        "pki"
+        "caCertificateBlacklist"
+      ];
+      to = [
+        "security"
+        "pki"
+        "caCertificateBlocklistFailOnNonMatching"
+      ];
+      visible = false;
+      warn = false;
+      use = lib.id;
+    })
+  ];
+
   options = {
     security.pki.installCACerts = lib.mkEnableOption "installing CA certificates to the system" // {
       default = true;
@@ -73,7 +94,7 @@ in
       '';
     };
 
-    security.pki.caCertificateBlacklist = lib.mkOption {
+    security.pki.caCertificateBlocklistIgnoreNonMatching = lib.mkOption {
       type = lib.types.listOf lib.types.str;
       default = [ ];
       example = [
@@ -83,10 +104,42 @@ in
         "Certification Authority of WoSign G2"
       ];
       description = ''
-        A list of blacklisted CA certificate names that won't be imported from
-        the Mozilla Trust Store into
+        A list of CA certificate names that won't be trusted from
+        the Mozilla Trust Store in
         {file}`/etc/ssl/certs/ca-certificates.crt`. Use the
         names from that file.
+
+        Names that match no certificate in the Mozilla Trust Store only
+        produce a warning in the build log of the `nss-cacert` package.
+        This is so that your system build doesn't break later when upstream
+        removes a CA you blocklisted (which is common for distrusted CAs).
+        As a consequence, a typo in a name is not detected; check that the
+        blocklisted CAs are marked as not trusted in
+        {file}`/etc/ssl/certs/ca-certificates.crt`, or temporarily use
+        {option}`security.pki.caCertificateBlocklistFailOnNonMatching` and
+        switch back to this option once you've checked that the name is
+        correct.
+      '';
+    };
+
+    security.pki.caCertificateBlocklistFailOnNonMatching = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "CFCA EV ROOT" ];
+      description = ''
+        Like {option}`security.pki.caCertificateBlocklistIgnoreNonMatching`,
+        but the system build fails if one of these names matches no
+        certificate in the Mozilla Trust Store.
+
+        This detects typos in names, but it also means that the system build
+        **will break in the future** when upstream removes one of these CAs from
+        the Mozilla Trust Store, which is common for distrusted CAs.
+        Until you remove the name from this list, that stops all updates of the
+        system, including automatic security updates via
+        {option}`system.autoUpgrade`.
+
+        `security.pki.caCertificateBlacklist` is a deprecated alias of this
+        option.
       '';
     };
 
@@ -100,6 +153,9 @@ in
   };
 
   config = lib.mkMerge [
+    {
+      warnings = lib.optional options.security.pki.caCertificateBlacklist.isDefined "The option `security.pki.caCertificateBlacklist` is deprecated. It is an alias of `security.pki.caCertificateBlocklistFailOnNonMatching`, which fails the system build if a name matches no certificate in the Mozilla Trust Store. Upstream commonly removes distrusted CAs from it later, which then breaks the system build, and thus stops all updates, including automatic security updates via `system.autoUpgrade`. You can use `security.pki.caCertificateBlocklistFailOnNonMatching` to check that you got the names right, but use `security.pki.caCertificateBlocklistIgnoreNonMatching` (in particular in configurations you share with others) to not break automatic security updates when upstream CA certificate updates incorporate the removal.";
+    }
     (lib.mkIf cfg.installCACerts {
 
       # NixOS canonical location + Debian/Ubuntu/Arch/Gentoo compatibility.
