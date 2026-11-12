From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.scummvm: 0-unstable-2025-12-24 -> 0-unstable-2026-10-22
Date: Thu, 12 Nov 2026 10:55:21 +0000
Message-ID: <587124.patch.1d531121be41@nixpkgs.nixlore.dev>
In-Reply-To: <587124@nixpkgs.nixlore.dev>
References: <587124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587124/commits/1d531121be415ee782b51f336b7e278d1b58becb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump libretro-common and libretro-deps to the commits pinned in
upstream's backends/platform/libretro/dependencies.mk; the new
scummvm requires retro_atomic.h from the newer libretro-common.

Add an updateScript that runs unstableGitUpdater and then syncs
both pinned dependencies with dependencies.mk, so future updates
don't break whenever upstream bumps them.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../li/libretroPackages/cores/scummvm.nix     | 72 ++++++++++++++++---
 1 file changed, 64 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/scummvm.nix b/pkgs/by-name/li/libretroPackages/cores/scummvm.nix
index fe52e890a40b..09b72208607f 100644
--- a/pkgs/by-name/li/libretroPackages/cores/scummvm.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/scummvm.nix
@@ -6,32 +6,39 @@
   which,
   zip,
   mkLibretroCore,
+  coreutils,
+  gnugrep,
+  gnused,
+  nix,
+  unstableGitUpdater,
+  writeShellApplication,
 }:
 let
-  # https://github.com/libretro/scummvm/blob/master/backends/platform/libretro/dependencies.mk#L8-L14
+  # NOTE: these are kept in sync with upstream by the updateScript below
+  # https://github.com/libretro/scummvm/blob/e0ddc60bfabb1efdf1e135006c8914ca59d0596c/backends/platform/libretro/dependencies.mk#L8-L14
   libretro-common-src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-common";
-    rev = "70ed90c42ddea828f53dd1b984c6443ddb39dbd6";
-    hash = "sha256-ItsUNbJCK/m/3VprK/zHD2UF5MhPC8b7jM3qS/oHU2A=";
+    rev = "879c8d507b0b52e77e27d759239c2b5df1e26dfd";
+    hash = "sha256-9nvZn3SrFHgMIu6VY5uOYpGuLRaWEz1nurYCRY/r/lg=";
   };
 
   libretro-deps-src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-deps";
-    rev = "abf5246b016569759e7d1b0ea91bb98c2e34d160";
-    hash = "sha256-tdGytbSNMCfMuXIAUunOSVw9qFq2rRaruELhZwEmhWE=";
+    rev = "bab7d258c451c0e7cba4b6a79f1b062c13efff38";
+    hash = "sha256-7qSTjtOHjJ3Ew0obZxZ8JY2v0kjgu0bg+x2DiCViwM8=";
   };
 in
 mkLibretroCore {
   core = "scummvm";
-  version = "0-unstable-2025-12-24";
+  version = "0-unstable-2026-10-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "scummvm";
-    rev = "b56c0d796ebcb4a3a8ea966cc3b8ec3e02b452be";
-    hash = "sha256-CPYKOqyEDRdA2D1+eomrsb7w8pDWyxtqmGZF8j15OJU=";
+    rev = "e0ddc60bfabb1efdf1e135006c8914ca59d0596c";
+    hash = "sha256-K3p8BQ8FVjN71T+R6UK8o9Lhkr3RNpol4T9+3C+Kmdo=";
   };
 
   extraBuildInputs = [
@@ -58,6 +65,55 @@ mkLibretroCore {
 
   makefile = "Makefile";
 
+  passthru.updateScript = [
+    (lib.getExe (writeShellApplication {
+      name = "update-libretro-scummvm";
+      runtimeInputs = [
+        coreutils
+        gnugrep
+        gnused
+        nix
+      ];
+      text = ''
+        ${lib.escapeShellArgs (unstableGitUpdater {
+          hardcodeZeroVersion = true;
+        })}
+
+        core_file="pkgs/by-name/li/libretroPackages/cores/scummvm.nix"
+        src=$(nix-build --no-out-link -A "$UPDATE_NIX_ATTR_PATH.src")
+        src_rev=$(nix-instantiate --eval --raw -A "$UPDATE_NIX_ATTR_PATH.src.rev")
+        deps_mk="$src/backends/platform/libretro/dependencies.mk"
+
+        # keep the link to dependencies.mk pointing at the packaged revision
+        sed -i -E "s|(libretro/scummvm/blob/)[0-9a-f]{40}/|\1$src_rev/|" "$core_file"
+
+        for dep in libretro-common libretro-deps; do
+          new_rev=$(sed -n -E "s/^DEPS_COMMIT_''${dep}[[:space:]]*:=[[:space:]]*([0-9a-f]{40}).*/\1/p" "$deps_mk")
+          if [[ -z "$new_rev" ]]; then
+            echo "error: DEPS_COMMIT_''${dep} not found in dependencies.mk" >&2
+            exit 1
+          fi
+
+          fetch_block=$(grep -A2 "repo = \"$dep\";" "$core_file")
+          old_rev=$(echo "$fetch_block" | sed -n -E 's/.*rev = "([0-9a-f]{40})".*/\1/p')
+          old_hash=$(echo "$fetch_block" | sed -n -E 's/.*hash = "([^"]+)".*/\1/p')
+
+          if [[ "$old_rev" == "$new_rev" ]]; then
+            echo "$dep: already at $new_rev" >&2
+            continue
+          fi
+
+          # fetchFromGitHub fetches the GitHub archive tarball
+          new_hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri \
+            "$(nix-prefetch-url --unpack "https://github.com/libretro/$dep/archive/$new_rev.tar.gz")")
+
+          echo "$dep: $old_rev -> $new_rev" >&2
+          sed -i "s|$old_rev|$new_rev|; s|$old_hash|$new_hash|" "$core_file"
+        done
+      '';
+    }))
+  ];
+
   meta = {
     description = "Libretro port of ScummVM";
     homepage = "https://github.com/libretro/scummvm";
