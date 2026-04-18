From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/44] darwin.system_cmds: use public libdispatch headers
Date: Sat, 18 Apr 2026 19:01:58 +0000
Message-ID: <511211.patch.8c87fae2a712@nixpkgs.nixlore.dev>
In-Reply-To: <511211@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211/commits/8c87fae2a71228bc4c1fc561df876dd3d157d9d4
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

memory_pressure requires a handful of constants from libdispatch that
are actually available in the public headers, so just use those.
---
 .../darwin/by-name/sy/system_cmds/package.nix       | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/sy/system_cmds/package.nix b/pkgs/os-specific/darwin/by-name/sy/system_cmds/package.nix
index 783b2159ffb9..c58fbcc65d90 100644
--- a/pkgs/os-specific/darwin/by-name/sy/system_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/sy/system_cmds/package.nix
@@ -12,10 +12,6 @@
 }:
 
 let
-  # TODO(reckenrode): Remove on after the `sourceRelease` migration has been merged.
-  # system_cmds does not actually require private libdispatch APIs.
-  libdispatch = sourceRelease "libdispatch"; # Has to match the version of the SDK
-
   Libc = sourceRelease "Libc";
   libmalloc = sourceRelease "libmalloc";
   OpenDirectory = sourceRelease "OpenDirectory";
@@ -54,11 +50,6 @@ let
         '${xnu}/libsyscall/wrappers/spawn/spawn_private.h'
       touch "$out/include/btm.h"
 
-      cp -r '${libdispatch}/private' "$out/include/dispatch"
-      # Work around availability headers compatibility issue when building with an unprocessed SDK.
-      chmod -R u+w "$out/include/dispatch"
-      find "$out/include/dispatch" -name '*.h' -exec sed -i {} -e 's/, bridgeos([^)]*)//g' \;
-
       install -D -t "$out/include/System/i386" \
         '${xnu}/osfmk/i386/cpu_capabilities.h'
 
@@ -130,6 +121,10 @@ mkAppleDerivation {
       substituteInPlace $src \
         --replace-fail 'printw(tbuf)' 'printw("%s", tbuf);'
     done
+
+    # The libdispatch APIs it uses aren’t actually private. They’re available in the public headers.
+    substituteInPlace memory_pressure/memory_pressure.c \
+      --replace-fail '<dispatch/private.h>' '<dispatch/dispatch.h>'
   '';
 
   preConfigure = ''
