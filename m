From: "Alex O'Brien" <3541@3541.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel_9: fix linux-sandbox
Date: Tue, 07 Apr 2026 01:40:19 +0000
Message-ID: <507450.patch.15581ac653ca@nixpkgs.nixlore.dev>
In-Reply-To: <507450@nixpkgs.nixlore.dev>
References: <507450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507450/commits/15581ac653ca03fabd47e4c475968136e30cf93e
X-GitHub-Login: 3541
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying PR #461754 to bazel_9.
---
 pkgs/by-name/ba/bazel_9/package.nix                 |  5 +++++
 pkgs/by-name/ba/bazel_9/patches/linux_sandbox.patch | 13 +++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/ba/bazel_9/patches/linux_sandbox.patch

diff --git a/pkgs/by-name/ba/bazel_9/package.nix b/pkgs/by-name/ba/bazel_9/package.nix
index 3adbe137608a..287b30e1c357 100644
--- a/pkgs/by-name/ba/bazel_9/package.nix
+++ b/pkgs/by-name/ba/bazel_9/package.nix
@@ -211,6 +211,11 @@ stdenv.mkDerivation rec {
     (replaceVars ./patches/usr_bin_env.patch {
       usrBinEnv = "${coreutils}/bin/env";
     })
+
+    # Bazel tries to run "/bin/true" to test if linux-sandbox works.
+    (replaceVars ./patches/linux_sandbox.patch {
+      binTrue = "${coreutils}/bin/true";
+    })
   ];
 
   meta = {
diff --git a/pkgs/by-name/ba/bazel_9/patches/linux_sandbox.patch b/pkgs/by-name/ba/bazel_9/patches/linux_sandbox.patch
new file mode 100644
index 000000000000..033f06a77403
--- /dev/null
+++ b/pkgs/by-name/ba/bazel_9/patches/linux_sandbox.patch
@@ -0,0 +1,13 @@
+diff --git a/src/main/java/com/google/devtools/build/lib/sandbox/LinuxSandboxedSpawnRunner.java b/src/main/java/com/google/devtools/build/lib/sandbox/LinuxSandboxedSpawnRunner.java
+index dc188b4ce2..46d338c9af 100644
+--- a/src/main/java/com/google/devtools/build/lib/sandbox/LinuxSandboxedSpawnRunner.java
++++ b/src/main/java/com/google/devtools/build/lib/sandbox/LinuxSandboxedSpawnRunner.java
+@@ -106,7 +106,7 @@ final class LinuxSandboxedSpawnRunner extends AbstractSandboxSpawnRunner {
+     ImmutableList<String> linuxSandboxArgv =
+         LinuxSandboxCommandLineBuilder.commandLineBuilder(linuxSandbox)
+             .setTimeout(options.getLocalSigkillGraceSeconds())
+-            .buildForCommand(ImmutableList.of("/bin/true"));
++            .buildForCommand(ImmutableList.of("@binTrue@"));
+     ImmutableMap<String, String> env = ImmutableMap.of();
+     Path execRoot = cmdEnv.getExecRoot();
+     File cwd = execRoot.getPathFile();
