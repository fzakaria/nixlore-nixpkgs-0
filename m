From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libpcap: enable dbus and rdma on supported platforms
Date: Tue, 29 Jul 2025 00:12:23 +0000
Message-ID: <429225.patch.a5afd92bcd02@nixpkgs.nixlore.dev>
In-Reply-To: <429225@nixpkgs.nixlore.dev>
References: <429225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429225/commits/a5afd92bcd0277621d2f9e38f4bbc34ead79b7e2
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpcap/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libpcap/package.nix b/pkgs/by-name/li/libpcap/package.nix
index 44b0b630814f..013aed583a02 100644
--- a/pkgs/by-name/li/libpcap/package.nix
+++ b/pkgs/by-name/li/libpcap/package.nix
@@ -3,12 +3,15 @@
   stdenv,
   bison,
   bluez,
+  dbus,
   fetchurl,
   flex,
   libnl,
   libxcrypt,
   pkg-config,
+  rdma-core,
   withBluez ? lib.meta.availableOn stdenv.hostPlatform bluez,
+  withRdma ? lib.meta.availableOn stdenv.hostPlatform rdma-core,
   # `withRemote` disabled by default because:
   # > configure: WARNING: Remote packet capture may expose libpcap-based
   # > applications to attacks by malicious remote capture servers!
@@ -34,10 +37,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-N87ZChmjAqfzLkWCJKAMNlwReQXCzTWsVEtogKgUiPA=";
   };
 
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [ libnl ]
-    ++ lib.optionals withBluez [ bluez.dev ]
-    ++ lib.optionals withRemote [ libxcrypt ];
+  buildInputs = [
+    dbus
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ libnl ]
+  ++ lib.optionals withBluez [ bluez.dev ]
+  ++ lib.optionals withRdma [ rdma-core ]
+  ++ lib.optionals withRemote [ libxcrypt ];
 
   nativeBuildInputs = [
     bison
@@ -48,8 +54,10 @@ stdenv.mkDerivation rec {
   # We need to force the autodetection because detection doesn't
   # work in pure build environments.
   configureFlags = [
+    "--enable-dbus"
     "--with-pcap=${if stdenv.hostPlatform.isLinux then "linux" else "bpf"}"
     (lib.enableFeature withBluez "bluetooth")
+    (lib.enableFeature withRdma "rdma")
     (lib.enableFeature withRemote "remote")
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
