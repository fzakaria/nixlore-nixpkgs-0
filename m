From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dvdisaster: fix build
Date: Wed, 29 Jul 2026 22:01:39 +0000
Message-ID: <547223.patch.2a44e80177c5@nixpkgs.nixlore.dev>
In-Reply-To: <547223@nixpkgs.nixlore.dev>
References: <547223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547223/commits/2a44e80177c56dee9acb875a451805b1a16316d0
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add util-linux to nativeBuildInputs so the flock(1) used by the pl6
regression test suite (regtest/common.bash) is available; without it
every locked_print emitted "flock: command not found".

Cap the test suite's MAX_JOBS to 4 in checkPhase. Upstream defaults it
to nproc (16 on Hydra), which piles too many large test images into
$TMP and exhausts disk, causing spurious rs02/rs03i failures.

Fixes #542317

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/dv/dvdisaster/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dv/dvdisaster/package.nix b/pkgs/by-name/dv/dvdisaster/package.nix
index 55881bdbea47..ce7cc41236e9 100644
--- a/pkgs/by-name/dv/dvdisaster/package.nix
+++ b/pkgs/by-name/dv/dvdisaster/package.nix
@@ -5,6 +5,7 @@
   gettext,
   pkg-config,
   which,
+  util-linux,
   glib,
   gtk3,
   wrapGAppsHook3,
@@ -27,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     pkg-config
     which
+    util-linux
     wrapGAppsHook3
   ];
 
@@ -69,7 +71,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail /dev/shm "$TMP/log" \
       --replace-fail /var/tmp "$TMP"
 
-    ./runtests.sh
+    # Cap parallelism: upstream defaults MAX_JOBS to nproc (16 on Hydra),
+    # which piles too many large test images into $TMP and exhausts disk.
+    MAX_JOBS=4 ./runtests.sh
 
     popd
     runHook postCheck
