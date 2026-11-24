From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] modsecurity-crs: 3.3.4 -> 4.31.0
Date: Tue, 24 Nov 2026 07:01:06 +0000
Message-ID: <592450.patch.8a9d06d7e044@nixpkgs.nixlore.dev>
In-Reply-To: <592450@nixpkgs.nixlore.dev>
References: <592450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592450/commits/8a9d06d7e0446f3cb42b6d0c6983762307e66f93
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/coreruleset/coreruleset/releases/tag/v4.31.0
---
 doc/release-notes/rl-2705.section.md        |  7 ++++
 pkgs/by-name/mo/modsecurity-crs/package.nix | 37 ++++++++++++++-------
 2 files changed, 32 insertions(+), 12 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 824474d9a0d7..bd4916ec9b8e 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -33,6 +33,13 @@
   The default format changed from `UDBZ` to `ULFO`, `UDRW` is replaced by `RAW`, `compression_level` is ignored, and `license` is deprecated.
   See the [upstream release notes](https://github.com/dmgbuild/dmgbuild/releases/tag/v2.0.0) for all breaking changes.
 
+- `modsecurity-crs` has been updated from 3.3.4 to 4.31.0.
+  - `crs-setup.conf` variables were added, renamed, and removed; recreate it from `share/modsecurity-crs/crs-setup.conf.example`.
+  - Rule IDs and paranoia levels changed; review custom exclusions such as `SecRuleRemoveById`.
+  - The application-specific exclusion rules (`REQUEST-903.*`, e.g. for WordPress or Nextcloud) have been replaced by CRS plugins, which `modsecurity-crs.load.example` now loads from `/etc/modsecurity/crs/plugins/`.
+
+  See the [upstream migration guide](https://coreruleset.org/20260330/migrating-crs-3-to-4-part-1-overview/) for details.
+
 ## Other Notable Changes {#sec-nixpkgs-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/mo/modsecurity-crs/package.nix b/pkgs/by-name/mo/modsecurity-crs/package.nix
index d17eb2eb5e51..d2eee6931fa2 100644
--- a/pkgs/by-name/mo/modsecurity-crs/package.nix
+++ b/pkgs/by-name/mo/modsecurity-crs/package.nix
@@ -1,41 +1,54 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  version = "3.3.4";
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "modsecurity-crs";
+  version = "4.31.0";
 
   src = fetchFromGitHub {
     owner = "coreruleset";
     repo = "coreruleset";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-WDJW4K85YdHrw9cys3LrnZUoTxc0WhiuCW6CiC1cAbk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jyhPin4jM3uLQ/JUPPsUL0I4Mn+NvmLhOuVLRAZVAo0=";
   };
 
+  dontConfigure = true;
+  dontBuild = true;
+
   installPhase = ''
-    install -D -m444 -t $out/rules ${finalAttrs.src}/rules/*.conf
-    install -D -m444 -t $out/rules ${finalAttrs.src}/rules/*.data
-    install -D -m444 -t $out/share/doc/modsecurity-crs ${finalAttrs.src}/*.md
-    install -D -m444 -t $out/share/doc/modsecurity-crs ${finalAttrs.src}/{CHANGES,INSTALL,LICENSE}
-    install -D -m444 -t $out/share/modsecurity-crs ${finalAttrs.src}/rules/*.example
-    install -D -m444 -t $out/share/modsecurity-crs ${finalAttrs.src}/crs-setup.conf.example
+    runHook preInstall
+
+    install -D -m444 -t $out/rules rules/*.conf rules/*.data
+    install -D -m444 -t $out/share/doc/modsecurity-crs \
+      {CHANGES,INSTALL,KNOWN_BUGS,PLUGIN-CONTRACT,README}.md LICENSE
+    install -D -m444 -t $out/share/modsecurity-crs rules/*.example crs-setup.conf.example
     cat > $out/share/modsecurity-crs/modsecurity-crs.load.example <<EOF
     ##
     ## This is a sample file for loading OWASP CRS's rules.
     ##
     Include /etc/modsecurity/crs/crs-setup.conf
+    IncludeOptional /etc/modsecurity/crs/plugins/*-config.conf
+    IncludeOptional /etc/modsecurity/crs/plugins/*-before.conf
     IncludeOptional /etc/modsecurity/crs/REQUEST-900-EXCLUSION-RULES-BEFORE-CRS.conf
     Include $out/rules/*.conf
     IncludeOptional /etc/modsecurity/crs/RESPONSE-999-EXCLUSION-RULES-AFTER-CRS.conf
+    IncludeOptional /etc/modsecurity/crs/plugins/*-after.conf
     EOF
+
+    runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://coreruleset.org";
-    description = ''
+    changelog = "https://github.com/coreruleset/coreruleset/releases/tag/${finalAttrs.src.tag}";
+    description = "OWASP CRS, generic attack detection rules for ModSecurity and compatible WAFs";
+    longDescription = ''
       The OWASP ModSecurity Core Rule Set is a set of generic attack detection
       rules for use with ModSecurity or compatible web application firewalls.
     '';
