From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeronet: drop
Date: Thu, 03 Sep 2026 07:00:42 +0000
Message-ID: <559408.patch.bfd6ae072899@nixpkgs.nixlore.dev>
In-Reply-To: <559408@nixpkgs.nixlore.dev>
References: <559408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559408/commits/bfd6ae072899705974f605b8fa8bbdeceb9d1a8c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is unmaintained and vulnerable: https://github.com/HelloZeroNet/ZeroNet
---
 nixos/modules/services/networking/zeronet.nix |  4 +-
 pkgs/by-name/ze/zeronet/package.nix           | 62 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 3 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/by-name/ze/zeronet/package.nix

diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
index 920885bfd4cc..c34072623eae 100644
--- a/nixos/modules/services/networking/zeronet.nix
+++ b/nixos/modules/services/networking/zeronet.nix
@@ -43,7 +43,7 @@ with lib;
   options.services.zeronet = {
     enable = mkEnableOption "zeronet";
 
-    package = mkPackageOption pkgs "zeronet" { };
+    package = mkPackageOption pkgs "zeronet-conservancy" { };
 
     settings = mkOption {
       type =
@@ -134,6 +134,6 @@ with lib;
   ];
 
   meta = {
-    inherit (pkgs.zeronet.meta) maintainers;
+    inherit (pkgs.zeronet-conservancy.meta) maintainers;
   };
 }
diff --git a/pkgs/by-name/ze/zeronet/package.nix b/pkgs/by-name/ze/zeronet/package.nix
deleted file mode 100644
index 358a40052975..000000000000
--- a/pkgs/by-name/ze/zeronet/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "zeronet";
-  version = "0.7.1";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "HelloZeroNet";
-    repo = "ZeroNet";
-    rev = "v${version}";
-    sha256 = "04prgicm0yjh2klcxdgwx1mvlsxxi2bdkzfcvysvixbgq20wjvdk";
-  };
-
-  propagatedBuildInputs = with python3Packages; [
-    gevent
-    msgpack
-    base58
-    merkletools
-    rsa
-    pysocks
-    pyasn1
-    websocket-client
-    gevent-websocket
-    rencode
-    python-bitcoinlib
-    maxminddb
-    pyopenssl
-  ];
-
-  buildPhase = ''
-    ${python3Packages.python.pythonOnBuildForHost.interpreter} -O -m compileall .
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share
-    cp -r plugins src tools *.py $out/share/
-  '';
-
-  postFixup = ''
-    makeWrapper "$out/share/zeronet.py" "$out/bin/zeronet" \
-      --set PYTHONPATH "$PYTHONPATH" \
-      --set PATH ${python3Packages.python}/bin
-  '';
-
-  meta = {
-    description = "Decentralized websites using Bitcoin crypto and BitTorrent network";
-    homepage = "https://zeronet.io/";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ fgaz ];
-    knownVulnerabilities = [
-      ''
-        Unmaintained. Probable XSS/code injection vulnerability.
-        Switching to the maintained zeronet-conservancy package is recommended
-      ''
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35cbb274e051..0106644aa94a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3055,6 +3055,7 @@ mapAliases {
   zeroadPackages.zeroad-data = throw "'zeroadPackages.zeroad-data' has been renamed to/replaced by 'zeroad-data'"; # Converted to throw 2025-10-27
   zeroadPackages.zeroad-unwrapped = throw "'zeroadPackages.zeroad-unwrapped' has been renamed to/replaced by 'zeroad-unwrapped'"; # Converted to throw 2025-10-27
   zeromq4 = throw "'zeromq4' has been renamed to/replaced by 'zeromq'"; # Converted to throw 2025-10-27
+  zeronet = throw "'zeronet' has been removed because the upstream project is unmaintained and vulnerable. Use 'zeronet-conservancy' instead."; # Added 2026-09-02
   zfs_2_2 = throw "'zfs_2_2' has been removed, upgrade to a newer version instead"; # Added 2025-11-08
   zfsStable = throw "'zfsStable' has been renamed to/replaced by 'zfs'"; # Converted to throw 2025-10-27
   zfsUnstable = throw "'zfsUnstable' has been renamed to/replaced by 'zfs_unstable'"; # Converted to throw 2025-10-27
