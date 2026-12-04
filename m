From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mercurial: 7.2.2 -> 7.2.6
Date: Fri, 04 Dec 2026 00:57:30 +0000
Message-ID: <597285.patch.da1a958533e7@nixpkgs.nixlore.dev>
In-Reply-To: <597285@nixpkgs.nixlore.dev>
References: <597285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597285/commits/da1a958533e79b137290f954d228e17e21cd46e1
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.2.6 is a critical security release fixing HG-SA-2026-001 to 004
(arbitrary code execution via archive, cache poisoning integrity
bypass, write through symlink during parallel update, config injection
through malformed .hgsub). 7.2.5 also updated the vendored and Rust
zstd for CVE-2026-124851 and other Rust dependencies with RUSTSEC
advisories.

Changelog: https://mercurial-scm.org/relnotes/7.2
---
 pkgs/by-name/me/mercurial/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index 3305e2c18900..80dcb73b9fbd 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -43,11 +43,11 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mercurial${lib.optionalString fullBuild "-full"}";
-  version = "7.2.2";
+  version = "7.2.6";
 
   src = fetchurl {
     url = "https://mercurial-scm.org/release/mercurial-${finalAttrs.version}.tar.gz";
-    hash = "sha256-8uyOfu7wUAWRcG03RVXwzrEYgiBo51+jsyvgfdIYT2w=";
+    hash = "sha256-klyuDdoal0Bu+ZnlPJKh0Y7zda3ULi01QVv0gRWjF5k=";
   };
 
   pyproject = false;
@@ -57,7 +57,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       rustPlatform.fetchCargoVendor {
         inherit (finalAttrs) src;
         name = "mercurial-${finalAttrs.version}";
-        hash = "sha256-OGsHK3Bh47V4n+7HYpVp/jymCz1QY45rkWlAW0Hob7g=";
+        hash = "sha256-DOorUsdqr8vO2z5oucgiygpeeS1pxlir5cH6lqw0PHw=";
         sourceRoot = "mercurial-${finalAttrs.version}/rust";
       }
     else
