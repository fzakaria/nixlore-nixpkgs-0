From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libpcap: enable "withBluez" by default on supported platforms
Date: Tue, 29 Jul 2025 00:12:20 +0000
Message-ID: <429225.patch.d3042a53c45d@nixpkgs.nixlore.dev>
In-Reply-To: <429225@nixpkgs.nixlore.dev>
References: <429225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429225/commits/d3042a53c45d97e17b7ca3b725fad4e25574d436
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and move bluez to the correct `buildInputs` set (not
`nativeBuildInputs`)
---
 pkgs/by-name/li/libpcap/package.nix | 15 +++++++++++----
 pkgs/top-level/unixtools.nix        |  5 ++++-
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libpcap/package.nix b/pkgs/by-name/li/libpcap/package.nix
index 1e77e3388084..09b5ae0013c5 100644
--- a/pkgs/by-name/li/libpcap/package.nix
+++ b/pkgs/by-name/li/libpcap/package.nix
@@ -8,7 +8,10 @@
   libnl,
   libxcrypt,
   pkg-config,
-  withBluez ? false,
+  withBluez ? lib.meta.availableOn stdenv.hostPlatform bluez,
+  # `withRemote` disabled by default because:
+  # > configure: WARNING: Remote packet capture may expose libpcap-based
+  # > applications to attacks by malicious remote capture servers!
   withRemote ? false,
 
   # for passthru.tests
@@ -32,14 +35,15 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [ libnl ] ++ lib.optionals withRemote [ libxcrypt ];
+    lib.optionals stdenv.hostPlatform.isLinux [ libnl ]
+    ++ lib.optionals withBluez [ bluez.dev ]
+    ++ lib.optionals withRemote [ libxcrypt ];
 
   nativeBuildInputs = [
     flex
     bison
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ]
-  ++ lib.optionals withBluez [ bluez.dev ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
 
   # We need to force the autodetection because detection doesn't
   # work in pure build environments.
@@ -49,6 +53,9 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--disable-universal"
   ]
+  ++ lib.optionals withBluez [
+    "--enable-bluetooth"
+  ]
   ++ lib.optionals withRemote [
     "--enable-remote"
   ]
diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index 21c2ede1794e..61fac802bf1e 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -207,7 +207,10 @@ let
       darwin = pkgs.darwin.shell_cmds;
     };
     sysctl = {
-      linux = pkgs.procps;
+      linux = pkgs.procps.override {
+        # bypass sysctl -> systemd -> sysctl dependency loop
+        withSystemd = false;
+      };
       darwin = pkgs.darwin.system_cmds;
       freebsd = pkgs.freebsd.sysctl;
       openbsd = pkgs.openbsd.sysctl;
