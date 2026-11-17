From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] fetchFromGitHub: fix comments after fetchzip-based renames
Date: Tue, 17 Nov 2026 13:10:46 +0000
Message-ID: <589507.patch.29dee458efac@nixpkgs.nixlore.dev>
In-Reply-To: <589507@nixpkgs.nixlore.dev>
References: <589507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589507/commits/29dee458efacca55506d8264ca2c5fc023873074
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 3e6aca8f2af5..f035e245465c 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -29,8 +29,8 @@ let
     "githubBase"
     "varPrefix"
   ];
-  # useFetchGitArgsWD to exclude from automatic passing.
-  # Other useFetchGitArgsWD will pass down to fetchgit.
+  # fetchZipDefaults to exclude from automatic passing.
+  # Other fetchZipDefaults will pass down to fetchgit.
   excludedFetchGitArgs = [
     "forceFetchGit"
   ];
@@ -41,7 +41,7 @@ let
   # Here defines fetchFromGitHub arguments that determines useFetchZip,
   # The attribute value is their default values.
   # As fetchFromGitHub prefers fetchzip for hash stability,
-  # `fetchZipDefaults` attributes should lead to `useFetchGit = true`.
+  # `fetchZipDefaults` attributes should lead to `useFetchZip = true`.
   fetchZipDefaults = {
     deepClone = false;
     fetchSubmodules = false; # This differs from fetchgit's default
