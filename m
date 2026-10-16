From: "stevelr" <stevelr.git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] extra-container: 0.14 -> 0.17, new repo
Date: Fri, 16 Oct 2026 07:56:35 +0000
Message-ID: <574747.patch.a91309bace9a@nixpkgs.nixlore.dev>
In-Reply-To: <574747@nixpkgs.nixlore.dev>
References: <574747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574747/commits/a91309bace9ae666e88cf7e18196671b9cde7966
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- moved to new org/repo: extra-container/extra-container
- update: 0.14 → 0.17
	- Compatible with nixos-26.05; and nixos-unstable (as of 2026-10-10)
	- assertions and warnings checked when building containers (previously silently ignored)
	- Dropped i686-linux from supportedSystems
- backport to 26.05

Signed-off-by: stevelr <stevelr.git@pm.me>
(cherry picked from commit 0573f5b6c859a32deb3cf6e3bbcafab811544a26)
---
 pkgs/by-name/ex/extra-container/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ex/extra-container/package.nix b/pkgs/by-name/ex/extra-container/package.nix
index f9d44f813e7d..528149ff527c 100644
--- a/pkgs/by-name/ex/extra-container/package.nix
+++ b/pkgs/by-name/ex/extra-container/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "extra-container";
-  version = "0.14";
+  version = "0.17";
 
   src = fetchFromGitHub {
-    owner = "erikarvstedt";
+    owner = "extra-container";
     repo = "extra-container";
-    rev = finalAttrs.version;
-    hash = "sha256-XGp4HHH6D6ZKiO5RnMzqYJYnZB538EnEflvlTsOKpvo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fLE3qALPTc9audJ/r1IXMd8eva4mpTYyKW50iJJcDxA=";
   };
 
   buildCommand = ''
@@ -37,8 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Run declarative containers without full system rebuilds";
-    homepage = "https://github.com/erikarvstedt/extra-container";
-    changelog = "https://github.com/erikarvstedt/extra-container/blob/${finalAttrs.version}/CHANGELOG.md";
+    homepage = "https://github.com/extra-container/extra-container";
+    changelog = "https://github.com/extra-container/extra-container/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.stevelr ];
