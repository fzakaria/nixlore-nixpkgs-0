From: "sxhsxy" <littletiger.shen@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepseek-harness: put bubblewrap on the wrapper PATH
Date: Mon, 09 Nov 2026 08:59:42 +0000
Message-ID: <585319.patch.623ef1c82774@nixpkgs.nixlore.dev>
In-Reply-To: <585319@nixpkgs.nixlore.dev>
References: <585319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585319/commits/623ef1c827745a0d653f72992ac1e222e81ebb2a
X-GitHub-Login: sxhsxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

bubblewrap is Linux-only, so the entry is gated behind
`stdenv.hostPlatform.isLinux`; macOS already has its own Seatbelt runner
and needs no extra runtime tool.

Shipping the Landlock launcher instead would require a musl toolchain and
is left as a follow-up.

Fixes #575476.

Assisted-by: DeepSeek Harness (deepseek-v4.1-flash)
---
 pkgs/by-name/de/deepseek-harness/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deepseek-harness/package.nix b/pkgs/by-name/de/deepseek-harness/package.nix
index 368347f9d5c0..11af1ff08986 100644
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
@@ -14,6 +15,11 @@
   testers,
 }:
 
+let
+  runtimePath = lib.makeBinPath (
+    [ pnpm_11 ] ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ]
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "deepseek-harness";
   version = "0.2.2-rc.1";
@@ -93,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # --expose-internals is required by the HMR service and the loader's internal module loader
     makeBinaryWrapper ${nodejs_24}/bin/node $out/bin/dsh \
-      --prefix PATH : ${lib.makeBinPath [ pnpm_11 ]} \
+      --prefix PATH : ${runtimePath} \
       --add-flags "--expose-internals $out/libexec/dsh/apps/cli/lib/bin.js"
 
     runHook postInstall
