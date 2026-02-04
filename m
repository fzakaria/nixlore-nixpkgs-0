From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thunderbird: allow picking rnp library at runtime
Date: Wed, 04 Feb 2026 23:15:31 +0000
Message-ID: <487070.patch.7246d9993283@nixpkgs.nixlore.dev>
In-Reply-To: <487070@nixpkgs.nixlore.dev>
References: <487070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487070/commits/7246d99932834cc9d81b2a375c633d7dd8da4285
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cost to include sequoia-octopus-librnp amounts to 13 MB (a 4%
increase). While we still default to the included rnp library you can now
set MOZ_RNP_FLAVOR=sequoia-octopus-librnp to load the version based on
sequoia.
---
 .../mailreaders/thunderbird/librnp-flavor.patch   | 15 +++++++++++++++
 .../mailreaders/thunderbird/packages.nix          |  8 ++++++++
 pkgs/build-support/build-mozilla-mach/default.nix |  4 +++-
 3 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/mailreaders/thunderbird/librnp-flavor.patch

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/librnp-flavor.patch b/pkgs/applications/networking/mailreaders/thunderbird/librnp-flavor.patch
new file mode 100644
index 000000000000..351935d94fb4
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/thunderbird/librnp-flavor.patch
@@ -0,0 +1,15 @@
+diff --git a/comm/mail/extensions/openpgp/content/modules/RNPLib.sys.mjs b/comm/mail/extensions/openpgp/content/modules/RNPLib.sys.mjs
+index 102e608..0a972ae 100644
+--- a/comm/mail/extensions/openpgp/content/modules/RNPLib.sys.mjs
++++ b/comm/mail/extensions/openpgp/content/modules/RNPLib.sys.mjs
+@@ -41,8 +41,9 @@ function tryLoadRNP(name, suffix) {
+ 
+ function loadExternalRNPLib() {
+   if (!librnp) {
++    const rnpFlavor = Services.env.get("MOZ_RNP_FLAVOR") || "rnp";
+     // Try loading librnp.so, librnp.dylib, or rnp.dll first
+-    tryLoadRNP("rnp", "");
++    tryLoadRNP(rnpFlavor, "");
+   }
+ 
+   if (!librnp && (systemOS === "winnt" || systemOS === "darwin")) {
diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index 43117b3af188..efd774cce7e3 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -8,6 +8,7 @@
   icu78,
   fetchpatch2,
   config,
+  sequoia-octopus-librnp,
 }:
 
 let
@@ -47,7 +48,14 @@ let
       extraPatches = [
         # The file to be patched is different from firefox's `no-buildconfig-ffx90.patch`.
         (if lib.versionOlder version "140" then ./no-buildconfig.patch else ./no-buildconfig-tb140.patch)
+        # Allow changing between librnp.so and sequoia-octopus-librnp.so at runtime
+        ./librnp-flavor.patch
       ];
+      extraPostInstall = if stdenv.hostPlatform.isLinux then ''
+        ln -s ${lib.getLib sequoia-octopus-librnp}/lib/libsequoia_octopus_librnp.so $out/lib/
+      '' else ''
+        ln -s ${lib.getLib sequoia-octopus-librnp}/lib/libsequoia_octopus_librnp.dylib $out/Applications/Thunderbird.app/Contents/MacOS/
+      '';
       extraPassthru = {
         icu77 = icu77';
         icu78 = icu78';
diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 183f717d6c4b..9cfc2a92fe6a 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -14,6 +14,7 @@
   unpackPhase ? null,
   extraPatches ? [ ],
   extraPostPatch ? "",
+  extraPostInstall ? "",
   extraNativeBuildInputs ? [ ],
   extraConfigureFlags ? [ ],
   extraBuildInputs ? [ ],
@@ -694,7 +695,8 @@ buildStdenv.mkDerivation {
       install -Dvm644 ${defaultPrefsFile} "$resourceDir/browser/defaults/preferences/nixos-default-prefs.js"
 
       cd ..
-    '';
+    ''
+    + extraPostInstall;
 
   postFixup = lib.optionalString (crashreporterSupport && buildStdenv.hostPlatform.isLinux) ''
     patchelf --add-rpath "${lib.makeLibraryPath [ curl ]}" $out/lib/${binaryName}/crashreporter
