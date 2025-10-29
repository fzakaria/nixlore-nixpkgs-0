From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] importNpmLock: fix handling of git url
Date: Wed, 29 Oct 2025 03:27:03 +0000
Message-ID: <456663.patch.cdc27ddf5d79@nixpkgs.nixlore.dev>
In-Reply-To: <456663@nixpkgs.nixlore.dev>
References: <456663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456663/commits/cdc27ddf5d7955e5882a3d6dd0213e0c7426399a
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [current lock file format](https://docs.npmjs.com/cli/v11/configuring-npm/package-lock-json) indicates that the resolved field should be the full git url with commit sha.
---
 .../node/import-npm-lock/default.nix          | 42 ++++++++++++++-----
 .../node/test/import-npm-lock/default.nix     |  4 ++
 pkgs/test/default.nix                         |  1 +
 3 files changed, 36 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/build-support/node/test/import-npm-lock/default.nix

diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
index c299ca46928d..7874dd04d7e0 100644
--- a/pkgs/build-support/node/import-npm-lock/default.nix
+++ b/pkgs/build-support/node/import-npm-lock/default.nix
@@ -31,12 +31,15 @@ let
       if module ? "resolved" && module.resolved != null then
         (
           let
-            # Parse scheme from URL
-            mUrl = match "(.+)://(.+)" module.resolved;
-            scheme = elemAt mUrl 0;
+            # Parse scheme, URL, and optional fragment from URL (e.g., "git+ssh://...#hash")
+            urlParts = match "(.+)://([^#]+)#?(.*)" module.resolved;
+            scheme = elemAt urlParts 0;
+            urlWithoutFragment = elemAt urlParts 1;
+            fragment = elemAt urlParts 2;
+            isGit = lib.hasPrefix "git" scheme;
           in
           (
-            if mUrl == null then
+            if urlParts == null then
               (
                 assert npmRoot != null;
                 {
@@ -51,13 +54,30 @@ let
                 }
                 // fetcherOpts
               ))
-            else if lib.hasPrefix "git" module.resolved then
-              (fetchGit (
-                {
-                  url = module.resolved;
-                }
-                // fetcherOpts
-              ))
+            else if isGit then
+              (
+                let
+                  url = "${scheme}://${urlWithoutFragment}";
+                  hasRev = fragment != "";
+
+                  gitSrc = fetchGit (
+                    {
+                      inherit url;
+                    }
+                    // lib.optionalAttrs hasRev { rev = fragment; }
+                    // fetcherOpts
+                  );
+
+                  # Wrap the source in a tarball because directories have different semantics
+                  # (transitive dependencies aren't installed)
+                  pname = module.name or "package";
+                  version = module.version or "0.0.0";
+                in
+                # Prepend package/ to the files to match the format expected by npm
+                runCommand "${pname}-${version}.tgz" { } ''
+                  tar czf $out --transform 's,^,package/,' -C ${gitSrc} .
+                ''
+              )
             else
               throw "Unsupported URL scheme: ${scheme}"
           )
diff --git a/pkgs/build-support/node/test/import-npm-lock/default.nix b/pkgs/build-support/node/test/import-npm-lock/default.nix
new file mode 100644
index 000000000000..4a3fcd1cded0
--- /dev/null
+++ b/pkgs/build-support/node/test/import-npm-lock/default.nix
@@ -0,0 +1,4 @@
+{ callPackage }:
+
+{
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 62e29d24ce0b..1d450d82cb34 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -164,6 +164,7 @@ with pkgs;
 
   buildRustCrate = recurseIntoAttrs (callPackage ../build-support/rust/build-rust-crate/test { });
   importCargoLock = recurseIntoAttrs (callPackage ../build-support/rust/test/import-cargo-lock { });
+  importNpmLock = recurseIntoAttrs (callPackage ../build-support/node/test/import-npm-lock { });
 
   vim = callPackage ./vim { };
 
