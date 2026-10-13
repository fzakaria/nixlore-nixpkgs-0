From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgbackup: fix build with __structuredAttrs
Date: Tue, 13 Oct 2026 04:06:03 +0000
Message-ID: <573482.patch.aab26b01ae22@nixpkgs.nixlore.dev>
In-Reply-To: <573482@nixpkgs.nixlore.dev>
References: <573482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573482/commits/aab26b01ae22011bf7632b65e5d9baeb5af07a7a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/borgbackup/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/borgbackup/package.nix b/pkgs/by-name/bo/borgbackup/package.nix
index 59014c064d18..951989af214b 100644
--- a/pkgs/by-name/bo/borgbackup/package.nix
+++ b/pkgs/by-name/bo/borgbackup/package.nix
@@ -55,8 +55,11 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   sphinxBuilders = [
-    "singlehtml"
-    "man"
+    # HACK: sphinxBuilders is currently broken with __structuredAttrs = true,
+    # and ignores all but the first array item. for now, pass them as a single
+    # space-separated entry. fixed on staging, but requires a mass-rebuild.
+    # TODO: revert to [ "singlehtml" "man" ] on staging.
+    "singlehtml man"
   ];
 
   buildInputs = [
@@ -81,7 +84,10 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     ];
 
   makeWrapperArgs = [
-    ''--prefix PATH ':' "${openssh}/bin"''
+    "--prefix"
+    "PATH"
+    ":"
+    "${openssh}/bin"
   ];
 
   preInstallSphinx = ''
