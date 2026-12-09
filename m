From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel_9: fix darwin-sandbox detection inside a sandbox
Date: Wed, 09 Dec 2026 01:50:35 +0000
Message-ID: <599663.patch.4ef4dc3b5e52@nixpkgs.nixlore.dev>
In-Reply-To: <599663@nixpkgs.nixlore.dev>
References: <599663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599663/commits/4ef4dc3b5e52f1b61bbe6b9c12a4f820b46ad2e1
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/ba/bazel_9/package.nix             |  4 ++++
 .../ba/bazel_9/patches/darwin_sandbox.patch     | 17 +++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/ba/bazel_9/patches/darwin_sandbox.patch

diff --git a/pkgs/by-name/ba/bazel_9/package.nix b/pkgs/by-name/ba/bazel_9/package.nix
index 7e52c35d6ed1..a21e12c805cb 100644
--- a/pkgs/by-name/ba/bazel_9/package.nix
+++ b/pkgs/by-name/ba/bazel_9/package.nix
@@ -144,6 +144,10 @@ stdenv.mkDerivation rec {
     (replaceVars ./patches/xcode.patch {
       clangDarwin = "${stdenv.cc}/bin/clang";
     })
+
+    # The darwin-sandbox support probe must use a real profile: nested inside
+    # the Nix builder's sandbox only a no-op "(allow default)" profile applies.
+    ./patches/darwin_sandbox.patch
   ];
 
   patches = lib.optionals isDarwin darwinPatches ++ [
diff --git a/pkgs/by-name/ba/bazel_9/patches/darwin_sandbox.patch b/pkgs/by-name/ba/bazel_9/patches/darwin_sandbox.patch
new file mode 100644
index 000000000000..aa9d129a9ccd
--- /dev/null
+++ b/pkgs/by-name/ba/bazel_9/patches/darwin_sandbox.patch
@@ -0,0 +1,17 @@
+diff --git a/src/main/java/com/google/devtools/build/lib/sandbox/DarwinSandboxedSpawnRunner.java b/src/main/java/com/google/devtools/build/lib/sandbox/DarwinSandboxedSpawnRunner.java
+index 8c844d0..a849ef8 100644
+--- a/src/main/java/com/google/devtools/build/lib/sandbox/DarwinSandboxedSpawnRunner.java
++++ b/src/main/java/com/google/devtools/build/lib/sandbox/DarwinSandboxedSpawnRunner.java
+@@ -79,7 +79,11 @@ final class DarwinSandboxedSpawnRunner extends AbstractSandboxSpawnRunner {
+   private static boolean computeIsSupported(ImmutableMap<String, String> clientEnv)
+       throws InterruptedException {
+     ImmutableList<String> args =
+-        ImmutableList.of(sandboxExecBinary, "-p", "(version 1) (allow default)", "/usr/bin/true");
++        ImmutableList.of(
++            sandboxExecBinary,
++            "-p",
++            "(version 1) (allow default) (deny file-write*)",
++            "/usr/bin/true");
+ 
+     ImmutableMap<String, String> env = ImmutableMap.of();
+     File cwd = new File("/usr/bin");
