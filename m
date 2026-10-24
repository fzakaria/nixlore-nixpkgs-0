From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ghidra: add sandboxProfile
Date: Sat, 24 Oct 2026 06:40:18 +0000
Message-ID: <578183.patch.8e4d6929bded@nixpkgs.nixlore.dev>
In-Reply-To: <578183@nixpkgs.nixlore.dev>
References: <578183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578183/commits/8e4d6929bded2d26bf8223ad003af20eb8e628df
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* after rebase over master(db379a58acfef9783b46ffde2957dac397c92b85),
  `aarch64-darwin` build was failing due to:
  ```
    Caused by: org.gradle.internal.remote.internal.ConnectException: Could not connect to server [7ae95258-3b44-4127-ae1c-124d4b892775 port:49581, addresses:[/127.0.0.1]]. Tried addresses: [/127.0.0.1].
        at org.gradle.internal.remote.internal.inet.TcpOutgoingConnector.connect(TcpOutgoingConnector.java:80)
        at org.gradle.launcher.daemon.client.DefaultDaemonConnector.connectToDaemon(DefaultDaemonConnector.java:271)
        at org.gradle.launcher.daemon.client.DefaultDaemonConnector.connectToDaemonWithId(DefaultDaemonConnector.java:257)
        ... 24 more
Caused by: java.net.SocketException: Operation not permitted
        at java.base/sun.nio.ch.Net.connect0(Native Method)
        at java.base/sun.nio.ch.Net.connect(Net.java:546)
        at java.base/sun.nio.ch.Net.connect(Net.java:553)
  ```

  Inspecting darwin sandbox logs on machine reveal the following:

  ```
    Sandbox: java(6927) deny(1) network-outbound remote:*:49581
  ```

  Module was updated with to include a modified `sandboxProfile`:
  ```
    sandboxProfile = ''
      (allow network-outbound (remote ip "*:49581"))
    '';
  ```

  But subsequent builds revealed sandbox continued to block these outgoing
  connections:
  ```
    Sandbox: java(7421) deny(1) network-outbound remote:*:49669
    Sandbox: java(7637) deny(1) network-outbound remote:*:49710
  ```

  Seems the outgoing client port is randomized, so changed it to:
  ```
    (allow network-outbound (local ip))
  ```

  A more elegant solution is to default to IPv4 during build using:
  ```
    JAVA_TOOL_OPTIONS="-Djava.net.preferIPv4Stack=true"
  ```

  Which precludes need to modify sandboxProfile and downgrade to
  `relaxed` sandbox on darwin systems.

  Inspired by:
    https://github.com/NixOS/nixpkgs/commit/e1c6a14f9b09e7ce5276b24dd644eadfd3da05a9
    https://github.com/anthropics/sandbox-runtime/blob/bcad38810efcc2b7342bbc6ec26d15b7bbbabcfb/src/sandbox/macos-sandbox-utils.ts#L1098-L1115
---
 pkgs/tools/security/ghidra/build-extension.nix | 9 ++++++---
 pkgs/tools/security/ghidra/build.nix           | 7 +++++++
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ghidra/build-extension.nix b/pkgs/tools/security/ghidra/build-extension.nix
index 10eb63fe5a53..4dc279fef58a 100644
--- a/pkgs/tools/security/ghidra/build-extension.nix
+++ b/pkgs/tools/security/ghidra/build-extension.nix
@@ -34,6 +34,12 @@ let
         ...
       }@args:
       {
+        # Needed to run gradle on darwin
+        __darwinAllowLocalNetworking = true;
+        env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+          JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
+        };
+
         nativeBuildInputs = nativeBuildInputs ++ [
           unzip
           jdk
@@ -48,9 +54,6 @@ let
           ${args.preBuild or ""}
         '';
 
-        # Needed to run gradle on darwin
-        __darwinAllowLocalNetworking = true;
-
         gradleBuildTask = args.gradleBuildTask or "buildExtension";
         gradleFlags = args.gradleFlags or [ ] ++ [ "-PGHIDRA_INSTALL_DIR=${ghidra}/lib/ghidra" ];
 
diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index 9896dc354c2c..31d7762a15e2 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -127,6 +127,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  # fallback to ipv4 during build on darwin to ensure match with sandbox
+  # profile rule
+  #  https://github.com/anthropics/sandbox-runtime/blob/bcad38810efcc2b7342bbc6ec26d15b7bbbabcfb/src/sandbox/macos-sandbox-utils.ts#L1098-L1115
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
+  };
+
   mitmCache = gradle.fetchDeps {
     inherit pname;
     data = ./deps.json;
