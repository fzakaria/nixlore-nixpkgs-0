From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] pkgs/fetchgithub: move constant removeAttrs to higher scope
Date: Tue, 17 Nov 2026 00:17:56 +0000
Message-ID: <589252.patch.b4e65ec1bd8c@nixpkgs.nixlore.dev>
In-Reply-To: <589252@nixpkgs.nixlore.dev>
References: <589252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589252/commits/b4e65ec1bd8c7446353a2b13112311ee9c6af899
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index b53f291943aa..b3b802b98e27 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -56,6 +56,7 @@ let
     sparseCheckout = [ ];
   };
 
+  useFetchGitArgsExcluded = removeAttrs useFetchGitArgsDefault excludeUseFetchGitArgNames;
   useFetchGitargsDefaultNonNull = useFetchGitArgsDefault // useFetchGitArgsDefaultNullable;
 
   faUseFetchGit = mapAttrs (_: _: true) useFetchGitArgsDefault;
@@ -99,7 +100,7 @@ decorate (
           nonNullDefault
       ) useFetchGitargsDefaultNonNull != useFetchGitargsDefaultNonNull;
 
-    useFetchGitArgsWDPassing = overrideExisting (removeAttrs useFetchGitArgsDefault excludeUseFetchGitArgNames) args;
+    useFetchGitArgsWDPassing = overrideExisting useFetchGitArgsExcluded args;
 
     position = (
       if args.meta.description or null != null then
