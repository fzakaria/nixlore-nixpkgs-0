From: "nikhilmaddirala" <nikhil.maddirala@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openclaw: 2026.5.12 -> 2026.6.1
Date: Sat, 06 Jun 2026 17:57:09 +0000
Message-ID: <528888.patch.f845a4603a9a@nixpkgs.nixlore.dev>
In-Reply-To: <528888@nixpkgs.nixlore.dev>
References: <528888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528888/commits/f845a4603a9ad6c48a9777dd47a2afb38d29d8eb
X-GitHub-Login: nikhilmaddirala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-5.5)
---
 pkgs/by-name/op/openclaw/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 408e33820f03..3f8f5171b05e 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -11,7 +11,7 @@
   versionCheckHook,
   rolldown,
   installShellFiles,
-  version ? "2026.5.12",
+  version ? "2026.6.1",
 }:
 let
   pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_22; };
@@ -24,10 +24,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "openclaw";
     repo = "openclaw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-URuoljISNcDLuWUwOpZoFjPNVOmbThC9r00uShPR4Co=";
+    hash = "sha256-FjxiI7YHkt6fTzJD7G5A3/wsbcWgpO44IHMOwymDxpg=";
   };
 
-  pnpmDepsHash = "sha256-pLQoA9eyHD84E0Rp8MMqfu95tGJtDEMbY+fh0nHjdWo=";
+  pnpmDepsHash = "sha256-7RQJAVWqhauG8JrF8AD1VU1IJRM+SH05aHAfmFaXraU=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
@@ -76,6 +76,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     cp --reflink=auto -r package.json dist node_modules $libdir/
     cp --reflink=auto -r docs skills patches extensions qa $libdir/
+    mkdir -p $libdir/src
+    cp --reflink=auto -r src/agents $libdir/src/
 
     rm -f $libdir/node_modules/.pnpm/node_modules/clawdbot \
       $libdir/node_modules/.pnpm/node_modules/moltbot \
