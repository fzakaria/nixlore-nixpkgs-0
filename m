From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] netbsd.source: restore the executable bit on generated `configure` scripts
Date: Tue, 13 Oct 2026 18:40:41 +0000
Message-ID: <573715.patch.7dec9faae32b@nixpkgs.nixlore.dev>
In-Reply-To: <573715@nixpkgs.nixlore.dev>
References: <573715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573715/commits/7dec9faae32b1457f14e22d6b9d884789e880a6c
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release source sets ship `tools/*/configure` without the executable
bit. NetBSD's own build never cared, because it invokes them as
`${HOST_SH} configure` rather than executing them directly. `fetchcvs`
preserved the bit, so this only surfaced with the switch to the sets.

stdenv's `configurePhase` tests for an *executable* `./configure`, so
without it the phase quietly reports "no configure script, doing
nothing", and the failure only shows up later and further away:

    sh: ./buildmake.sh: No such file or directory

because `buildmake.sh` is generated from `buildmake.sh.in` by exactly the
configure run that got skipped.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/os-specific/bsd/netbsd/pkgs/source.nix | 32 ++++++++++++++-------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/source.nix b/pkgs/os-specific/bsd/netbsd/pkgs/source.nix
index f94279a1f49e..23d92ab0de59 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/source.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/source.nix
@@ -39,13 +39,25 @@ let
   ];
 in
 
-# Every set is rooted at `usr/src`; strip that so the result has `lib`, `sys`,
-# `share` and friends directly at the top, which is the layout the rest of this
-# package set indexes into. `CVS` bookkeeping directories are an artifact of
-# how the sets are cut and are of no use to us.
-runCommand "netbsd-source-${version}" { } ''
-  mkdir -p "$out"
-  for set in ${lib.escapeShellArgs sets}; do
-    tar -xzf "$set" -C "$out" --strip-components=2 --exclude CVS usr/src
-  done
-''
+runCommand "netbsd-source-${version}" { } (
+  # Every set is rooted at `usr/src`; strip that so the result has `lib`,
+  # `sys`, `share` and friends directly at the top, which is the layout the
+  # rest of this package set indexes into. `CVS` bookkeeping directories are
+  # an artifact of how the sets are cut and are of no use to us.
+  ''
+    mkdir -p "$out"
+    for set in ${lib.escapeShellArgs sets}; do
+      tar -xzf "$set" -C "$out" --strip-components=2 --exclude CVS usr/src
+    done
+  ''
+  # The sets ship the generated `configure` scripts without the executable bit.
+  # NetBSD's own build never noticed, because it invokes them as
+  # `${HOST_SH} configure`; stdenv's `configurePhase` only runs `./configure`
+  # when it is executable, and otherwise reports "no configure script, doing
+  # nothing" and leaves the build to fail later on a missing generated file.
+  # `fetchcvs` used to preserve the bit, so this is a difference we have to
+  # make up for rather than a change in intent.
+  + ''
+    find "$out" -type f -name configure -exec chmod +x {} +
+  ''
+)
