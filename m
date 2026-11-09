From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] bitwarden-cli: manually prune deps
Date: Mon, 09 Nov 2026 09:47:22 +0000
Message-ID: <585346.patch.e8d7120dc3c1@nixpkgs.nixlore.dev>
In-Reply-To: <585346@nixpkgs.nixlore.dev>
References: <585346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585346/commits/e8d7120dc3c15409fbb9f6fd0acedaf07e23967d
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pruning deps in `postBuild` saves just over 1.2GiB, since the standard
`npm prune` that's run in `npmInstallHook` doesn't actually prune the deps here for some reason.

(cherry picked from commit bcaa62270034b7a041fbf83693f6cde350721107)
---
 pkgs/by-name/bi/bitwarden-cli/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
index ca7bf29944f6..083cbf002550 100644
--- a/pkgs/by-name/bi/bitwarden-cli/package.nix
+++ b/pkgs/by-name/bi/bitwarden-cli/package.nix
@@ -56,6 +56,11 @@ buildNpmPackage (finalAttrs: {
     "--ignore-scripts"
   ];
 
+  # The default `npm prune`` is scoped to npmWorkspace and leaves root devDependencies behind.
+  # Prune from the repository root before installing node_modules.
+  # Note, this is an issue with npm 11+, see https://github.com/npm/cli/issues/8277
+  dontNpmPrune = true;
+
   postConfigure = ''
     # we want to build everything from source
     shopt -s globstar
@@ -70,6 +75,8 @@ buildNpmPackage (finalAttrs: {
     shopt -s globstar
     rm -r node_modules/**/{*.target.mk,binding.Makefile,config.gypi,Makefile,Release/.deps}
     shopt -u globstar
+    # Save closure size by pruning all non-production dependencies before installation
+    npm prune --omit=dev --offline --ignore-scripts --legacy-peer-deps
   '';
 
   postInstall = ''
