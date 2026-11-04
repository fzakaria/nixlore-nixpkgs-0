From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glab: 1.126.0 -> 1.128.0
Date: Wed, 04 Nov 2026 12:37:30 +0000
Message-ID: <583175.patch.f6536a53af6d@nixpkgs.nixlore.dev>
In-Reply-To: <583175@nixpkgs.nixlore.dev>
References: <583175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583175/commits/f6536a53af6d5cf9e8247a6b0e7a0d1402cc763f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/gitlab-org/cli/-/compare/v1.126.0...v1.128.0

Changelog: https://gitlab.com/gitlab-org/cli/-/releases/v1.128.0

Drop `leaveDotGit` and embed `src.rev` (the release tag ref) as
`main.commit` instead of the short commit hash, which isn't worth it
IMHO:

- `leaveDotGit` forces a full git clone instead of a plain tarball
  download, which is slower, and keeping `.git` occasionally yields
  unreproducible source hashes
  (see https://github.com/NixOS/nixpkgs/issues/8567).
- It also broke the nix-update based updateScript.
---
 pkgs/by-name/gl/glab/package.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index 9ab48d7ac03f..ef35ee9ce3b5 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -13,7 +13,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "glab";
-  version = "1.126.0";
+  version = "1.128.0";
 
   __structuredAttrs = true;
 
@@ -21,27 +21,18 @@ buildGo127Module (finalAttrs: {
     owner = "gitlab-org";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Lzp0up2KJTrBQTMuEl3neV+ty1RM5ZGgLgPAfIl16C0=";
-    leaveDotGit = true;
-    postFetch = ''
-      cd "$out"
-      git rev-parse --short HEAD > $out/COMMIT
-      find "$out" -name .git -print0 | xargs -0 rm -rf
-    '';
+    hash = "sha256-Uihcx/2y+FMp30JikEWd91/AL6RxUBeZjuCmtUlMP4g=";
   };
 
-  vendorHash = "sha256-8JesLR9Wg2uMDfdhw6FhvGgoJQ7oMCCDzb6Paag2qjs=";
+  vendorHash = "sha256-wlDtdRd/op7aLQszGrw7DTHDAGjXVOgpupGHu6MRn7M=";
 
   ldflags = [
     "-s"
     "-w"
     "-X main.version=${finalAttrs.version}"
+    "-X main.commit=${finalAttrs.src.rev}"
   ];
 
-  preBuild = ''
-    ldflags+=" -X main.commit=$(cat COMMIT)"
-  '';
-
   nativeBuildInputs = [
     installShellFiles
     makeBinaryWrapper
