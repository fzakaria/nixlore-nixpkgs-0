From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-lfs: explicitly set Git config defaults
Date: Fri, 13 Nov 2026 10:57:54 +0000
Message-ID: <587608.patch.c9ce4080beaa@nixpkgs.nixlore.dev>
In-Reply-To: <587608@nixpkgs.nixlore.dev>
References: <587608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587608/commits/c9ce4080beaae69b8e63ec02544397afbda1f4e4
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Git v3, and Git v2 if compiled with WITH_BREAKING_CHANGES=1, some of
the default Git config options are changing in ways that the upstream
git-lfs test suite can't (yet) handle.  To avoid that causing failures,
back-apply the pending upstream patch for the problem.

Fixes #571745.
---
 pkgs/by-name/gi/git-lfs/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/gi/git-lfs/package.nix b/pkgs/by-name/gi/git-lfs/package.nix
index 77084339c959..b3f06041245e 100644
--- a/pkgs/by-name/gi/git-lfs/package.nix
+++ b/pkgs/by-name/gi/git-lfs/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch2,
   asciidoctor,
   installShellFiles,
   git,
@@ -24,6 +25,18 @@ buildGoModule (finalAttrs: {
   proxyVendor = true;
   vendorHash = "sha256-M8wYdEMYUrmEXPUCnSa4zL9/G4w/+CL+jXwmZDDNOrw=";
 
+  patches = [
+    # Make sure git-lfs works with Git v3
+    #
+    # https://github.com/NixOS/nixpkgs/issues/571745
+    # https://github.com/git-lfs/git-lfs/issues/6391
+    # https://github.com/git-lfs/git-lfs/pull/6400
+    (fetchpatch2 {
+      url = "https://github.com/git-lfs/git-lfs/commit/fea23646dda522949f91c7c71b6993b3d7ba7069.patch?full_index=1";
+      hash = "sha256-RwjgteY/KvkadV3BGPEgxV8IUayLVxt8AmJjiFl8Lvo=";
+    })
+  ];
+
   nativeBuildInputs = [
     asciidoctor
     installShellFiles
