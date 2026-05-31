From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] redumper: set REDUMPER_VERSION_BUILD to Git tag
Date: Sun, 31 May 2026 03:56:04 +0000
Message-ID: <526210.patch.98d42d95dd69@nixpkgs.nixlore.dev>
In-Reply-To: <526210@nixpkgs.nixlore.dev>
References: <526210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526210/commits/98d42d95dd699c224037f8fab809a8b32df80630
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream CI sets REDUMPER_VERSION_BUILD to match the latest Git tag
[1][2][3].

[1]: https://github.com/superg/redumper/blob/c3348e2729952bc42dc6f4bb136d6aaaf0de6692/.github/workflows/cmake.yml#L31-L33
[2]: https://github.com/superg/redumper/blob/c3348e2729952bc42dc6f4bb136d6aaaf0de6692/.github/workflows/cmake.yml#L94
[3]: https://github.com/superg/redumper/blob/c3348e2729952bc42dc6f4bb136d6aaaf0de6692/.github/workflows/cmake.yml#L162
---
 pkgs/by-name/re/redumper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index 58c5eb52a723..73fafb01c144 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -39,7 +39,7 @@ llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
 
   # https://github.com/superg/redumper/blob/main/.github/workflows/cmake.yml
   cmakeFlags = [
-    "-DREDUMPER_VERSION_BUILD=${finalAttrs.version}"
+    "-DREDUMPER_VERSION_BUILD=${finalAttrs.src.tag}"
     "-DFETCHCONTENT_SOURCE_DIR_GOOGLETEST=${gtest.src}"
   ];
 
