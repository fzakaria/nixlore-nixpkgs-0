From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] go-licenses: drop wrapper
Date: Mon, 09 Nov 2026 16:52:04 +0000
Message-ID: <585575.patch.dadf45d4ede0@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/dadf45d4ede0a19468bd33f4fcecbd90b8eda91b
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround of setting GOPATH is no longer necessary, it seems.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/go/go-licenses/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/go/go-licenses/package.nix b/pkgs/by-name/go/go-licenses/package.nix
index ff47e3c966a8..f918d8031207 100644
--- a/pkgs/by-name/go/go-licenses/package.nix
+++ b/pkgs/by-name/go/go-licenses/package.nix
@@ -3,9 +3,7 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
-  go,
   installShellFiles,
-  makeWrapper,
 }:
 
 buildGoModule (finalAttrs: {
@@ -19,11 +17,13 @@ buildGoModule (finalAttrs: {
     hash = "sha256-byKuUf8XMyXjAHZUANaBVAc6c2Jz9mEEdRxAy69P2QM=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   vendorHash = "sha256-AYbx/DmYnbjJ2iqx34t/dUsthTjJ+YDvfxxCl/cJenI=";
 
   nativeBuildInputs = [
     installShellFiles
-    makeWrapper
   ];
 
   subPackages = [ "." ];
@@ -35,11 +35,6 @@ buildGoModule (finalAttrs: {
       --bash <("$out/bin/go-licenses" completion bash) \
       --fish <("$out/bin/go-licenses" completion fish) \
       --zsh  <("$out/bin/go-licenses" completion zsh)
-
-    # workaround empty output when GOROOT differs from built environment
-    # see https://github.com/google/go-licenses/issues/149
-    wrapProgram "$out/bin/go-licenses" \
-      --set GOROOT '${go}/share/go'
   '';
 
   # Tests require internet connection
