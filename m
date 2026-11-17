From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] pkgs/fetchgithub: inline fetchgit variable
Date: Tue, 17 Nov 2026 00:17:59 +0000
Message-ID: <589252.patch.a9270af1ee84@nixpkgs.nixlore.dev>
In-Reply-To: <589252@nixpkgs.nixlore.dev>
References: <589252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589252/commits/a9270af1ee849045bd338b9b9e481bb795bfb76d
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 5674909b0480..9cd24a3c3b28 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -100,8 +100,6 @@ decorate (
           nonNullDefault
       ) useFetchGitargsDefaultNonNull != useFetchGitargsDefaultNonNull;
 
-    useFetchGitArgsWDPassing = useFetchGitArgsExcluded // intersectAttrs useFetchGitArgsExcluded args;
-
     position = (
       if args.meta.description or null != null then
         unsafeGetAttrPos "description" args.meta
@@ -122,7 +120,8 @@ decorate (
     )
     // (
       if useFetchGit then
-        useFetchGitArgsWDPassing
+        useFetchGitArgsExcluded
+        // intersectAttrs useFetchGitArgsExcluded args
         // {
           inherit tag rev;
           url = "${baseUrl}.git";
