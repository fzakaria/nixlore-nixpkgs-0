From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] miniupnpd: drop legacy iptables support
Date: Fri, 25 Sep 2026 20:15:09 +0000
Message-ID: <566944.patch.269c990ff1f9@nixpkgs.nixlore.dev>
In-Reply-To: <566944@nixpkgs.nixlore.dev>
References: <566944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566944/commits/269c990ff1f93246b31693ad7d1ed38556578638
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The legacy backend cannot run with the default NixOS kernel because the
ip_tables modules it requires are no longer built. Make nftables the
sole backend and retain miniupnpd-nftables as a compatibility alias.

Assisted-by: Codex, gpt-5.6-sol high
---
 pkgs/by-name/mi/miniupnpd/package.nix | 65 ++++++---------------------
 pkgs/top-level/all-packages.nix       |  2 +-
 2 files changed, 15 insertions(+), 52 deletions(-)

diff --git a/pkgs/by-name/mi/miniupnpd/package.nix b/pkgs/by-name/mi/miniupnpd/package.nix
index 866d90da10be..71b54b1b4707 100644
--- a/pkgs/by-name/mi/miniupnpd/package.nix
+++ b/pkgs/by-name/mi/miniupnpd/package.nix
@@ -2,49 +2,27 @@
   stdenv,
   lib,
   fetchurl,
-  iptables-legacy,
   libuuid,
   linuxHeaders,
   openssl,
   pkg-config,
   which,
-  iproute2,
-  gnused,
   coreutils,
-  gnugrep,
-  gawk,
   makeWrapper,
   nixosTests,
-  firewall ? "iptables",
   nftables,
   libmnl,
   libnftnl,
 }:
 
 let
-  scriptBinEnv =
-    lib.makeBinPath
-      {
-        iptables = [
-          # needed for dirname in ip{,6}tables_*.sh
-          coreutils
-          # used in miniupnpd_functions.sh:
-          which
-          iproute2
-          iptables-legacy
-          gnused
-          gnugrep
-          gawk
-        ];
-        nftables = [
-          # needed for dirname in nft_*.sh & cat in nft_init.sh
-          coreutils
-          # used in miniupnpd_functions.sh:
-          which
-          nftables
-        ];
-      }
-      .${firewall};
+  scriptBinEnv = lib.makeBinPath [
+    # needed for dirname in nft_*.sh & cat in nft_init.sh
+    coreutils
+    # used in miniupnpd_functions.sh:
+    which
+    nftables
+  ];
 in
 stdenv.mkDerivation rec {
   pname = "miniupnpd";
@@ -56,11 +34,8 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    iptables-legacy
     libuuid
     openssl
-  ]
-  ++ lib.optionals (firewall == "nftables") [
     libmnl
     libnftnl
   ];
@@ -78,7 +53,7 @@ stdenv.mkDerivation rec {
     "--host-os=${stdenv.hostPlatform.uname.system}"
     "--host-os-version=${linuxHeaders.version}"
     "--host-machine=${stdenv.hostPlatform.uname.processor}"
-    "--firewall=${firewall}"
+    "--firewall=nftables"
     # allow using various config options
     "--ipv6"
     "--igd2"
@@ -94,24 +69,12 @@ stdenv.mkDerivation rec {
     "INSTALLPREFIX=$(out)"
   ];
 
-  postFixup =
-    {
-      # Ideally we'd prefer using system's config.firewall.package here for iptables,
-      # however for some reason switching --prefix to --suffix breaks the script
-      iptables = ''
-        for script in $out/etc/miniupnpd/ip{,6}tables_{init,removeall}.sh
-        do
-          wrapProgram $script --prefix PATH : '${scriptBinEnv}:$PATH'
-        done
-      '';
-      nftables = ''
-        for script in $out/etc/miniupnpd/nft_{delete_chain,flush,init,removeall}.sh
-        do
-          wrapProgram $script --suffix PATH : '${scriptBinEnv}:$PATH'
-        done
-      '';
-    }
-    .${firewall};
+  postFixup = ''
+    for script in $out/etc/miniupnpd/nft_{delete_chain,flush,init,removeall}.sh
+    do
+      wrapProgram "$script" --suffix PATH : '${scriptBinEnv}'
+    done
+  '';
 
   passthru.tests = {
     bittorrent-integration = nixosTests.bittorrent;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7aff3bab81ca..9763cf1697ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2202,7 +2202,7 @@ with pkgs;
 
   mcstatus = with python3Packages; toPythonApplication mcstatus;
 
-  miniupnpd-nftables = miniupnpd.override { firewall = "nftables"; };
+  miniupnpd-nftables = miniupnpd;
 
   mjpegtoolsFull = mjpegtools.override {
     withMinimal = false;
