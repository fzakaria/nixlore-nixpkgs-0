From: "Ratchanan Srirattanamet" <peathot@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kimai: add an upstream patch to fix CVE-2026-28685
Date: Thu, 12 Mar 2026 13:51:53 +0000
Message-ID: <499270.patch.428a71328ef4@nixpkgs.nixlore.dev>
In-Reply-To: <499270@nixpkgs.nixlore.dev>
References: <499270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499270/commits/428a71328ef4a46987546d5d9fda87c9c544feb3
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is done instead of bumping Kimai to 2.51.0 because Kimai 2.50.0
introduces a breaking change in which it "removed support for file://
urls in Markdown" [^1].

Fixes https://github.com/NixOS/nixpkgs/issues/497620 for 25.11.

[^1]: https://github.com/kimai/kimai/releases/tag/2.50.0

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/ki/kimai/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
index f796c8d104ef..2180500f5406 100644
--- a/pkgs/by-name/ki/kimai/package.nix
+++ b/pkgs/by-name/ki/kimai/package.nix
@@ -1,6 +1,7 @@
 {
   php,
   fetchFromGitHub,
+  fetchpatch2,
   lib,
   nixosTests,
 }:
@@ -16,6 +17,18 @@ php.buildComposerProject2 (finalAttrs: {
     hash = "sha256-sZjDl3nQ4i5KVnM2fLVvaQxMlE225q7EBkgFmTn+ugc=";
   };
 
+  patches = [
+    # https://github.com/kimai/kimai/pull/5849
+    (fetchpatch2 {
+      name = "CVE-2026-28685.patch";
+      url = "https://github.com/kimai/kimai/commit/a0601c8cb28fed1cca19051a8272425069ab758f.patch?full_index=1";
+      # Kimai specifies `tests export-ignore` in its `.gitattributes`, and
+      # `fetchFromGitHub` uses export archive from GitHub.
+      excludes = [ "tests/*" ];
+      hash = "sha256-LOGyGpkhfDBOy9MojJMm9IIlqqeGqKAejfLVIX6FnJw=";
+    })
+  ];
+
   php = php.buildEnv {
     extensions = (
       { enabled, all }:
