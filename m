From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] pkgs/fetchgitHub: inline git repo variable
Date: Tue, 17 Nov 2026 00:17:58 +0000
Message-ID: <589252.patch.c3a587ab2a50@nixpkgs.nixlore.dev>
In-Reply-To: <589252@nixpkgs.nixlore.dev>
References: <589252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589252/commits/c3a587ab2a50985154f8d22da3be0c7decbc9a5c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extremely minor readability regression, and saves a binding.
---
 pkgs/build-support/fetchgithub/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index d87ce0f06f4c..5674909b0480 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -112,8 +112,6 @@ decorate (
     );
     baseUrl = "https://${githubBase}/${owner}/${repo}";
     varBase = "NIX${optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
-
-    gitRepoUrl = "${baseUrl}.git";
   in
   # We prefer fetchzip in cases we don't need submodules as the hash
   # is more stable in that case.
@@ -127,7 +125,7 @@ decorate (
         useFetchGitArgsWDPassing
         // {
           inherit tag rev;
-          url = gitRepoUrl;
+          url = "${baseUrl}.git";
           inherit passthru;
           derivationArgs = {
             inherit
@@ -173,7 +171,7 @@ decorate (
             revCustom = rev;
           };
           passthru = {
-            inherit gitRepoUrl;
+            gitRepoUrl = "${baseUrl}.git";
           }
           // passthru;
         }
