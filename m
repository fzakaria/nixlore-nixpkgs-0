From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 90/90] claude-code: use DT_RPATH instead of LD_LIBRARY_PATH for alsa-lib
Date: Sat, 07 Nov 2026 22:42:27 +0000
Message-ID: <584726.patch.2d075737b6c3@nixpkgs.nixlore.dev>
In-Reply-To: <584726@nixpkgs.nixlore.dev>
References: <584726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584726/commits/2d075737b6c3a3d345abe55d56683cc55574cb39
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LD_LIBRARY_PATH was exported to every subprocess claude spawns. The
embedded audio-capture.node has no RUNPATH, so the executable's DT_RPATH
covers it.

Requires patchelf >= 0.19.3; older versions produce overlapping LOAD
segments on this binary.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/cl/claude-code/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index eff29ae15f31..eab58b8b2025 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -44,6 +44,11 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isElf [ autoPatchelfHook ];
 
+  # the embedded audio-capture.node has no RUNPATH, so libasound is looked up via the executable's DT_RPATH, not DT_RUNPATH.
+  # LD_LIBRARY_PATH would leak into every subprocess.
+  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
+  patchelfFlags = [ "--force-rpath" ];
+
   strictDeps = true;
 
   installPhase = ''
@@ -68,9 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
             fi
           ''} \
         ''
-      }${lib.optionalString stdenv.hostPlatform.isLinux ''
-        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ alsa-lib ]} \
-      ''}--prefix PATH : ${
+      }--prefix PATH : ${
         lib.makeBinPath (
           [
             # claude-code uses [node-tree-kill](https://github.com/pkrumins/node-tree-kill) which requires procps's pgrep(darwin) or ps(linux)
