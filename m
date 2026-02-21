From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bazel_7: fix enableNixHacks build on darwin
Date: Sat, 21 Feb 2026 16:33:52 +0000
Message-ID: <492814.patch.a909f97e59e8@nixpkgs.nixlore.dev>
In-Reply-To: <492814@nixpkgs.nixlore.dev>
References: <492814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492814/commits/a909f97e59e8ac410e99b9e890dcd5a51810ed72
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The enableNixHacks patch unconditionally treated any existing repository
directory as valid, bypassing marker file validation. When bazel's module
extension framework created empty directories for extension-generated
repos (like local_config_xcode), the hack returned these before the
repository rule could populate them with BUILD files.

Fix by checking for BUILD/BUILD.bazel file existence before considering
a cached repo valid. Empty repos now fall through to execute the
repository rule, which generates proper stubs.

Fixes: https://github.com/NixOS/nixpkgs/issues/390395
---
 .../bazel_7/nix-build-bazel-package-hacks.patch  | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ba/bazel_7/nix-build-bazel-package-hacks.patch b/pkgs/by-name/ba/bazel_7/nix-build-bazel-package-hacks.patch
index 28fe172f3e5c..82e6715b203d 100644
--- a/pkgs/by-name/ba/bazel_7/nix-build-bazel-package-hacks.patch
+++ b/pkgs/by-name/ba/bazel_7/nix-build-bazel-package-hacks.patch
@@ -10,9 +10,9 @@ index 53e6494656..22261cd268 100644
  import java.util.Map;
  import java.util.Optional;
  import java.util.TreeMap;
-@@ -193,16 +194,11 @@ public final class RepositoryDelegatorFunction implements SkyFunction {
+@@ -193,16 +194,15 @@ public final class RepositoryDelegatorFunction implements SkyFunction {
        }
- 
+
        if (shouldUseCachedRepos(env, handler, repoRoot, rule)) {
 -        // Make sure marker file is up-to-date; correctly describes the current repository state
 -        byte[] markerHash = digestWriter.areRepositoryAndMarkerFileConsistent(handler, env);
@@ -20,8 +20,12 @@ index 53e6494656..22261cd268 100644
 -          return null;
 -        }
 -        if (markerHash != null) { // repo exist & up-to-date
-+        {
-+          // Nix hack: Always consider cached dirs as up-to-date
++        // Nix hack: Skip marker file validation but only for repos that have
++        // been fully initialized. Check for common root files that indicate a
++        // real repo, not an empty dir created by module extensions before the
++        // repository rule has had a chance to run.
++        if (repoRoot.getChild("BUILD").exists() || repoRoot.getChild("BUILD.bazel").exists()
++            || repoRoot.getChild("WORKSPACE").exists() || repoRoot.getChild("WORKSPACE.bazel").exists()) {
            return RepositoryDirectoryValue.builder()
                .setPath(repoRoot)
 -              .setDigest(markerHash)
@@ -30,8 +34,6 @@ index 53e6494656..22261cd268 100644
                .build();
          }
        }
-
-
 diff --git a/src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java b/src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java
 index 649647c5f2..64d05b530c 100644
 --- a/src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java
@@ -43,4 +45,4 @@ index 649647c5f2..64d05b530c 100644
 -      builder.environment().clear();
        builder.environment().putAll(params.getEnv());
      }
- 
+
