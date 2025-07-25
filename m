From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchFromGitHub: add archiveReproducibilityWorkaround option
Date: Fri, 25 Jul 2025 15:44:08 +0000
Message-ID: <428377.patch.72299b373321@nixpkgs.nixlore.dev>
In-Reply-To: <428377@nixpkgs.nixlore.dev>
References: <428377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428377/commits/72299b37332100bc9e88899af819eaa1a28022a1
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option fetches tarball from GitHub based on tree hash instead of
the tag to get unprocessed data from the repo, and then applies a
partial implementation of `export-subst` to replace certain format
strings, but unlike Git uses reproducible values for them.

This includes an example of using this in a package affected by this
non-reproducibility.

Related PR: https://github.com/NixOS/nixpkgs/pull/417859
Related issue: https://github.com/NixOS/nixpkgs/issues/84312
Inspired by discussion: https://discourse.nixos.org/t/fetchfromgithub-and-the-versioneer-fixing-source-reproducibility/66539
---
 pkgs/build-support/fetchgithub/default.nix    | 71 +++++++++++++++++++
 pkgs/build-support/fetchgithub/tests.nix      | 33 +++++++++
 .../python-modules/ancp-bids/default.nix      |  3 +-
 pkgs/test/default.nix                         |  1 +
 4 files changed, 107 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/fetchgithub/tests.nix

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 2b3ab060418a..a643e7d5cad0 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -3,6 +3,9 @@
   repoRevToNameMaybe,
   fetchgit,
   fetchzip,
+  fetchurl,
+  jq,
+  pure-export-subst,
 }:
 
 lib.makeOverridable (
@@ -21,6 +24,7 @@ lib.makeOverridable (
     sparseCheckout ? [ ],
     githubBase ? "github.com",
     varPrefix ? null,
+    pureExportSubst ? false,
     meta ? { },
     ... # For hash agility
   }@args:
@@ -30,6 +34,20 @@ lib.makeOverridable (
       rev == null
     )) "fetchFromGitHub requires one of either `rev` or `tag` to be provided (not both)."
   );
+  # pureExportSubst relies on fetching commit data from GitHub API by tag,
+  # and currently doesn't support any options that rely on fetchgit.
+  assert
+    pureExportSubst
+    -> (
+      (tag != null)
+      && (rev == null)
+      && !fetchSubmodules
+      && (leaveDotGit == null)
+      && !deepClone
+      && !forceFetchGit
+      && !fetchLFS
+      && (sparseCheckout == [ ])
+    );
 
   let
 
@@ -61,6 +79,7 @@ lib.makeOverridable (
       "private"
       "githubBase"
       "varPrefix"
+      "pureExportSubst"
     ];
     varBase = "NIX${lib.optionalString (varPrefix != null) "_${varPrefix}"}_GITHUB_PRIVATE_";
     useFetchGit =
@@ -75,6 +94,8 @@ lib.makeOverridable (
     fetcher =
       if useFetchGit then
         fetchgit
+      else if pureExportSubst then
+        fetchurl
       # fetchzip may not be overridable when using external tools, for example nix-prefetch
       else if fetchzip ? override then
         fetchzip.override { withUnzip = false; }
@@ -124,6 +145,56 @@ lib.makeOverridable (
             url = gitRepoUrl;
           }
           // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
+        else if pureExportSubst then
+          let
+            apiBase = "https://${
+              if githubBase == "github.com" then "api.github.com" else "${githubBase}/api/v3"
+            }";
+          in
+          {
+            url = "${apiBase}/repos/${owner}/${repo}/git/refs/tags/${tag}";
+            recursiveHash = true;
+            downloadToTemp = true;
+            nativeBuildInputs = [
+              jq
+              pure-export-subst
+            ];
+            postFetch = ''
+              set -euo pipefail
+
+              # $downloadedFile contains JSON about ref
+              source <(jq -r '.object | "obj_type=" + .type + "\nobj_url=" + .url + "\nobj_sha=" + .sha + "\n"' "$downloadedFile")
+              if [ "$obj_type" != "commit" ]; then
+                echo "Unexpected obj_type '$obj_type', expected 'commit'."
+                exit 1
+              fi
+
+              rm "$downloadedFile"
+              success=
+              tryDownload "$obj_url"
+              if ! test -n "$success"; then
+                exit 1
+              fi
+              tree_sha="$(jq -r .tree.sha "$downloadedFile")"
+              mv "$downloadedFile" "$TMPDIR/commit.json"
+
+              success=
+              tryDownload "${apiBase}/repos/${owner}/${repo}/tarball/$tree_sha"
+              if ! test -n "$success"; then
+                exit 1
+              fi
+
+              unpackDir="$TMPDIR/unpack"
+              mkdir "$unpackDir"
+              cd "$unpackDir"
+              mv "$downloadedFile" "$downloadedFile.tar.gz"
+              unpackFile "$downloadedFile.tar.gz"
+              onlyDir="$unpackDir/$(ls -A)"
+              cd "$onlyDir"
+              pure-export-subst "${tag}" "$TMPDIR/commit.json"
+              mv "$onlyDir" "$out"
+            '';
+          }
         else
           {
             # Use the API endpoint for private repos, as the archive URI doesn't
diff --git a/pkgs/build-support/fetchgithub/tests.nix b/pkgs/build-support/fetchgithub/tests.nix
new file mode 100644
index 000000000000..c18b716224f5
--- /dev/null
+++ b/pkgs/build-support/fetchgithub/tests.nix
@@ -0,0 +1,33 @@
+{ testers, fetchFromGitHub, ... }:
+{
+  simple-rev = testers.invalidateFetcherByDrvHash fetchFromGitHub {
+    name = "simple-rev";
+    owner = "smallstep";
+    repo = "certificates";
+    rev = "0cf1c5688708ec4a910c007d7f151c617b722268";
+    hash = "sha256-5W39Nc6WuxhrXbEfPWMaWWAUX6UnjYqlEAPlDCeYgrY=";
+  };
+  simple-tag = testers.invalidateFetcherByDrvHash fetchFromGitHub {
+    name = "simple-tag";
+    owner = "smallstep";
+    repo = "certificates";
+    tag = "v0.28.3";
+    hash = "sha256-5W39Nc6WuxhrXbEfPWMaWWAUX6UnjYqlEAPlDCeYgrY=";
+  };
+  pureExportSubst-simple = testers.invalidateFetcherByDrvHash fetchFromGitHub {
+    name = "export-subst-simple";
+    owner = "smallstep";
+    repo = "certificates";
+    tag = "v0.28.3";
+    hash = "sha256-5W39Nc6WuxhrXbEfPWMaWWAUX6UnjYqlEAPlDCeYgrY=";
+    pureExportSubst = true;
+  };
+  pureExportSubst-noop = testers.invalidateFetcherByDrvHash fetchFromGitHub {
+    name = "export-subst-noop";
+    owner = "smallstep";
+    repo = "certificates";
+    tag = "v0.8.4"; # They didn't have export-subst at that point
+    hash = "sha256-pHs87xXu1ueMMlmUSzrDKYnD1yxpxU2UvOFtjI9ATCw=";
+    pureExportSubst = true;
+  };
+}
diff --git a/pkgs/development/python-modules/ancp-bids/default.nix b/pkgs/development/python-modules/ancp-bids/default.nix
index 10a184ca67cd..72ed3157d430 100644
--- a/pkgs/development/python-modules/ancp-bids/default.nix
+++ b/pkgs/development/python-modules/ancp-bids/default.nix
@@ -21,7 +21,8 @@ buildPythonPackage rec {
     owner = "ANCPLabOldenburg";
     repo = "ancp-bids";
     tag = version;
-    hash = "sha256-n8QfQ2PGdAO6kTfkbFpj3f2gYa3vwuYg+vPpZlGNpb0=";
+    hash = "sha256-EYapqNyfAPj6oCdiSqu/4828N1SPuBDLv75jRSNOjpo=";
+    pureExportSubst = true;
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 6314049ed0bc..cf39f6d39a7c 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -132,6 +132,7 @@ with pkgs;
   fetchzip = recurseIntoAttrs (callPackages ../build-support/fetchzip/tests.nix { });
   fetchgit = recurseIntoAttrs (callPackages ../build-support/fetchgit/tests.nix { });
   fetchFromBitbucket = recurseIntoAttrs (callPackages ../build-support/fetchbitbucket/tests.nix { });
+  fetchFromGitHub = recurseIntoAttrs (callPackages ../build-support/fetchgithub/tests.nix { });
   fetchFirefoxAddon = recurseIntoAttrs (
     callPackages ../build-support/fetchfirefoxaddon/tests.nix { }
   );
