From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] fetchPnpmDeps: Use writableTmpDirAsHomeHook
Date: Thu, 05 Feb 2026 22:16:36 +0000
Message-ID: <487443.patch.f2fb3dfd4073@nixpkgs.nixlore.dev>
In-Reply-To: <487443@nixpkgs.nixlore.dev>
References: <487443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487443/commits/f2fb3dfd407382f087762b124afbe75756d717d1
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
index 1b29f750cab5..597709ad97f9 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
@@ -6,6 +6,7 @@
   jq,
   moreutils,
   pnpm,
+  writableTmpDirAsHomeHook,
   yq,
   zstd,
 }:
@@ -70,6 +71,7 @@ lib.extendMkDerivation {
         jq
         moreutils
         pnpm # from args
+        writableTmpDirAsHomeHook
         yq
         zstd
       ]
@@ -87,8 +89,6 @@ lib.extendMkDerivation {
           exit 1
         fi
 
-        export HOME=$(mktemp -d)
-
         # For fetcherVersion < 3, the pnpm store files are placed directly into $out.
         # For fetcherVersion >= 3, it is bundled into a compressed tarball within $out,
         # without distributing the uncompressed store files.
