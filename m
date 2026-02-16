From: "ryoppippi" <1560508+ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-wt: 0.17.0 -> 0.21.1, add shell completions
Date: Mon, 16 Feb 2026 00:31:58 +0000
Message-ID: <490877.patch.1793e376445b@nixpkgs.nixlore.dev>
In-Reply-To: <490877@nixpkgs.nixlore.dev>
References: <490877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490877/commits/1793e376445b8732fba4ca6897777c31004698ce
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update from 0.17.0 to 0.21.1
- Switch to buildGo126Module as upstream now requires Go >= 1.25.7
- Add shell completions for bash, zsh, and fish using `git-wt --init <shell> --nocd`

https://github.com/k1LoW/git-wt/releases
---
 pkgs/by-name/gi/git-wt/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/git-wt/package.nix b/pkgs/by-name/gi/git-wt/package.nix
index 9ca091f0c848..3b0e01ec3451 100644
--- a/pkgs/by-name/gi/git-wt/package.nix
+++ b/pkgs/by-name/gi/git-wt/package.nix
@@ -1,22 +1,25 @@
 {
   lib,
   fetchFromGitHub,
-  buildGoModule,
+  buildGo126Module,
+  installShellFiles,
   git,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo126Module (finalAttrs: {
   pname = "git-wt";
-  version = "0.17.0";
+  version = "0.21.1";
 
   src = fetchFromGitHub {
     owner = "k1LoW";
     repo = "git-wt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gZO3SAIrOQ+wEKf1VAg+e5bLVDt2/s73INZougMXH4k=";
+    hash = "sha256-t4kN5Z+1zKcwK2s7So0OA+I5wKLZTjWffgtEbs/vXiQ=";
   };
 
-  vendorHash = "sha256-LkyH7czzBkiyAYGrKuPSeB4pNAZLmgwXgp6fmYBps6s=";
+  vendorHash = "sha256-O4vqouNxvA3GvrnpRO6GXDD8ysPfFCaaSJVFj2ufxwI=";
+
+  nativeBuildInputs = [ installShellFiles ];
 
   nativeCheckInputs = [ git ];
 
@@ -26,6 +29,13 @@ buildGoModule (finalAttrs: {
     "-X github.com/k1LoW/git-wt/version.Version=v${finalAttrs.version}"
   ];
 
+  postInstall = ''
+    installShellCompletion --cmd git-wt \
+      --bash <($out/bin/git-wt --init bash --nocd) \
+      --zsh <($out/bin/git-wt --init zsh --nocd) \
+      --fish <($out/bin/git-wt --init fish --nocd)
+  '';
+
   meta = {
     description = "Git subcommand that makes git worktree simple";
     homepage = "https://github.com/k1LoW/git-wt";
