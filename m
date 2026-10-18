From: "Jan-Henrik Damaschke" <jdamaschke@visorian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kind: 0.32.0 -> 0.33.0
Date: Sun, 18 Oct 2026 12:24:54 +0000
Message-ID: <575592.patch.f28cb3734b07@nixpkgs.nixlore.dev>
In-Reply-To: <575592@nixpkgs.nixlore.dev>
References: <575592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575592/commits/f28cb3734b075570c8ab704fdc8d6e8a16dbf8e6
X-GitHub-Login: itpropro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kubernetes-sigs/kind/releases/tag/v0.33.0

Remove the Envoy backport, which is included upstream.
---
 pkgs/by-name/ki/kind/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ki/kind/package.nix b/pkgs/by-name/ki/kind/package.nix
index ee1ea69f2044..3501cd5b31ee 100644
--- a/pkgs/by-name/ki/kind/package.nix
+++ b/pkgs/by-name/ki/kind/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
-  fetchpatch,
   installShellFiles,
   testers,
   nix-update-script,
@@ -12,24 +11,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "kind";
-  version = "0.32.0";
+  version = "0.33.0";
 
   src = fetchFromGitHub {
     rev = "v${finalAttrs.version}";
     owner = "kubernetes-sigs";
     repo = "kind";
-    hash = "sha256-ii0VhS1Nib+r2ZFIIkRvkcGY1fLxev6WnhbqvaZW7j8=";
+    hash = "sha256-exqO/KERw/SOv3dywcrm/DSHY37dfTOhQezg6Nroew0=";
   };
 
   patches = [
     # fix kernel module path used by kind
     ./kernel-module-path.patch
-
-    # fix apiserver connection loss after envoy lb container restart
-    (fetchpatch {
-      url = "https://github.com/kubernetes-sigs/kind/commit/9a24e6c1ae3d59f8de052ee5c3842820450a369a.patch";
-      hash = "sha256-BP2Ub8b1GA7V0CGvhcoGuHRm7u+IMRTmN3mDc2rePnY=";
-    })
   ];
 
   vendorHash = "sha256-tRpylYpEGF6XqtBl7ESYlXKEEAt+Jws4x4VlUVW8SNI=";
