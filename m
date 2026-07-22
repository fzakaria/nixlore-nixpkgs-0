From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unstableGitUpdater: support updating hashes for vendored deps
Date: Wed, 22 Jul 2026 02:37:14 +0000
Message-ID: <544413.patch.70f9c8da9049@nixpkgs.nixlore.dev>
In-Reply-To: <544413@nixpkgs.nixlore.dev>
References: <544413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544413/commits/70f9c8da90499cb32b96046d6f5cdd52d944a756
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/common-updater/unstable-updater.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
index efd4de49378e..eb783a7755f8 100644
--- a/pkgs/common-updater/unstable-updater.nix
+++ b/pkgs/common-updater/unstable-updater.nix
@@ -21,6 +21,7 @@
   tagPrefix ? null, # strip this prefix from a tag name
   tagConverter ? null, # A command to convert more complex tag formats. It receives the git tag via stdin and should convert it into x.y.z format to stdout
   shallowClone ? true,
+  vendoredDeps ? [ ], # things like pnpmDeps
 }:
 
 assert lib.asserts.assertMsg (
@@ -40,6 +41,7 @@ let
       set -ex
 
       url=""
+      vendored_deps=""
       branch=""
       hardcode_zero_version=""
       tag_format=""
@@ -55,6 +57,9 @@ let
             --url=*)
               url="''${flag#*=}"
               ;;
+            --vendored-deps=*)
+              vendored_deps="''${flag#*=}"
+              ;;
             --branch=*)
               branch="''${flag#*=}"
               ;;
@@ -159,6 +164,13 @@ let
           "$new_version" \
           --rev="$commit_sha" \
           --print-changes
+      # update hashes of vendored deps, do not use --print-changes
+      for vendored_dep in $vendored_deps; do
+          update-source-version \
+              "$UPDATE_NIX_ATTR_PATH" \
+              --ignore-same-version \
+              --source-key="$vendored_dep"
+      done
     '';
   };
 
@@ -183,3 +195,6 @@ in
 ++ lib.optionals shallowClone [
   "--shallow-clone"
 ]
+++ lib.optionals (vendoredDeps != [ ]) [
+  "--vendored-deps=${toString vendoredDeps}"
+]
