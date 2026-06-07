From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hadoop: 3.4.2 -> 3.4.3, add 3.5.0
Date: Sun, 07 Jun 2026 16:13:30 +0000
Message-ID: <529184.patch.9a6d28e59411@nixpkgs.nixlore.dev>
In-Reply-To: <529184@nixpkgs.nixlore.dev>
References: <529184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529184/commits/9a6d28e59411ccb2e8e0d65d8402d5fc279f6b65
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add hadoop_3_5 (3.5.0, the new upstream stable release) and point
hadoop/hadoop3 at it. Bump hadoop_3_4 to 3.4.3; the -lean tarball variant
was dropped upstream after 3.4.2, so the default tarball is used and aarch64
is unified onto the same version and JDK as x86_64 instead of being pinned to
3.4.0.

The shared builder now sets strictDeps = true (required for the new
hadoop_3_5 attribute, applied to all versions for consistency) and adds bash
to buildInputs so patchShebangs can rewrite the scripts' /usr/bin/env bash
shebangs (under strictDeps the host PATH no longer carries stdenv bash).

JDK runtimes are chosen by what passes nixosTests.hadoop* (which run a real
MapReduce job, not just daemon startup) rather than by upstream docs. 3.4 and
3.5 ship --add-opens flags for java.base, so reflective access (e.g. httpfs)
survives JPMS and they run past JDK 11; they cap at JDK 21 because JDK 24
removed the SecurityManager (JEP 486), which breaks Hadoop's Subject.doAs UGI
propagation and makes the MapReduce AM run as "nobody", so HDFS writes fail
with AccessControlException (daemons still start on JDK 25, so daemon-only
tests pass). 3.3 lacks the --add-opens flags and fails on JDK 17+ (httpfs hits
InaccessibleObjectException on ClassLoader.defineClass), so it stays on JDK 11;
2.10 stays on JDK 8.
---
 nixos/tests/all-tests.nix                     |  4 ++
 .../networking/cluster/hadoop/default.nix     | 57 ++++++++++++++-----
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 50 insertions(+), 14 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ad22f4294f87..89f08c9c8360 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -826,6 +826,10 @@ in
     inherit handleTestOn;
     package = pkgs.hadoop_3_3;
   };
+  hadoop_3_4 = import ./hadoop {
+    inherit handleTestOn;
+    package = pkgs.hadoop_3_4;
+  };
   haproxy = runTest ./haproxy.nix;
   harmonia = runTest ./harmonia.nix;
   harmonia-gc = runTest ./harmonia-gc.nix;
diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
index 0fbaa46d2364..553e9f0c9003 100644
--- a/pkgs/applications/networking/cluster/hadoop/default.nix
+++ b/pkgs/applications/networking/cluster/hadoop/default.nix
@@ -55,6 +55,8 @@ let
           ;
       };
       doCheck = true;
+      strictDeps = true;
+      __structuredAttrs = true;
 
       # Build the container executor binary from source
       # InstallPhase is not lazily evaluating containerExecutor for some reason
@@ -71,7 +73,10 @@ let
         makeWrapper
       ]
       ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
-      buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+      buildInputs = [
+        bash
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
         (lib.getLib stdenv.cc.cc)
         openssl
         protobuf
@@ -166,22 +171,31 @@ let
     });
 in
 {
-  # Different version of hadoop support different java runtime versions
-  # https://cwiki.apache.org/confluence/display/HADOOP/Hadoop+Java+Versions
-  hadoop_3_4 = common {
+  # Different versions of Hadoop support different Java runtime versions.
+  # Upstream guidance is conservative
+  # (https://cwiki.apache.org/confluence/display/HADOOP/Hadoop+Java+Versions);
+  # the JDKs below are the latest that actually pass nixosTests.hadoop*, which
+  # run a real MapReduce job rather than just starting daemons:
+  #   3.4+ -> JDK 21: they ship --add-opens flags for java.base, so reflective
+  #           access (e.g. httpfs) survives JPMS and they run past JDK 11. The
+  #           cap is JDK 21 because JDK 24 removed the SecurityManager (JEP 486),
+  #           which breaks Hadoop's Subject.doAs UGI propagation: the MapReduce
+  #           AM then runs as the OS container user "nobody" and HDFS writes fail
+  #           with AccessControlException. Daemons still start on JDK 25, so
+  #           daemon-only tests pass; the combined test (hadoop.nix) catches it.
+  #   3.3  -> JDK 11: no --add-opens; JDK 17+ fails (httpfs hits
+  #           InaccessibleObjectException on java.lang.ClassLoader.defineClass).
+  #   2.10 -> JDK 8.
+  hadoop_3_5 = common {
     pname = "hadoop";
     platformAttrs = rec {
       x86_64-linux = {
-        version = "3.4.2";
-        hash = "sha256-YySoP+EeUXiQQ2/G2AvIKVBu0lLL4kZXUrkSIJAN+4M=";
-        srcHash = "sha256-AkZjpHk57S3pYiZambxgRHR7PD51HSI4H1HHW9ICah4=";
-        variant = "lean";
+        version = "3.5.0";
+        hash = "sha256-grnCuJwskD3BBHsSl9pCrlvL9KPnNVlAwzfrWlFASFA=";
+        srcHash = "sha256-RTKKflqPspyoUD8z5fAmn4+7zogk7JEnQmqtbR2a8CM=";
       };
-      aarch64-linux = {
-        version = "3.4.0";
-        hash = "sha256-QWxzKtNyw/AzcHMv0v7kj91pw1HO7VAN9MHO84caFk8=";
-        srcHash = "sha256-viDF3LdRCZHqFycOYfN7nUQBPHiMCIjmu7jgIAaaK9E=";
-        jdk = jdk11_headless;
+      aarch64-linux = x86_64-linux // {
+        hash = "sha256-GjePuVxAeLpD4VfLWGzZKGieiSCi+wPUPwZ04x2LxbE=";
       };
       aarch64-darwin = aarch64-linux;
     };
@@ -189,6 +203,23 @@ in
     # TODO: Package and add Intel Storage Acceleration Library
     tests = nixosTests.hadoop;
   };
+  hadoop_3_4 = common {
+    pname = "hadoop";
+    platformAttrs = rec {
+      x86_64-linux = {
+        version = "3.4.3";
+        hash = "sha256-ymW2epza0ns6ocuBSWoxNt5XK6s+jyKJwqrell9oc1M=";
+        srcHash = "sha256-FHAOIOj+bgyTTJWyWDA9GTOW5yVBRYh0CtXvXe30aLQ=";
+      };
+      aarch64-linux = x86_64-linux // {
+        hash = "sha256-IpAWw399Hy2kPpcS4hI2ZwyMyjVG35npg+R9ioaGARg=";
+      };
+      aarch64-darwin = aarch64-linux;
+    };
+    jdk = jdk21_headless;
+    # TODO: Package and add Intel Storage Acceleration Library
+    tests = nixosTests.hadoop_3_4;
+  };
   hadoop_3_3 = common {
     pname = "hadoop";
     platformAttrs = rec {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8ee95daaf6e..bfdb46d3eb24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4314,11 +4314,12 @@ with pkgs;
   };
 
   inherit (callPackages ../applications/networking/cluster/hadoop { })
+    hadoop_3_5
     hadoop_3_4
     hadoop_3_3
     hadoop2
     ;
-  hadoop3 = hadoop_3_4;
+  hadoop3 = hadoop_3_5;
   hadoop = hadoop3;
 
   jacinda = haskell.lib.compose.justStaticExecutables haskellPackages.jacinda;
