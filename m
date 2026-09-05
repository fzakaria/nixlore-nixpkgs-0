From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-recent: install man pages
Date: Sat, 05 Sep 2026 11:34:52 +0000
Message-ID: <560189.patch.b9973f889521@nixpkgs.nixlore.dev>
In-Reply-To: <560189@nixpkgs.nixlore.dev>
References: <560189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560189/commits/b9973f88952108c52580d1828090f36209773ab2
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-recent/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-recent/package.nix b/pkgs/by-name/gi/git-recent/package.nix
index 7b44a7afa5a6..9b91d5417a17 100644
--- a/pkgs/by-name/gi/git-recent/package.nix
+++ b/pkgs/by-name/gi/git-recent/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeBinaryWrapper,
+  installShellFiles,
   bash,
   gitMinimal,
   delta,
@@ -24,7 +25,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ScgzMG40uR9+4cjTIHwmefSoAxVNELNx8fDVXGFl8rU=";
   };
 
-  nativeBuildInputs = [ makeBinaryWrapper ];
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    installShellFiles
+  ];
+
   buildInputs = [ bash ];
 
   __structuredAttrs = true;
@@ -54,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
       }" \
       --suffix PATH : "${lib.makeBinPath [ delta ]}"
 
+    installManPage man/man1/git-recent.1
+
     runHook postInstall
   '';
 
