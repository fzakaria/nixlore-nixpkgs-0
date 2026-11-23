From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writeShellApplication: support `pname` and `version`
Date: Mon, 23 Nov 2026 09:46:11 +0000
Message-ID: <592045.patch.2e7d0ce6c3ce@nixpkgs.nixlore.dev>
In-Reply-To: <592045@nixpkgs.nixlore.dev>
References: <592045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592045/commits/2e7d0ce6c3ced3e83d0cd2258917bd3d304786f6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index dcd69ab5f1dc..3e170b894034 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -274,7 +274,9 @@ rec {
   # or https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-writeShellApplication
   writeShellApplication =
     {
-      name,
+      name ? "${pname}-${version}",
+      pname ? null,
+      version ? null,
       text,
       runtimeInputs ? [ ],
       runtimeEnv ? null,
@@ -292,9 +294,11 @@ rec {
       inheritPath ? true,
     }@args:
     writeTextFile {
-      pos = builtins.unsafeGetAttrPos "name" args;
+      pos = builtins.unsafeGetAttrPos (if pname != null then "pname" else "name") args;
       inherit
         name
+        pname
+        version
         meta
         passthru
         derivationArgs
