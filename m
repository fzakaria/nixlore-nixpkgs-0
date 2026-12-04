From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mercurial: 7.2.4 -> 7.2.6
Date: Fri, 04 Dec 2026 21:40:26 +0000
Message-ID: <597676.patch.4927cf152eda@nixpkgs.nixlore.dev>
In-Reply-To: <597676@nixpkgs.nixlore.dev>
References: <597676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597676/commits/4927cf152edac1866a3fad7b0c44975e6873eb38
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
index 0732bfca706c..ca98f39e2887 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -42,11 +42,11 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mercurial${lib.optionalString fullBuild "-full"}";
-  version = "7.2.4";
+  version = "7.2.6";
 
   src = fetchurl {
     url = "https://mercurial-scm.org/release/mercurial-${finalAttrs.version}.tar.gz";
-    hash = "sha256-hYOeDznmy4k6iJMqo272YXWfPFxd5FUa0mvZ31PLcaI=";
+    hash = "sha256-klyuDdoal0Bu+ZnlPJKh0Y7zda3ULi01QVv0gRWjF5k=";
   };
 
   pyproject = true;
@@ -56,7 +56,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       rustPlatform.fetchCargoVendor {
         inherit (finalAttrs) src;
         name = "mercurial-${finalAttrs.version}";
-        hash = "sha256-OGsHK3Bh47V4n+7HYpVp/jymCz1QY45rkWlAW0Hob7g=";
+        hash = "sha256-DOorUsdqr8vO2z5oucgiygpeeS1pxlir5cH6lqw0PHw=";
         sourceRoot = "mercurial-${finalAttrs.version}/rust";
       }
     else
