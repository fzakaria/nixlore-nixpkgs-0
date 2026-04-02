From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] [WIP] jetbrains.source: add patch for jps-to-bazel.cmd
Date: Thu, 02 Apr 2026 22:28:22 +0000
Message-ID: <506152.patch.80c1558fe878@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152/commits/80c1558fe878abce317ef18ba3851c47ead451fc
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jetbrains/patches/jps-to-bazel-env-bash.patch     | 11 +++++++++++
 .../jpsModelToBazelCommunityOnly-env-bash.patch       |  2 +-
 pkgs/applications/editors/jetbrains/source/build.nix  |  4 ++++
 3 files changed, 16 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch

diff --git a/pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch b/pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch
new file mode 100644
index 000000000000..4296304be1ff
--- /dev/null
+++ b/pkgs/applications/editors/jetbrains/patches/jps-to-bazel-env-bash.patch
@@ -0,0 +1,11 @@
+--- a/platform/build-scripts/bazel/jps-to-bazel.cmd
++++ b/platform/build-scripts/bazel/jps-to-bazel.cmd
+@@ -9,7 +9,7 @@
+ root="$script_dir/../../../.."
+ 
+ cd "$script_dir"
+-exec /bin/bash "$root/bazel.cmd" run //:jps-to-bazel -- "$@"
++exec bazel run @bazelRunArgs@ --registry=file://@registry@ --repository_cache=repo_cache //:jps-to-bazel -- "$@"
+ :CMDSCRIPT
+ 
+ pushd "%~dp0"
diff --git a/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch b/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch
index a7001edc8bd9..71daf4cf010e 100644
--- a/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch
+++ b/pkgs/applications/editors/jetbrains/patches/jpsModelToBazelCommunityOnly-env-bash.patch
@@ -5,7 +5,7 @@
  script_dir="$(cd "$(dirname "$0")"; pwd)"
  cd "$script_dir/../platform/build-scripts/bazel"
 -exec /bin/bash "../../../bazel.cmd" run "$@" //:jps-to-bazel
-+exec bazel run @bazelRunArgs@ --registry=file://@registry@ --repository_cache=repo_cache "$@" //:jps-to-bazel
++exec bazel run @bazelRunArgs@ --registry=file://@registry@ --repository_cache=repo_cache  "$@" //:jps-to-bazel
  
  :CMDSCRIPT
  
diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
index a55e07f4776f..0b676fb97a29 100644
--- a/pkgs/applications/editors/jetbrains/source/build.nix
+++ b/pkgs/applications/editors/jetbrains/source/build.nix
@@ -260,6 +260,10 @@ let
       bazelRunArgs = lib.join " " bazelArgs;
       registry = bazelRegistry;
     })
+    (replaceVars ../patches/jps-to-bazel-env-bash.patch {
+      bazelRunArgs = lib.join " " bazelArgs;
+      registry = bazelRegistry;
+    })
   ];
 
   refreshedLockfile = bazel.derivation {
