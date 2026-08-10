From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2026.7.17 -> 2026.8.3
Date: Mon, 10 Aug 2026 18:46:28 +0000
Message-ID: <551227.patch.30b486a0c9ff@nixpkgs.nixlore.dev>
In-Reply-To: <551227@nixpkgs.nixlore.dev>
References: <551227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551227/commits/30b486a0c9ffe6d0fa4075699ff3ccd8e66a8425
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jdx/mise/releases/tag/v2026.8.3

Match the generated completion guard independently of the shell-specific
type -p/-P flag so usage continues to resolve through its Nix store path.

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/mi/mise/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 4aaef143b2fd..f2fd4bb04d82 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -22,16 +22,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.7.17";
+  version = "2026.8.3";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OnuvK0SmRHqMiw14LEuehNKg677XtKyjedgqrg4owlM=";
+    hash = "sha256-tYn54Loo3sSEgRhgu1g5m/t5qL+EKQnvrnfHCuDDbyY=";
   };
 
-  cargoHash = "sha256-Ot5bP4J6KnATOb1Tt2DKOgFTY/urMWcUsFfjbPKnmVc=";
+  cargoHash = "sha256-fzZswzDMIKMx7R53Jxc9m/7I8Bcd2fdPJKmHsjWFqhw=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -97,7 +97,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installManPage ./man/man1/mise.1
 
     substituteInPlace ./completions/{mise.bash,mise.fish,_mise}  \
-      --replace-fail '-p usage' '-p ${lib.getExe usage}' \
+      --replace-fail 'usage &> /dev/null' '${lib.getExe usage} &> /dev/null' \
       --replace-fail 'usage complete-word' '${lib.getExe usage} complete-word'
 
     installShellCompletion \
