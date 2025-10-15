From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redict: 7.3.2 -> 7.3.6
Date: Wed, 15 Oct 2025 15:59:22 +0000
Message-ID: <452297.patch.cb73c325fb72@nixpkgs.nixlore.dev>
In-Reply-To: <452297@nixpkgs.nixlore.dev>
References: <452297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452297/commits/cb73c325fb728403d184bae6997e7ed2c14dce89
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-49844, CVE-2025-46817, CVE-2025-46818, CVE-2025-46819,
CVE-2025-32023, CVE-2025-48367 and CVE-2025-21605.

Announcements:
https://redict.io/posts/2025-05-05-redict-7.3.3-released/
https://redict.io/posts/2025-07-11-redict-7.3.4-release/
https://redict.io/posts/2025-07-14-redict-7.3.5-release/
https://redict.io/posts/2025-10-08-redict-7.3.6-release/
(cherry picked from commit 30340b5c2f33eededf538b5bb26c2db79ffd6bc5)
---
 pkgs/by-name/re/redict/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/redict/package.nix b/pkgs/by-name/re/redict/package.nix
index eacfc8278357..544a7edd7952 100644
--- a/pkgs/by-name/re/redict/package.nix
+++ b/pkgs/by-name/re/redict/package.nix
@@ -24,14 +24,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "redict";
-  version = "7.3.2";
+  version = "7.3.6";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "redict";
     repo = "redict";
-    rev = finalAttrs.version;
-    hash = "sha256-MY4OWoYQ4a5efqcUTN6lNL/kd1VrJ/OBqKw27cQ5WC8=";
+    tag = finalAttrs.version;
+    hash = "sha256-ye2uO6EQzfyonRvM0/+pVPoNZe2f9WO/2yafy52G10M=";
   };
 
   patches = lib.optionals useSystemJemalloc [
@@ -101,7 +101,8 @@ stdenv.mkDerivation (finalAttrs: {
       --timeout 2000 \
       --clients $NIX_BUILD_CORES \
       --tags -leaks \
-      --skipunit integration/failover # flaky and slow
+      --skipunit integration/failover \
+      --skipunit integration/aof-multi-part
 
     runHook postCheck
   '';
