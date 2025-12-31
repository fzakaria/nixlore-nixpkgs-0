From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gerrit: Replace gitUpdater with nix-update-script
Date: Wed, 31 Dec 2025 23:30:16 +0000
Message-ID: <475734.patch.3b2ec62f1876@nixpkgs.nixlore.dev>
In-Reply-To: <475734@nixpkgs.nixlore.dev>
References: <475734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475734/commits/3b2ec62f1876a7aec8e70d29c8e4fa5378f4051d
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gitUpdater does not allow configuring a custom path pointing to
the Nix file containing the version and hash strings, which will be
needed in a later commit. nix-update-script does. Use it.

Note that customizing the path is not needed in this commit, but making
a dedicated commit reduces the diff later.

The following command was used to verify that updating still works:

    nix-shell maintainers/scripts/update.nix --argstr package gerrit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ge/gerrit/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ge/gerrit/package.nix b/pkgs/by-name/ge/gerrit/package.nix
index 4d7c87408399..b2e3c059ecc6 100644
--- a/pkgs/by-name/ge/gerrit/package.nix
+++ b/pkgs/by-name/ge/gerrit/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  gitUpdater,
+  nix-update-script,
   nixosTests,
 }:
 
@@ -21,10 +21,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gitUpdater {
-      url = "https://gerrit.googlesource.com/gerrit";
-      rev-prefix = "v";
-      allowedVersions = "^[0-9\\.]+$";
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--url=https://github.com/GerritCodeReview/gerrit"
+        "--version-regex=v([0-9\\.]+)"
+      ];
     };
     # A list of plugins that are part of the gerrit.war file.
     # Use `java -jar gerrit.war ls | grep plugins/` to generate that list.
