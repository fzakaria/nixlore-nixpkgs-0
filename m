From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] fetchgit: default argument leaveDotGit to null
Date: Sat, 15 Nov 2025 20:10:10 +0000
Message-ID: <462032.patch.9fe4e65f3cbf@nixpkgs.nixlore.dev>
In-Reply-To: <462032@nixpkgs.nixlore.dev>
References: <462032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462032/commits/9fe4e65f3cbf46dbdf575b63a04df96acf27874a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 4d0c2c7af8b1..ef2c2cd43093 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -66,7 +66,8 @@ lib.makeOverridable (
             # when rootDir is specified, avoid invalidating the result when rev changes
             append = if rootDir != "" then "-${lib.strings.sanitizeDerivationName rootDir}" else "";
           },
-          leaveDotGit ? deepClone || fetchTags,
+          # When null, will default to: `deepClone || fetchTags`
+          leaveDotGit ? null,
           outputHash ? lib.fakeHash,
           outputHashAlgo ? null,
           fetchSubmodules ? true,
@@ -171,9 +172,12 @@ lib.makeOverridable (
               gitConfigFile
               ;
             leaveDotGit =
-              assert fetchTags -> leaveDotGit;
-              assert rootDir != "" -> !leaveDotGit;
-              leaveDotGit;
+              if leaveDotGit != null then
+                assert fetchTags -> leaveDotGit;
+                assert rootDir != "" -> !leaveDotGit;
+                leaveDotGit
+              else
+                deepClone || fetchTags;
             inherit tag;
             revCustom = rev;
             rev = getRevWithTag {
