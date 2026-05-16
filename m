From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-hound: 1.7.2 -> 3.2
Date: Sat, 16 May 2026 19:12:11 +0000
Message-ID: <521060.patch.e9f6f649b5b4@nixpkgs.nixlore.dev>
In-Reply-To: <521060@nixpkgs.nixlore.dev>
References: <521060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521060/commits/e9f6f649b5b4620da6ae3e87fc502e89725ccaaa
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-hound/package.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gi/git-hound/package.nix b/pkgs/by-name/gi/git-hound/package.nix
index 0a70fdbaea84..acb9fbda42ae 100644
--- a/pkgs/by-name/gi/git-hound/package.nix
+++ b/pkgs/by-name/gi/git-hound/package.nix
@@ -7,27 +7,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-hound";
-  version = "1.7.2";
+  version = "3.2";
 
   src = fetchFromGitHub {
     owner = "tillson";
     repo = "git-hound";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-W+rYDyRIw4jWWO4UZkUHFq/D/7ZXM+y5vdbclk6S0ro=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zd9ttx3U2XtXhsqe3sT8oCUeFmFg5k519TPntCFf+0s=";
   };
 
-  patches = [
-    # https://github.com/tillson/git-hound/pull/66
-    (fetchpatch {
-      url = "https://github.com/tillson/git-hound/commit/cd8aa19401cfdec9e4d76c1f6eb4d85928ec4b03.patch";
-      hash = "sha256-EkdR2KkxxlMLNtKFGpxsQ/msJT5NcMF7irIUcU2WWJY=";
-    })
-  ];
-
   # tests fail outside of nix
   doCheck = false;
 
-  vendorHash = "sha256-8teIa083oMXm0SjzMP+mGOVAel1Hbsp3TSMhdvqVbQs=";
+  vendorHash = "sha256-AgVNfYLs1myhOjIgylcchWKbFwW9qSsYqzqRxRHvKQ0=";
 
   meta = {
     description = "Reconnaissance tool for GitHub code search";
@@ -37,6 +29,7 @@ buildGoModule (finalAttrs: {
       and a unique result scoring system.
     '';
     homepage = "https://github.com/tillson/git-hound";
+    changelog = "https://github.com/tillson/git-hound/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "git-hound";
