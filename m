From: "Ratchanan Srirattanamet" <peathot@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Revert "kimai: add an upstream patch to fix CVE-2026-28685"
Date: Mon, 25 May 2026 16:12:06 +0000
Message-ID: <524084.patch.99b9c6d4b9c9@nixpkgs.nixlore.dev>
In-Reply-To: <524084@nixpkgs.nixlore.dev>
References: <524084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524084/commits/99b9c6d4b9c932b9665baae60f202c0ce48bee69
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've learned the hard way that Kimai's commits are not intended to be
cherry-picked, which complicates backporting changes. So I've decided
to stop cherry-picking patches and instead continue bumping minor
versions, accepting one small functionality change along the way.

This reverts commit 428a71328ef4a46987546d5d9fda87c9c544feb3.
---
 pkgs/by-name/ki/kimai/package.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
index 2180500f5406..f796c8d104ef 100644
--- a/pkgs/by-name/ki/kimai/package.nix
+++ b/pkgs/by-name/ki/kimai/package.nix
@@ -1,7 +1,6 @@
 {
   php,
   fetchFromGitHub,
-  fetchpatch2,
   lib,
   nixosTests,
 }:
@@ -17,18 +16,6 @@ php.buildComposerProject2 (finalAttrs: {
     hash = "sha256-sZjDl3nQ4i5KVnM2fLVvaQxMlE225q7EBkgFmTn+ugc=";
   };
 
-  patches = [
-    # https://github.com/kimai/kimai/pull/5849
-    (fetchpatch2 {
-      name = "CVE-2026-28685.patch";
-      url = "https://github.com/kimai/kimai/commit/a0601c8cb28fed1cca19051a8272425069ab758f.patch?full_index=1";
-      # Kimai specifies `tests export-ignore` in its `.gitattributes`, and
-      # `fetchFromGitHub` uses export archive from GitHub.
-      excludes = [ "tests/*" ];
-      hash = "sha256-LOGyGpkhfDBOy9MojJMm9IIlqqeGqKAejfLVIX6FnJw=";
-    })
-  ];
-
   php = php.buildEnv {
     extensions = (
       { enabled, all }:
