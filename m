From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] hw-probe: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:18 +0000
Message-ID: <514031.patch.7cf9c774850a@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/7cf9c774850a1eb6d3db3697499203d3331dbf05
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hw-probe/package.nix   | 152 ++++++++++++++++++++++++
 pkgs/tools/system/hw-probe/default.nix | 158 -------------------------
 pkgs/top-level/all-packages.nix        |   2 -
 3 files changed, 152 insertions(+), 160 deletions(-)
 create mode 100644 pkgs/by-name/hw/hw-probe/package.nix
 delete mode 100644 pkgs/tools/system/hw-probe/default.nix

diff --git a/pkgs/by-name/hw/hw-probe/package.nix b/pkgs/by-name/hw/hw-probe/package.nix
new file mode 100644
index 000000000000..ca3e9322fc56
--- /dev/null
+++ b/pkgs/by-name/hw/hw-probe/package.nix
@@ -0,0 +1,152 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+
+  # Perl libraries
+  perlPackages,
+
+  # Required
+  coreutils,
+  curl, # Preferred to using the Perl HTTP libs - according to hw-probe.
+  dmidecode,
+  gnugrep,
+  gnutar,
+  hwinfo,
+  iproute2,
+  kmod,
+  pciutils,
+  perl,
+  smartmontools,
+  usbutils,
+  v4l-utils,
+  xz,
+
+  # Conditionally recommended
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
+
+  # Recommended
+  withRecommended ? true, # Install recommended tools
+  mcelog,
+  hdparm,
+  acpica-tools,
+  drm_info,
+  mesa-demos,
+  memtester,
+  sysstat,
+  cpuid,
+  util-linuxMinimal,
+  xinput,
+  libva-utils,
+  inxi,
+  vulkan-tools,
+  i2c-tools,
+  opensc,
+
+  # Suggested
+  withSuggested ? false, # Install (most) suggested tools
+  hplip,
+  sane-backends,
+  # , pnputils # pnputils (lspnp) isn't currently in nixpkgs and appears to be poorly maintained
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hw-probe";
+  version = "1.6.6";
+
+  src = fetchFromGitHub {
+    owner = "linuxhw";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-8dLfk2k7xG2CXMHfMPrpgq43j3ttj5a0bgNPEahl2rQ=";
+  };
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ perl ];
+
+  makeWrapperArgs =
+    let
+      requiredPrograms = [
+        hwinfo
+        dmidecode
+        smartmontools
+        pciutils
+        usbutils
+        iproute2 # (ip)
+        coreutils # (sort)
+        gnugrep
+        curl
+        gnutar
+        v4l-utils
+        xz
+        kmod # (lsmod)
+      ];
+      recommendedPrograms = [
+        mcelog
+        hdparm
+        acpica-tools
+        drm_info
+        mesa-demos
+        memtester
+        sysstat # (iostat)
+        util-linuxMinimal # (rfkill)
+        xinput
+        libva-utils # (vainfo)
+        inxi
+        vulkan-tools
+        i2c-tools
+        opensc
+      ]
+      # cpuid is only compatible with i686 and x86_64
+      ++ lib.optional (lib.elem stdenv.hostPlatform.system cpuid.meta.platforms) cpuid;
+      conditionallyRecommendedPrograms = lib.optional systemdSupport systemd; # (systemd-analyze)
+      suggestedPrograms = [
+        hplip # (hp-probe)
+        sane-backends # (sane-find-scanner)
+        # pnputils # (lspnp)
+      ];
+      programs =
+        requiredPrograms
+        ++ conditionallyRecommendedPrograms
+        ++ lib.optionals withRecommended recommendedPrograms
+        ++ lib.optionals withSuggested suggestedPrograms;
+    in
+    [
+      "--set"
+      "PERL5LIB"
+      "${perlPackages.makePerlPath [
+        perlPackages.LWP
+        perlPackages.LWPProtocolHttps
+        perlPackages.HTTPMessage
+        perlPackages.URI
+        perlPackages.HTTPDate
+        perlPackages.TryTiny
+      ]}"
+      "--prefix"
+      "PATH"
+      ":"
+      "${lib.makeBinPath programs}"
+    ];
+
+  postInstall = ''
+    wrapProgram $out/bin/hw-probe \
+      $makeWrapperArgs
+  '';
+
+  meta = {
+    description = "Probe for hardware, check operability and find drivers";
+    homepage = "https://github.com/linuxhw/hw-probe";
+    platforms = with lib.platforms; (linux ++ freebsd ++ netbsd ++ openbsd);
+    license = with lib.licenses; [
+      lgpl21
+      bsdOriginal
+    ];
+    maintainers = with lib.maintainers; [ rehno-lindeque ];
+    mainProgram = "hw-probe";
+  };
+}
diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
deleted file mode 100644
index 6cddbaf022fd..000000000000
--- a/pkgs/tools/system/hw-probe/default.nix
+++ /dev/null
@@ -1,158 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  makePerlPath,
-
-  # Perl libraries
-  LWP,
-  LWPProtocolHttps,
-  HTTPMessage,
-  HTTPDate,
-  URI,
-  TryTiny,
-
-  # Required
-  coreutils,
-  curl, # Preferred to using the Perl HTTP libs - according to hw-probe.
-  dmidecode,
-  gnugrep,
-  gnutar,
-  hwinfo,
-  iproute2,
-  kmod,
-  pciutils,
-  perl,
-  smartmontools,
-  usbutils,
-  v4l-utils,
-  xz,
-
-  # Conditionally recommended
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
-
-  # Recommended
-  withRecommended ? true, # Install recommended tools
-  mcelog,
-  hdparm,
-  acpica-tools,
-  drm_info,
-  mesa-demos,
-  memtester,
-  sysstat,
-  cpuid,
-  util-linuxMinimal,
-  xinput,
-  libva-utils,
-  inxi,
-  vulkan-tools,
-  i2c-tools,
-  opensc,
-
-  # Suggested
-  withSuggested ? false, # Install (most) suggested tools
-  hplip,
-  sane-backends,
-  # , pnputils # pnputils (lspnp) isn't currently in nixpkgs and appears to be poorly maintained
-}:
-
-stdenv.mkDerivation rec {
-  pname = "hw-probe";
-  version = "1.6.6";
-
-  src = fetchFromGitHub {
-    owner = "linuxhw";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-8dLfk2k7xG2CXMHfMPrpgq43j3ttj5a0bgNPEahl2rQ=";
-  };
-
-  makeFlags = [ "prefix=$(out)" ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildInputs = [ perl ];
-
-  makeWrapperArgs =
-    let
-      requiredPrograms = [
-        hwinfo
-        dmidecode
-        smartmontools
-        pciutils
-        usbutils
-        iproute2 # (ip)
-        coreutils # (sort)
-        gnugrep
-        curl
-        gnutar
-        v4l-utils
-        xz
-        kmod # (lsmod)
-      ];
-      recommendedPrograms = [
-        mcelog
-        hdparm
-        acpica-tools
-        drm_info
-        mesa-demos
-        memtester
-        sysstat # (iostat)
-        util-linuxMinimal # (rfkill)
-        xinput
-        libva-utils # (vainfo)
-        inxi
-        vulkan-tools
-        i2c-tools
-        opensc
-      ]
-      # cpuid is only compatible with i686 and x86_64
-      ++ lib.optional (lib.elem stdenv.hostPlatform.system cpuid.meta.platforms) cpuid;
-      conditionallyRecommendedPrograms = lib.optional systemdSupport systemd; # (systemd-analyze)
-      suggestedPrograms = [
-        hplip # (hp-probe)
-        sane-backends # (sane-find-scanner)
-        # pnputils # (lspnp)
-      ];
-      programs =
-        requiredPrograms
-        ++ conditionallyRecommendedPrograms
-        ++ lib.optionals withRecommended recommendedPrograms
-        ++ lib.optionals withSuggested suggestedPrograms;
-    in
-    [
-      "--set"
-      "PERL5LIB"
-      "${makePerlPath [
-        LWP
-        LWPProtocolHttps
-        HTTPMessage
-        URI
-        HTTPDate
-        TryTiny
-      ]}"
-      "--prefix"
-      "PATH"
-      ":"
-      "${lib.makeBinPath programs}"
-    ];
-
-  postInstall = ''
-    wrapProgram $out/bin/hw-probe \
-      $makeWrapperArgs
-  '';
-
-  meta = {
-    description = "Probe for hardware, check operability and find drivers";
-    homepage = "https://github.com/linuxhw/hw-probe";
-    platforms = with lib.platforms; (linux ++ freebsd ++ netbsd ++ openbsd);
-    license = with lib.licenses; [
-      lgpl21
-      bsdOriginal
-    ];
-    maintainers = with lib.maintainers; [ rehno-lindeque ];
-    mainProgram = "hw-probe";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e0171195d70..c7033cd074ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2423,8 +2423,6 @@ with pkgs;
 
   humanfriendly = with python3Packages; toPythonApplication humanfriendly;
 
-  hw-probe = perlPackages.callPackage ../tools/system/hw-probe { };
-
   hyphen = callPackage ../development/libraries/hyphen { };
 
   hyphenDicts = recurseIntoAttrs (callPackages ../development/libraries/hyphen/dictionaries.nix { });
