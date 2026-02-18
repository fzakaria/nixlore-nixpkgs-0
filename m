From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] nsd: refactor and move to pkgs/by-name
Date: Wed, 18 Feb 2026 23:03:37 +0000
Message-ID: <491903.patch.4a64fcb81024@nixpkgs.nixlore.dev>
In-Reply-To: <491903@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903/commits/4a64fcb81024749ae780a2bb4d0a9eb3e0fcd7f6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsd/package.nix  | 94 ++++++++++++++++++++++++++++++++
 pkgs/servers/dns/nsd/default.nix | 89 ------------------------------
 pkgs/top-level/all-packages.nix  |  2 -
 3 files changed, 94 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/ns/nsd/package.nix
 delete mode 100644 pkgs/servers/dns/nsd/default.nix

diff --git a/pkgs/by-name/ns/nsd/package.nix b/pkgs/by-name/ns/nsd/package.nix
new file mode 100644
index 000000000000..46f17f508721
--- /dev/null
+++ b/pkgs/by-name/ns/nsd/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libevent,
+  openssl,
+  pkg-config,
+  systemdMinimal,
+  nixosTests,
+  config,
+  # set default options for config values
+  # maybe TODO: move these into a proper module
+  # (after https://github.com/NixOS/nixpkgs/pull/489889?)
+  bind8Stats ? config.nsd.bind8Stats or false,
+  checking ? config.nsd.checking or false,
+  ipv6 ? config.nsd.ipv6 or true,
+  mmap ? config.nsd.mmap or false,
+  minimalResponses ? config.nsd.minimalResponses or true,
+  nsec3 ? config.nsd.nsec3 or true,
+  ratelimit ? config.nsd.ratelimit or false,
+  recvmmsg ? config.nsd.recvmmsg or false,
+  rootServer ? config.nsd.rootServer or false,
+  rrtypes ? config.nsd.rrtypes or false,
+  zoneStats ? config.nsd.zoneStats or false,
+  withSystemd ? config.nsd.withSystemd or (lib.meta.availableOn stdenv.hostPlatform systemdMinimal),
+  configFile ? config.nsd.configFile or "/etc/nsd/nsd.conf",
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nsd";
+  version = "4.12.0";
+
+  src = fetchurl {
+    url = "https://www.nlnetlabs.nl/downloads/nsd/nsd-${finalAttrs.version}.tar.gz";
+    hash = "sha256-+ezCz3m6UFgPLfYpGO/EQAhMW/EQV9tEwZqpZDzUteg=";
+  };
+
+  nativeBuildInputs = lib.optionals withSystemd [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libevent
+    openssl
+  ]
+  ++ lib.optionals withSystemd [
+    systemdMinimal
+  ];
+
+  enableParallelBuilding = true;
+
+  # TODO: prePatch doesn't actually get executed because patchPhase is overridden
+  prePatch = ''
+    substituteInPlace nsd-control-setup.sh.in --replace openssl ${openssl}/bin/openssl
+  '';
+
+  patchPhase = ''
+    sed 's@$(INSTALL_DATA) nsd.conf.sample $(DESTDIR)$(nsdconfigfile).sample@@g' -i Makefile.in
+  '';
+
+  configureFlags =
+    let
+      edf = c: o: if c then [ "--enable-${o}" ] else [ "--disable-${o}" ];
+    in
+    edf bind8Stats "bind8-stats"
+    ++ edf checking "checking"
+    ++ edf ipv6 "ipv6"
+    ++ edf mmap "mmap"
+    ++ edf minimalResponses "minimal-responses"
+    ++ edf nsec3 "nsec3"
+    ++ edf ratelimit "ratelimit"
+    ++ edf recvmmsg "recvmmsg"
+    ++ edf rootServer "root-server"
+    ++ edf rrtypes "draft-rrtypes"
+    ++ edf zoneStats "zone-stats"
+    ++ edf withSystemd "systemd"
+    ++ [
+      "--with-ssl=${openssl.dev}"
+      "--with-libevent=${libevent.dev}"
+      "--with-nsd_conf_file=${configFile}"
+      "--with-configdir=etc/nsd"
+    ];
+
+  passthru.tests = {
+    inherit (nixosTests) nsd;
+  };
+
+  meta = {
+    homepage = "https://www.nlnetlabs.nl";
+    description = "Authoritative only, high performance, simple and open source name server";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/dns/nsd/default.nix b/pkgs/servers/dns/nsd/default.nix
deleted file mode 100644
index e0cbb46ff7e4..000000000000
--- a/pkgs/servers/dns/nsd/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libevent,
-  openssl,
-  pkg-config,
-  systemdMinimal,
-  nixosTests,
-  bind8Stats ? false,
-  checking ? false,
-  ipv6 ? true,
-  mmap ? false,
-  minimalResponses ? true,
-  nsec3 ? true,
-  ratelimit ? false,
-  recvmmsg ? false,
-  rootServer ? false,
-  rrtypes ? false,
-  zoneStats ? false,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
-  configFile ? "/etc/nsd/nsd.conf",
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nsd";
-  version = "4.12.0";
-
-  src = fetchurl {
-    url = "https://www.nlnetlabs.nl/downloads/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-+ezCz3m6UFgPLfYpGO/EQAhMW/EQV9tEwZqpZDzUteg=";
-  };
-
-  prePatch = ''
-    substituteInPlace nsd-control-setup.sh.in --replace openssl ${openssl}/bin/openssl
-  '';
-
-  nativeBuildInputs = lib.optionals withSystemd [
-    pkg-config
-  ];
-
-  buildInputs = [
-    libevent
-    openssl
-  ]
-  ++ lib.optionals withSystemd [
-    systemdMinimal
-  ];
-
-  enableParallelBuilding = true;
-
-  configureFlags =
-    let
-      edf = c: o: if c then [ "--enable-${o}" ] else [ "--disable-${o}" ];
-    in
-    edf bind8Stats "bind8-stats"
-    ++ edf checking "checking"
-    ++ edf ipv6 "ipv6"
-    ++ edf mmap "mmap"
-    ++ edf minimalResponses "minimal-responses"
-    ++ edf nsec3 "nsec3"
-    ++ edf ratelimit "ratelimit"
-    ++ edf recvmmsg "recvmmsg"
-    ++ edf rootServer "root-server"
-    ++ edf rrtypes "draft-rrtypes"
-    ++ edf zoneStats "zone-stats"
-    ++ edf withSystemd "systemd"
-    ++ [
-      "--with-ssl=${openssl.dev}"
-      "--with-libevent=${libevent.dev}"
-      "--with-nsd_conf_file=${configFile}"
-      "--with-configdir=etc/nsd"
-    ];
-
-  patchPhase = ''
-    sed 's@$(INSTALL_DATA) nsd.conf.sample $(DESTDIR)$(nsdconfigfile).sample@@g' -i Makefile.in
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) nsd;
-  };
-
-  meta = {
-    homepage = "https://www.nlnetlabs.nl";
-    description = "Authoritative only, high performance, simple and open source name server";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0bec92c53e1..673e6810e21f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8337,8 +8337,6 @@ with pkgs;
     ];
   };
 
-  nsd = callPackage ../servers/dns/nsd (config.nsd or { });
-
   nsdiff = perlPackages.nsdiff;
 
   openafs = callPackage ../servers/openafs/1.8 { };
