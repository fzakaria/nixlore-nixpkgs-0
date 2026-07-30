From: "Olle Mineur" <48391622+Olle-Mineur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel_8, bazel_9: pass proxyImpureEnvVars to the fetch FODs
Date: Thu, 30 Jul 2026 11:15:37 +0000
Message-ID: <547374.patch.494a4859190d@nixpkgs.nixlore.dev>
In-Reply-To: <547374@nixpkgs.nixlore.dev>
References: <547374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547374/commits/494a4859190d95c5dd78cfd285298c7cf3441b7c
X-GitHub-Login: Olle-Mineur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `bazel fetch` and `bazel vendor` fixed-output derivations in
bazelPackage.nix do not pass any impure environment variables, so the
proxy variables cannot reach them and fetching from behind a proxy fails.

The legacy buildBazelPackage does pass them:

    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ fFetchAttrs.impureEnvVars or [ ];

That was added by #87314, closing #52008. Restore the capability for the
bazel_8 and bazel_9 helpers, and let callers name any additional variables
the fetch needs from the ambient environment.

Assisted-by: Kiro CLI (Claude Opus 5, Anthropic)
---
 pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix | 5 +++++
 pkgs/by-name/ba/bazel_9/build-support/bazelPackage.nix | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix b/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
index 8f0c34186ab0..8112ac6728c9 100644
--- a/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
+++ b/pkgs/by-name/ba/bazel_8/build-support/bazelPackage.nix
@@ -30,6 +30,9 @@
   buildInputs ? [ ],
   nativeBuildInputs ? [ ],
   autoPatchelfIgnoreMissingDeps ? null,
+  # Extra impure env vars for the dependency-fetching derivations,
+  # in addition to the proxy variables which are always passed
+  impureEnvVars ? [ ],
 }:
 let
   # FOD produced by `bazel fetch`
@@ -62,6 +65,7 @@ let
         command = "fetch";
         outputHashMode = "recursive";
         commandArgs = [ "--repository_cache=repo_cache" ] ++ commandArgs;
+        impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ impureEnvVars;
         bazelPreBuild = ''
           mkdir repo_cache
         '';
@@ -106,6 +110,7 @@ let
             command = "vendor";
             outputHashMode = "recursive";
             commandArgs = [ "--vendor_dir=vendor_dir" ] ++ commandArgs;
+            impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ impureEnvVars;
             bazelPreBuild = ''
               mkdir vendor_dir
             '';
diff --git a/pkgs/by-name/ba/bazel_9/build-support/bazelPackage.nix b/pkgs/by-name/ba/bazel_9/build-support/bazelPackage.nix
index aef52fc3b389..ab1426697744 100644
--- a/pkgs/by-name/ba/bazel_9/build-support/bazelPackage.nix
+++ b/pkgs/by-name/ba/bazel_9/build-support/bazelPackage.nix
@@ -30,6 +30,9 @@
   buildInputs ? [ ],
   nativeBuildInputs ? [ ],
   autoPatchelfIgnoreMissingDeps ? null,
+  # Extra impure env vars for the dependency-fetching derivations,
+  # in addition to the proxy variables which are always passed
+  impureEnvVars ? [ ],
   patches ? [ ],
 }:
 let
@@ -68,6 +71,7 @@ let
           "--repo_contents_cache="
         ]
         ++ commandArgs;
+        impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ impureEnvVars;
         bazelPreBuild = ''
           mkdir repo_cache
         '';
@@ -113,6 +117,7 @@ let
             command = "vendor";
             outputHashMode = "recursive";
             commandArgs = [ "--vendor_dir=vendor_dir" ] ++ commandArgs;
+            impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ impureEnvVars;
             bazelPreBuild = ''
               mkdir vendor_dir
             '';
