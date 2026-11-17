From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] pkgs/fetchgithub: inline overrideExisting function
Date: Tue, 17 Nov 2026 00:17:57 +0000
Message-ID: <589252.patch.dd5ed4ef11db@nixpkgs.nixlore.dev>
In-Reply-To: <589252@nixpkgs.nixlore.dev>
References: <589252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589252/commits/dd5ed4ef11dbd32181be1801a97d3f7218c1a474
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Barely a readability change, and saves a function call.
---
 pkgs/build-support/fetchgithub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index b3b802b98e27..d87ce0f06f4c 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -8,11 +8,11 @@ let
   inherit (lib)
     attrNames
     functionArgs
+    intersectAttrs
     makeOverridable
     mapAttrs
     optionalAttrs
     optionalString
-    overrideExisting
     revOrTag
     setFunctionArgs
     unsafeGetAttrPos
@@ -100,7 +100,7 @@ decorate (
           nonNullDefault
       ) useFetchGitargsDefaultNonNull != useFetchGitargsDefaultNonNull;
 
-    useFetchGitArgsWDPassing = overrideExisting useFetchGitArgsExcluded args;
+    useFetchGitArgsWDPassing = useFetchGitArgsExcluded // intersectAttrs useFetchGitArgsExcluded args;
 
     position = (
       if args.meta.description or null != null then
