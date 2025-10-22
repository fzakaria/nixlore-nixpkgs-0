From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] darwin.network_cmds: 698.60.4 -> 705.100.5
Date: Wed, 22 Oct 2025 00:37:39 +0000
Message-ID: <454402.patch.b207ba727d05@nixpkgs.nixlore.dev>
In-Reply-To: <454402@nixpkgs.nixlore.dev>
References: <454402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454402/commits/b207ba727d05aa5ed49e2d8cec4fe210ebf6bd27
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/network_cmds/compare/network_cmds-698.60.4...network_cmds-705.100.5
---
 .../darwin/apple-source-releases/network_cmds/package.nix | 8 ++++++--
 .../darwin/apple-source-releases/versions.json            | 4 ++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/network_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/network_cmds/package.nix
index a89dd162d3cc..ec9d4c32ca1f 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/network_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/network_cmds/package.nix
@@ -123,6 +123,7 @@ let
       #pragma once
       #include_next <net/route.h>
       $(sed -n \
+        -e '/^#define RTM_/p' \
         -e '/^struct rt_msghdr_ext\s*{/,/^};/p' \
         -e '/^struct rt_reach_info\s*{/,/^};/p' \
         -e '/^struct rtstat_64\s*{/,/^};/p' \
@@ -294,9 +295,11 @@ let
         -e '/^#define SIOCGIFAGENTDATA\s/p' \
         -e '/^#define SIOCGIFAGENTIDS\s/p' \
         -e '/^#define SIOCGIFCLAT46ADDR\s/p' \
+        -e '/^#define SIOCGIFCONSTRAINED\s/p' \
         -e '/^#define SIOCGIFDELEGATE\s/p' \
         -e '/^#define SIOCGIFDESC\s/p' \
         -e '/^#define SIOCGIFEFLAGS\s/p' \
+        -e '/^#define SIOCGIFGENERATIONID\s/p' \
         -e '/^#define SIOCGIFGETRTREFCNT\s/p' \
         -e '/^#define SIOCGIFINTERFACESTATE\s/p' \
         -e '/^#define SIOCGIFLINKPARAMS\s/p' \
@@ -321,6 +324,7 @@ let
         -e '/^#define SIOCSIF2KCL\s/p' \
         -e '/^#define SIOCSIFCONSTRAINED\s/p' \
         -e '/^#define SIOCSIFDESC\s/p' \
+        -e '/^#define SIOCSIFDISABLEINPUT\s/p' \
         -e '/^#define SIOCSIFDISABLEOUTPUT\s/p' \
         -e '/^#define SIOCSIFEXPENSIVE\s/p' \
         -e '/^#define SIOCSIFINTERFACESTATE\s/p' \
@@ -331,7 +335,6 @@ let
         -e '/^#define SIOCSIFMPKLOG\s/p' \
         -e '/^#define SIOCSIFNOACKPRIO\s/p' \
         -e '/^#define SIOCSIFNOTRAFFICSHAPING\s/p' \
-        -e '/^#define SIOCSIFDISABLEINPUT\s/p' \
         -e '/^#define SIOCSIFPROBECONNECTIVITY\s/p' \
         -e '/^#define SIOCSIFSUBFAMILY\s/p' \
         -e '/^#define SIOCSIFTHROTTLE\s/p' \
@@ -343,6 +346,7 @@ let
       #undef ifreq
       #include_next <sys/sockio.h>
       EOF
+      ln -s "$out/include/sys/sockio.h" "$out/include/sys/sockio_private.h"
 
       cat <<EOF > "$out/include/sys/sys_domain.h"
       #pragma once
@@ -385,7 +389,7 @@ mkAppleDerivation {
     "man"
   ];
 
-  xcodeHash = "sha256-HkcIvKB4ektuk+3J/Sque8Pr5dMeNFZRlENuiu3KdsA=";
+  xcodeHash = "sha256-1RJ/s9vnfCGY2Vc2XH8dg8rB+0lwK2IBC7zIx4PuXWQ=";
 
   patches = [
     # Some private headers depend on corecrypto, which we can’t use.
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index 81122ff4d2f9..c6c220d31471 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -84,8 +84,8 @@
     "version": "45"
   },
   "network_cmds": {
-    "hash": "sha256-aGBsxdYW21QjTILxcR8tHufQKvkvmai9MKOCxBNZvmI=",
-    "version": "698.60.4"
+    "hash": "sha256-sfZX6aA8mspfRKARIYFXX+bmlLHDoi485HQOvbRNP1Y=",
+    "version": "705.100.5"
   },
   "patch_cmds": {
     "hash": "sha256-foIoIMe+zgPISFmE10q4cwEUBhiah4nbD7UtjBumZYU=",
