From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] livegrep: build with bazel_7 7.7.2
Date: Fri, 31 Oct 2025 18:53:40 +0000
Message-ID: <457326.patch.1cec6be1b822@nixpkgs.nixlore.dev>
In-Reply-To: <457326@nixpkgs.nixlore.dev>
References: <457326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457326/commits/1cec6be1b822b5626213a196d4f4da1e630fd168
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source's .bazelversion pins bazel 7.6.0 exactly; set USE_BAZEL_VERSION so it accepts whichever bazel_7 we provide, and update the deps hashes.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/livegrep/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/livegrep/package.nix b/pkgs/by-name/li/livegrep/package.nix
index 3fc784850bae..cd7788d67fda 100644
--- a/pkgs/by-name/li/livegrep/package.nix
+++ b/pkgs/by-name/li/livegrep/package.nix
@@ -63,8 +63,8 @@ let
   };
 
   bazelDepsHashByBuildAndHost = {
-    x86_64-linux.x86_64-linux = "sha256-PastkoOioWqlmGFHZiZ2S1ahWZu1UBhqHIfD2M/ff6A=";
-    aarch64-linux.aarch64-linux = "sha256-mNWnpmk/dNQYKnP3YbfK5ott0+41I+49aH6RhWEMOGM=";
+    x86_64-linux.x86_64-linux = "sha256-VOFnbdgdVU83A3jGS6jFMgYKfCvcJzZf/B3qFkEquKs=";
+    aarch64-linux.aarch64-linux = "sha256-pmh22/eTK0BLQEpRZiMCI/ZuLvYklLCFIaE/3J/rVbY=";
   };
   bazelDepsHashByHost = bazelDepsHashByBuildAndHost.${stdenv.buildPlatform.system} or { };
   bazelDepsHash = bazelDepsHashByHost.${stdenv.hostPlatform.system} or "";
@@ -96,6 +96,8 @@ buildBazelPackage {
 
   env = {
     NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+    # .bazelversion pins an exact release; use whatever bazel_7 we have
+    USE_BAZEL_VERSION = bazel_7.version;
   }
   // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     LIBTOOL = "${cctools}/bin/libtool";
