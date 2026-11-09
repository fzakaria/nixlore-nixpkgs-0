From: "xiaohu" <littletiger.shen@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepseek-harness: put bubblewrap on the wrapper PATH
Date: Mon, 09 Nov 2026 08:00:58 +0000
Message-ID: <585306.patch.270b6d31a55b@nixpkgs.nixlore.dev>
In-Reply-To: <585306@nixpkgs.nixlore.dev>
References: <585306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585306/commits/270b6d31a55b9163051a8d351f570c8bb77c42a9
X-GitHub-Login: sxhsxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

deepseek-harness: put bubblewrap on the wrapper PATH

dsh's sandbox seam is fail-closed, and its Linux runner chain probes
`bwrap` first and the Landlock launcher second
(packages/sandbox/sandbox-local/src/index.ts, PLATFORM_CHAINS). This
source build ships neither: `native/system/packages/*/bin/` is gitignored
and only populated for the npm platform tarballs, while
`build:native-system` runs with `--host-addon-only`, which skips the
`static-musl` `bin/landlock-run` payload. The wrapper PATH carried only
pnpm.

As a result every confined execution aborts with SANDBOX_UNAVAILABLE
under the shipped `workspace-write` preset, so the agent's bash tool is
unusable out of the box and users are pushed toward danger-full-access.

Add bubblewrap to the wrapper PATH so the first rung's probe
(`bwrap --ro-bind / / --dev /dev --unshare-pid --proc /proc
--die-with-parent -- true`) succeeds. This is the fix the upstream error
text names first, and it is what the npm-tarball recipes do.

Shipping the Landlock launcher instead would require a musl toolchain and
is left as a follow-up.

Fixes #575476.

Assisted-by: DeepSeek Harness (deepseek-v4.1-flash)
---
 pkgs/by-name/de/deepseek-harness/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
index 368347f9d5c0..a277d6e6da3e 100644
--- a/pkgs/by-name/de/deepseek-harness/package.nix
+++ b/pkgs/by-name/de/deepseek-harness/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bubblewrap,
   curl,
   fetchFromGitHub,
   fetchPnpmDeps,
@@ -93,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # --expose-internals is required by the HMR service and the loader's internal module loader
     makeBinaryWrapper ${nodejs_24}/bin/node $out/bin/dsh \
-      --prefix PATH : ${lib.makeBinPath [ pnpm_11 ]} \
+      --prefix PATH : ${lib.makeBinPath [ pnpm_11 bubblewrap ]} \
       --add-flags "--expose-internals $out/libexec/dsh/apps/cli/lib/bin.js"
 
     runHook postInstall
