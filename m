From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgbackup: revert sphinxBuilders hack
Date: Fri, 16 Oct 2026 12:43:37 +0000
Message-ID: <574827.patch.57d84e0a01e7@nixpkgs.nixlore.dev>
In-Reply-To: <574827@nixpkgs.nixlore.dev>
References: <574827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574827/commits/57d84e0a01e74ac0070dffcaf2e09e5470b4e13d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fix is now on staging: https://github.com/NixOS/nixpkgs/commit/0608057d5727a5629f5d9056042ef5d6504d187b
---
 pkgs/by-name/bo/borgbackup/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bo/borgbackup/package.nix b/pkgs/by-name/bo/borgbackup/package.nix
index 951989af214b..ee5824ea115f 100644
--- a/pkgs/by-name/bo/borgbackup/package.nix
+++ b/pkgs/by-name/bo/borgbackup/package.nix
@@ -55,11 +55,8 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   sphinxBuilders = [
-    # HACK: sphinxBuilders is currently broken with __structuredAttrs = true,
-    # and ignores all but the first array item. for now, pass them as a single
-    # space-separated entry. fixed on staging, but requires a mass-rebuild.
-    # TODO: revert to [ "singlehtml" "man" ] on staging.
-    "singlehtml man"
+    "singlehtml"
+    "man"
   ];
 
   buildInputs = [
