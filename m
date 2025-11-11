From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-tex-env: Pass `pathsToLink` as an argument, not an attr.
Date: Tue, 11 Nov 2025 11:39:34 +0000
Message-ID: <460639.patch.ae0b6c5a8b97@nixpkgs.nixlore.dev>
In-Reply-To: <460639@nixpkgs.nixlore.dev>
References: <460639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460639/commits/ae0b6c5a8b97d0bf01ac8fd335c993aa545e221e
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves an issue that began with
https://github.com/NixOS/nixpkgs/pull/451871 because `pathsToLink` is
no longer the operative attr in the derivation. Passing it as an
argument properly translates it to the `pathsToLinkJSON` attr that it
needs to be.
---
 pkgs/tools/typesetting/tex/texlive/build-tex-env.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
index d179ef835a92..154ad98cab05 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
@@ -45,13 +45,17 @@ lib.fix (
     ### buildEnv with custom attributes
     buildEnv' =
       args:
-      (
-        buildEnv { inherit (args) name paths; }
+      (buildEnv (
+        {
+          inherit (args) name paths;
+        }
         // lib.optionalAttrs (args ? extraOutputsToInstall) { inherit (args) extraOutputsToInstall; }
-      ).overrideAttrs
+        // lib.optionalAttrs (args ? pathsToLink) { inherit (args) pathsToLink; }
+      )).overrideAttrs
         (
           removeAttrs args [
             "extraOutputsToInstall"
+            "pathsToLink"
             "name"
             "paths"
             "pkgs"
