From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dsniff: remove
Date: Fri, 27 Nov 2026 17:30:58 +0000
Message-ID: <594270.patch.bf1c976c9529@nixpkgs.nixlore.dev>
In-Reply-To: <594270@nixpkgs.nixlore.dev>
References: <594270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594270/commits/bf1c976c95296800aa74dc41fda476c1d810b9c4
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsniff/package.nix | 146 -----------------------------
 pkgs/top-level/aliases.nix         |   1 +
 2 files changed, 1 insertion(+), 146 deletions(-)
 delete mode 100644 pkgs/by-name/ds/dsniff/package.nix

diff --git a/pkgs/by-name/ds/dsniff/package.nix b/pkgs/by-name/ds/dsniff/package.nix
deleted file mode 100644
index 1caefa39f664..000000000000
--- a/pkgs/by-name/ds/dsniff/package.nix
+++ /dev/null
@@ -1,146 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  autoreconfHook,
-  libpcap,
-  db,
-  glib,
-  libnet,
-  libnids,
-  symlinkJoin,
-  openssl,
-  rpcsvc-proto,
-  libtirpc,
-  libnsl,
-  libnl,
-}:
-
-let
-  /*
-    dsniff's build system unconditionally wants static libraries and does not
-    support multi output derivations. We do some overriding to give it
-    satisfaction.
-  */
-  staticdb = symlinkJoin {
-    inherit (db) name;
-    paths = with db.overrideAttrs { dontDisableStatic = true; }; [
-      out
-      dev
-    ];
-    postBuild = ''
-      rm $out/lib/*.so*
-    '';
-  };
-  pcap = symlinkJoin {
-    inherit (libpcap) name;
-    paths =
-      let
-        staticlibpcap = libpcap.overrideAttrs { dontDisableStatic = true; };
-      in
-      [
-        (lib.getInclude staticlibpcap)
-        (lib.getLib staticlibpcap)
-      ];
-    postBuild = ''
-      cp -rs $out/include/pcap $out/include/net
-      # check the presence of the files that ./configure expects
-      for i in $out/lib/libpcap.a $out/include/pcap.h $out/include/net/bpf.h; do
-        if ! test -f $i; then
-          echo $i is missing from output
-          exit 1
-        fi
-      done
-    '';
-  };
-  libnet' = libnet.overrideAttrs { dontDisableStatic = true; };
-  net = symlinkJoin {
-    inherit (libnet') name;
-    paths = [
-      (lib.getLib libnet')
-      (lib.getDev libnet')
-    ];
-    postBuild = ''
-      # prevent dynamic linking, now that we have a static library
-      rm $out/lib/*.so*
-    '';
-  };
-  nids = libnids.overrideAttrs {
-    dontDisableStatic = true;
-  };
-  ssl = symlinkJoin {
-    inherit (openssl) name;
-    paths = with openssl.override { static = true; }; [
-      out
-      dev
-    ];
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dsniff";
-  version = "2.4b1";
-  # upstream is so old that nearly every distribution packages the beta version.
-  # Also, upstream only serves the latest version, so we use debian's sources.
-  # this way we can benefit the numerous debian patches to be able to build
-  # dsniff with recent libraries.
-  src = fetchFromGitLab {
-    domain = "salsa.debian.org";
-    owner = "pkg-security-team";
-    repo = "dsniff";
-    tag = "debian/${finalAttrs.version}+debian-35";
-    hash = "sha256-RVv9USAHTVYnGgKygIPgfXpfjCYigJvScuzc2+1Uzfw=";
-    name = "dsniff.tar.gz";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    rpcsvc-proto
-  ];
-  buildInputs = [
-    glib
-    pcap
-    libtirpc
-    libnsl
-    libnl
-  ];
-
-  env = {
-    NIX_CFLAGS_LINK = toString [
-      "-lglib-2.0"
-      "-lpthread"
-      "-ltirpc"
-      "-lnl-3"
-      "-lnl-genl-3"
-    ];
-    NIX_CFLAGS_COMPILE = toString [
-      "-I${libtirpc.dev}/include/tirpc"
-      "-std=gnu17"
-    ];
-  };
-  postPatch = ''
-    for patch in debian/patches/*.patch; do
-      patch < $patch
-    done;
-  '';
-  configureFlags = [
-    "--with-db=${staticdb}"
-    "--with-libpcap=${pcap}"
-    "--with-libnet=${net}"
-    "--with-libnids=${nids}"
-    "--with-openssl=${ssl}"
-  ];
-
-  meta = {
-    description = "Collection of tools for network auditing and penetration testing";
-    longDescription = ''
-      dsniff, filesnarf, mailsnarf, msgsnarf, urlsnarf, and webspy passively monitor a network for interesting data (passwords, e-mail, files, etc.). arpspoof, dnsspoof, and macof facilitate the interception of network traffic normally unavailable to an attacker (e.g, due to layer-2 switching). sshmitm and webmitm implement active monkey-in-the-middle attacks against redirected SSH and HTTPS sessions by exploiting weak bindings in ad-hoc PKI.
-    '';
-    homepage = "https://www.monkey.org/~dugsong/dsniff/";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.symphorien ];
-    # bsd and solaris should work as well
-    platforms = lib.platforms.linux;
-
-    knownVulnerabilities = [ "CVE-2026-134753: Out of bound write" ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 47818725c470..4ff2eb3d9e07 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -784,6 +784,7 @@ mapAliases {
   drone-runner-exec = throw "'drone-runner-exec' has been removed as it was deprecated and archived upstream."; # Added 2026-07-20
   dsd = throw "dsd has been removed, as it was broken and lack of upstream maintenance"; # Added 2025-08-25
   dsearch = warnAlias "'dsearch' has been renamed to 'dux-search'" dux-search; # Added 2026-10-20
+  dsniff = throw "'dsniff' has been removed because it is unmaintained upstream and insecure C code parsing network packets as root. See CVE-2026-134753 for example. When one of the peers is on localhost, some of dsniff functionality is covered by `ss --kill` from 'iproute2' and 'mitmproxy'."; # Added 2026-11-27
   dspam = throw "'dspam' has been removed because upstream development ceased and the project has no active maintainer; consider another maintained spam filter."; # Added 2026-11-13
   dtv-scan-tables_linuxtv = throw "'dtv-scan-tables_linuxtv' has been renamed to/replaced by 'dtv-scan-tables'"; # Converted to throw 2025-10-27
   dtv-scan-tables_tvheadend = throw "'dtv-scan-tables_tvheadend' has been renamed to/replaced by 'dtv-scan-tables'"; # Converted to throw 2025-10-27
