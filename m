From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] darwin.system_cmds: migrate to use darwin.sourceRelease
Date: Fri, 10 Apr 2026 00:12:58 +0000
Message-ID: <508474.patch.40792f5021c5@nixpkgs.nixlore.dev>
In-Reply-To: <508474@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474/commits/40792f5021c544e09f6f183de1caa750edd62858
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/by-name/sy/system_cmds/package.nix | 29 +++++++++++++------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/sy/system_cmds/package.nix b/pkgs/os-specific/darwin/by-name/sy/system_cmds/package.nix
index 934213c73bd0..28ca1c48c8c3 100644
--- a/pkgs/os-specific/darwin/by-name/sy/system_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/sy/system_cmds/package.nix
@@ -2,25 +2,36 @@
   lib,
   AvailabilityVersions,
   apple-sdk,
-  apple-sdk_15,
+  fetchFromGitHub,
   libutil,
   mkAppleDerivation,
   ncurses,
   openpam,
   pkg-config,
+  sourceRelease,
   stdenv,
   stdenvNoCC,
 }:
 
 let
-  libdispatch = apple-sdk.sourceRelease "libdispatch"; # Has to match the version of the SDK
-
-  Libc = apple-sdk.sourceRelease "Libc";
-  libmalloc = apple-sdk.sourceRelease "libmalloc";
-  OpenDirectory = apple-sdk.sourceRelease "OpenDirectory";
-
-  libplatform = apple-sdk.sourceRelease "libplatform";
-  xnu = apple-sdk_15.sourceRelease "xnu"; # Needed for `posix_spawn_secflag_options`
+  # TODO(reckenrode): Remove on after the `sourceRelease` migration has been merged.
+  # system_cmds does not actually require private libdispatch APIs.
+  libdispatch = sourceRelease "libdispatch"; # Has to match the version of the SDK
+
+  Libc = sourceRelease "Libc";
+  libmalloc = sourceRelease "libmalloc";
+  OpenDirectory = sourceRelease "OpenDirectory";
+
+  libplatform = sourceRelease "libplatform";
+
+  # Needed for `posix_spawn_secflag_options`
+  # TODO(reckenrode): Use `sourceRelease` after migration has been merged and all releases updated to the same version.
+  xnu = fetchFromGitHub {
+    owner = "apple-oss-distributions";
+    repo = "xnu";
+    rev = "xnu-11417.121.6";
+    hash = "sha256-o4tCuCAIgAYg/Li3wTs12mVWr5C/4vbwu1zi+kJ9d6w=";
+  };
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "system_cmds-deps-private-headers";
