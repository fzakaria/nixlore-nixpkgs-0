From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/45] fetchDenoDeps: add strictDeps and __structuredAttrs
Date: Mon, 20 Oct 2025 16:53:40 +0000
Message-ID: <453904.patch.c78a703a97b8@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/c78a703a97b8a188188848eef408b2506fde1ddb
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/deno/fetch-deno-deps/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
index dfcf47f95a7d..ec1b83f59a72 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -25,6 +25,8 @@ let
         ...
       }@args:
       {
+        strictDeps = true;
+        __structuredAttrs = true;
         name = args.name or "denoDeps-transformedDenoLock-${finalAttrs.pname}-${finalAttrs.version}";
         src = denoLock;
         unpackCmd = ''
@@ -84,6 +86,8 @@ let
         defaultName = "denoDeps-fetched-${finalAttrs.pname}-${finalAttrs.version}";
       in
       {
+        strictDeps = true;
+        __structuredAttrs = true;
         name =
           if enableAutoFodInvalidation then
             fodNameGenerator argsForFodInvalidation finalAttrs.pname finalAttrs.version
@@ -139,6 +143,8 @@ let
         ...
       }@args:
       {
+        strictDeps = true;
+        __structuredAttrs = true;
         name = args.name or "denoDeps-final-${finalAttrs.pname}-${finalAttrs.version}";
         src = fetched;
         nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
