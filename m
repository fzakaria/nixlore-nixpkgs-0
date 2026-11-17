From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] pkgs/fetchgithub: inline passthru variable
Date: Tue, 17 Nov 2026 00:17:51 +0000
Message-ID: <589252.patch.bde8d77ff312@nixpkgs.nixlore.dev>
In-Reply-To: <589252@nixpkgs.nixlore.dev>
References: <589252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589252/commits/bde8d77ff312ea7648d5c20ccc4ffceb9c1e6186
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 6c7bb8589363..4322b3d2830a 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -137,9 +137,6 @@ decorate (
         # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
         position = "${position.file}:${toString position.line}";
       };
-    passthruAttrs = removeAttrs args (
-      if useFetchGit then removedPassthruFetchGitNames else removedPassthruFetchZipNames
-    );
     varBase = "NIX${optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
     # We prefer fetchzip in cases we don't need submodules as the hash
     # is more stable in that case.
@@ -173,7 +170,9 @@ decorate (
 
     fetcherArgs =
       finalAttrs:
-      passthruAttrs
+      removeAttrs args (
+        if useFetchGit then removedPassthruFetchGitNames else removedPassthruFetchZipNames
+      )
       // (
         if useFetchGit then
           useFetchGitArgsWDPassing
