From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] fetchFromTangled: init
Date: Wed, 19 Aug 2026 10:13:38 +0000
Message-ID: <554240.patch.5eaf4739f91d@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/5eaf4739f91ddc0988279f6566a3f8f3e60bfb03
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/fetchers.chapter.md       |  14 ++
 doc/redirects.json                          |   3 +
 pkgs/build-support/fetchtangled/default.nix | 163 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |   2 +
 4 files changed, 182 insertions(+)
 create mode 100644 pkgs/build-support/fetchtangled/default.nix

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index edb9ab4e0243..d049539339d2 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -988,6 +988,20 @@ fetchRadiclePatch {
 }
 ```
 
+## `fetchFromTangled` {#fetchfromtangled}
+
+This is to be used with tangled repositories. `fetchFromTangled` works with
+very similar arguments to `fetchFromGithub`. However, instead of a `owner` and
+`repo`, a `did` argument is expected.
+
+```nix
+fetchFromTangled {
+  did = "did:plc:jj6ajj6duxnlthwtnob4qyuv"; # tranquil.farm/tranquil-pds
+  tag = "v6.6.0";
+  hash = "sha256-cfTsjmK/IMqT5kMKOGpwwWbBlvtrCDOerUJJ8AVI3kY=";
+}
+```
+
 ## `requireFile` {#requirefile}
 
 `requireFile` allows requesting files that cannot be fetched automatically, but whose content is known.
diff --git a/doc/redirects.json b/doc/redirects.json
index d1e475fa4aa0..74a77528ef79 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -143,6 +143,9 @@
   "ex-writeShellApplication": [
     "index.html#ex-writeShellApplication"
   ],
+  "fetchfromtangled": [
+    "index.html#fetchfromtangled"
+  ],
   "first-package-go": [
     "index.html#first-package-go"
   ],
diff --git a/pkgs/build-support/fetchtangled/default.nix b/pkgs/build-support/fetchtangled/default.nix
new file mode 100644
index 000000000000..4a0052784a64
--- /dev/null
+++ b/pkgs/build-support/fetchtangled/default.nix
@@ -0,0 +1,163 @@
+{
+  lib,
+  repoRevToNameMaybe,
+  fetchgit,
+  fetchzip,
+}@args:
+
+let
+
+  useFetchGitArgsDefault = {
+    deepClone = false;
+    fetchSubmodules = false; # This differs from fetchgit's default
+    fetchLFS = false;
+    forceFetchGit = false;
+    leaveDotGit = null;
+    postCheckout = "";
+    rootDir = "";
+    sparseCheckout = null;
+  };
+  useFetchGitArgsDefaultNullable = {
+    leaveDotGit = false;
+    sparseCheckout = [ ];
+  };
+  useFetchGitargsDefaultNonNull = useFetchGitArgsDefault // useFetchGitArgsDefaultNullable;
+  excludeUseFetchGitArgNames = [
+    "forceFetchGit"
+  ];
+
+  faUseFetchGit = lib.mapAttrs (_: _: true) useFetchGitArgsDefault;
+
+  adjustFunctionArgs = f: lib.setFunctionArgs f (faUseFetchGit // lib.functionArgs f);
+
+  decorate = f: lib.makeOverridable (adjustFunctionArgs f);
+
+  # fetchzip may not be overridable when using external tools, for example nix-prefetch
+  fetchzip =
+    if args.fetchzip ? override then args.fetchzip.override { withUnzip = false; } else args.fetchzip;
+
+in
+
+decorate (
+  {
+    domain ? "tangled.org",
+    did,
+    rev ? null,
+    tag ? null,
+    passthru ? { },
+    meta ? { },
+    ... # For hash agility and additional fetchgit arguments
+  }@args:
+
+  assert lib.assertMsg (lib.xor (tag != null) (
+    rev != null
+  )) "fetchFromTangled requires one of either `rev` or `tag` to be provided (not both).";
+
+  assert lib.assertMsg (lib.strings.hasPrefix "did:" did)
+    "fetchFromTangled requires the `did` key to start with `did:`";
+
+  let
+
+    useFetchGit =
+      lib.mapAttrs (
+        name: nonNullDefault:
+        if args ? ${name} && (useFetchGitArgsDefaultNullable ? ${name} -> args.${name} != null) then
+          args.${name}
+        else
+          nonNullDefault
+      ) useFetchGitargsDefaultNonNull != useFetchGitargsDefaultNonNull;
+
+    useFetchGitArgsWDPassing = lib.overrideExisting (removeAttrs useFetchGitArgsDefault excludeUseFetchGitArgNames) args;
+
+    position = (
+      if args.meta.description or null != null then
+        builtins.unsafeGetAttrPos "description" args.meta
+      else if tag != null then
+        builtins.unsafeGetAttrPos "tag" args
+      else
+        builtins.unsafeGetAttrPos "rev" args
+    );
+
+    baseUrl = "https://${domain}/${did}";
+
+    newMeta =
+      meta
+      // {
+        homepage = meta.homepage or baseUrl;
+        # identifiers = { TODO } // meta.identifiers or { };
+      }
+      // lib.optionalAttrs (position != null) {
+        # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
+        position = "${position.file}:${toString position.line}";
+      };
+
+    passthruAttrs = removeAttrs args (
+      [
+        "domain"
+        "did"
+        "tag"
+        "rev"
+        "fetchSubmodules"
+        "forceFetchGit"
+      ]
+      ++ (if useFetchGit then excludeUseFetchGitArgNames else lib.attrNames faUseFetchGit)
+    );
+
+    # We prefer fetchzip in cases we don't need submodules as the hash
+    # is more stable in that case.
+    fetcher = if useFetchGit then fetchgit else fetchzip;
+
+    fetcherArgs =
+      finalAttrs:
+      passthruAttrs
+      // (
+        if useFetchGit then
+          useFetchGitArgsWDPassing
+          // {
+            inherit tag rev;
+            url = baseUrl;
+            inherit passthru;
+            derivationArgs = {
+              inherit
+                domain
+                did
+                ;
+            };
+          }
+        else
+          let
+            revWithTag = finalAttrs.rev;
+          in
+          {
+            url = "${baseUrl}/archive/${revWithTag}";
+            extension = "tar.gz";
+
+            derivationArgs = {
+              inherit
+                domain
+                did
+                tag
+                ;
+              rev = fetchgit.getRevWithTag {
+                inherit (finalAttrs) tag;
+                rev = finalAttrs.revCustom;
+              };
+              revCustom = rev;
+            };
+
+            passthru = {
+              gitRepoUrl = baseUrl;
+            }
+            // passthru;
+          }
+      )
+      // {
+        name =
+          args.name
+            or (repoRevToNameMaybe finalAttrs.did (lib.revOrTag finalAttrs.revCustom finalAttrs.tag) "tangled");
+        meta = newMeta;
+      };
+  in
+
+  fetcher fetcherArgs
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb93cce8432d..27adc7d04487 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -668,6 +668,8 @@ with pkgs;
   fetchFromRadicle = callPackage ../build-support/fetchradicle { };
   fetchRadiclePatch = callPackage ../build-support/fetchradiclepatch { };
 
+  fetchFromTangled = callPackage ../build-support/fetchtangled { };
+
   fetchgx = callPackage ../build-support/fetchgx { };
 
   fetchItchIo = callPackage ../build-support/fetchitchio { };
