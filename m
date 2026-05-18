From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-runner: 2.333.1 -> 2.334.0
Date: Mon, 18 May 2026 15:44:57 +0000
Message-ID: <521624.patch.17fdbb175918@nixpkgs.nixlore.dev>
In-Reply-To: <521624@nixpkgs.nixlore.dev>
References: <521624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521624/commits/17fdbb1759182b24d77d90fa769b754c996454e4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/actions/runner/releases/tag/v2.334.0
(cherry picked from commit 33148548e2d15fbe285ff9de613721dcf423c915)
---
 pkgs/by-name/gi/github-runner/deps.json   | 96 ++++++++++++++++++-----
 pkgs/by-name/gi/github-runner/package.nix | 12 ++-
 2 files changed, 88 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/gi/github-runner/deps.json b/pkgs/by-name/gi/github-runner/deps.json
index 2a267236fb96..d6dac8df3eaf 100644
--- a/pkgs/by-name/gi/github-runner/deps.json
+++ b/pkgs/by-name/gi/github-runner/deps.json
@@ -24,6 +24,11 @@
     "version": "6.0.0",
     "hash": "sha256-lNL5C4W7/p8homWooO/3ZKDZQ2M0FUTDixJwqWBPVbo="
   },
+  {
+    "pname": "Microsoft.AspNetCore.WebUtilities",
+    "version": "8.0.25",
+    "hash": "sha256-jECs5Bnog26hhNXElS69wFzMkaVf9D6AwWrH6+qbfqI="
+  },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
     "version": "8.0.0",
@@ -31,14 +36,39 @@
   },
   {
     "pname": "Microsoft.Bcl.Cryptography",
-    "version": "10.0.2",
-    "hash": "sha256-+OYtcWsd1qZcEXadYeA4t6+pyADg1APQCxpKUtP002M="
+    "version": "10.0.6",
+    "hash": "sha256-6VaDedxTljDNE+a4ao4xSG3rzZ6lbmCShtgMgHe9aH4="
   },
   {
     "pname": "Microsoft.CodeCoverage",
     "version": "17.14.1",
     "hash": "sha256-f8QytG8GvRoP47rO2KEmnDLxIpyesaq26TFjDdW40Gs="
   },
+  {
+    "pname": "Microsoft.DevTunnels.Connections",
+    "version": "1.3.39",
+    "hash": "sha256-aJBUNv1n7b64EBrAa04+Gw1MLYC315xANCRdK3RnWlA="
+  },
+  {
+    "pname": "Microsoft.DevTunnels.Contracts",
+    "version": "1.3.39",
+    "hash": "sha256-lREgEhQhgQJyLoMYS/N5w+i6iX0s3Ppnl0T71KhG2u8="
+  },
+  {
+    "pname": "Microsoft.DevTunnels.Management",
+    "version": "1.3.39",
+    "hash": "sha256-twyduZ89fY69k5onUihezBwdiu3BxdOMBLIXq4aQvY0="
+  },
+  {
+    "pname": "Microsoft.DevTunnels.Ssh",
+    "version": "3.12.24",
+    "hash": "sha256-+GFTJiVQ5NZy3HeCiFIm4DggKAKPlEb90P/ZBB/rRxc="
+  },
+  {
+    "pname": "Microsoft.DevTunnels.Ssh.Tcp",
+    "version": "3.12.24",
+    "hash": "sha256-NCNAGmQ9ugp5ezJ8adujvP0HRtYkIn4Ly0AWq2nDH9M="
+  },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
     "version": "8.0.2",
@@ -49,6 +79,16 @@
     "version": "8.0.3",
     "hash": "sha256-5MSY1aEwUbRXehSPHYw0cBZyFcUH4jkgabddxhMiu3Q="
   },
+  {
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "8.0.0",
+    "hash": "sha256-FU8qj3DR8bDdc1c+WeGZx/PCZeqqndweZM9epcpXjSo="
+  },
+  {
+    "pname": "Microsoft.Net.Http.Headers",
+    "version": "8.0.25",
+    "hash": "sha256-nNRfKgfqUQTQHTV+rahK/Uo21XiGW1pTs5J6AYg3RrQ="
+  },
   {
     "pname": "Microsoft.NET.Test.Sdk",
     "version": "17.14.1",
@@ -119,6 +159,11 @@
     "version": "17.14.1",
     "hash": "sha256-1cxHWcvHRD7orQ3EEEPPxVGEkTpxom1/zoICC9SInJs="
   },
+  {
+    "pname": "Microsoft.VisualStudio.Validation",
+    "version": "17.13.22",
+    "hash": "sha256-ArINoBy7Q8bTCVPM9/y8MH0pe8TkhaYrH9PjrZijnY0="
+  },
   {
     "pname": "Microsoft.Win32.Primitives",
     "version": "4.0.1-rc2-24027",
@@ -486,13 +531,18 @@
   },
   {
     "pname": "System.Diagnostics.EventLog",
-    "version": "6.0.0",
-    "hash": "sha256-zUXIQtAFKbiUMKCrXzO4mOTD5EUphZzghBYKXprowSM="
+    "version": "10.0.3",
+    "hash": "sha256-yT3XjTyXEsmn4ptBShNAPUpKIvCEj0H9Gopd5H6MkrQ="
   },
   {
     "pname": "System.Diagnostics.EventLog",
-    "version": "8.0.1",
-    "hash": "sha256-zvqd72pwgcGoa1nH3ZT1C0mP9k53vFLJ69r5MCQ1saA="
+    "version": "10.0.6",
+    "hash": "sha256-MpXUz1TiiFkD1ngApC7HKqW+i37zi5V2ApOmqZwDqiI="
+  },
+  {
+    "pname": "System.Diagnostics.EventLog",
+    "version": "6.0.0",
+    "hash": "sha256-zUXIQtAFKbiUMKCrXzO4mOTD5EUphZzghBYKXprowSM="
   },
   {
     "pname": "System.Diagnostics.Tools",
@@ -511,8 +561,8 @@
   },
   {
     "pname": "System.Formats.Asn1",
-    "version": "10.0.2",
-    "hash": "sha256-PY875Po9vWaGTNbyZaxo9AbKFc8pg1eKf9akGQnJ5cc="
+    "version": "10.0.6",
+    "hash": "sha256-h5f9iYBUHgG9kOV7jlVQ8HqBQ0DQJt+wy3R/FbB1kaQ="
   },
   {
     "pname": "System.Globalization",
@@ -589,6 +639,11 @@
     "version": "10.0.1",
     "hash": "sha256-k8EHcxnLitXo0CxoDZAxFmUlJJdKZVsZJ2+9zDMYB94="
   },
+  {
+    "pname": "System.IO.Pipelines",
+    "version": "8.0.0",
+    "hash": "sha256-LdpB1s4vQzsOODaxiKstLks57X9DTD5D6cPx8DE1wwE="
+  },
   {
     "pname": "System.Linq",
     "version": "4.1.0-rc2-24027",
@@ -801,8 +856,8 @@
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "10.0.2",
-    "hash": "sha256-B33jrdvy1mvc8CnZJvnGp438K8wBI/d9x2IGxijefuU="
+    "version": "10.0.6",
+    "hash": "sha256-7T34t/DoxxMWUGRPSnLV1l5ScAxcDnK9iYKstRvLJuA="
   },
   {
     "pname": "System.Security.Cryptography.Primitives",
@@ -811,8 +866,8 @@
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "8.0.0",
-    "hash": "sha256-fb0pa9sQxN+mr0vnXg1Igbx49CaOqS+GDkTfWNboUvs="
+    "version": "10.0.3",
+    "hash": "sha256-JF/WTKv00v/C4ml4g/VL3j4JMPpZa1HBmVMvUnphHr4="
   },
   {
     "pname": "System.Security.Cryptography.X509Certificates",
@@ -836,8 +891,13 @@
   },
   {
     "pname": "System.ServiceProcess.ServiceController",
-    "version": "8.0.1",
-    "hash": "sha256-2cXTzNOyXqJinFPzdVJ9Gu6qrFtycfivu7RHDzBJic8="
+    "version": "10.0.3",
+    "hash": "sha256-3QQOhe001OZv58OeH51TfQ2Kch9T0SnhjyKSRioGj84="
+  },
+  {
+    "pname": "System.ServiceProcess.ServiceController",
+    "version": "10.0.6",
+    "hash": "sha256-Lvkb2mzQT/tcJ2yxkQDmKKFpEyaUbQ75qU51FwD1dzY="
   },
   {
     "pname": "System.Text.Encoding",
@@ -851,8 +911,8 @@
   },
   {
     "pname": "System.Text.Encoding.CodePages",
-    "version": "8.0.0",
-    "hash": "sha256-fjCLQc1PRW0Ix5IZldg0XKv+J1DqPSfu9pjMyNBp7dE="
+    "version": "10.0.3",
+    "hash": "sha256-tDbCCtsmw1O8G9QvH2wyJtF7txxt6lpBy35w5rVZ800="
   },
   {
     "pname": "System.Text.Encoding.Extensions",
@@ -881,8 +941,8 @@
   },
   {
     "pname": "System.Threading.Channels",
-    "version": "8.0.0",
-    "hash": "sha256-c5TYoLNXDLroLIPnlfyMHk7nZ70QAckc/c7V199YChg="
+    "version": "10.0.3",
+    "hash": "sha256-JuimR9Phq1bx34EQzFxWINDyANQV8ZCP2zN2cBydGVI="
   },
   {
     "pname": "System.Threading.Tasks",
diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index 2d942c3416da..704e37369844 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -35,13 +35,13 @@ assert builtins.all (
 
 buildDotnetModule (finalAttrs: {
   pname = "github-runner";
-  version = "2.333.1";
+  version = "2.334.0";
 
   src = fetchFromGitHub {
     owner = "actions";
     repo = "runner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5hSnveIebRQhvIHZc8sN9/8e9W1rlfITIB2uNMsQM6k=";
+    hash = "sha256-KSfzWwIf8Vpc8H0XM1tIqdZhdY/noZCeYLBvdWjqmLA=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse --short HEAD > $out/.git-revision
@@ -182,13 +182,21 @@ buildDotnetModule (finalAttrs: {
     "TestSelfUpdateAsync_ValidateHash"
     "TestSelfUpdateAsync"
   ]
+  # Includes an `ActionDownloadInfo` that fails with sandboxed networking
   ++ map (x: "GitHub.Runner.Common.Tests.Worker.ActionManagerL0.PrepareActions_${x}") [
+    "BatchesResolutionAcrossCompositeActions"
     "CompositeActionWithActionfile_CompositeContainerNested"
     "CompositeActionWithActionfile_CompositePrestepNested"
     "CompositeActionWithActionfile_MaxLimit"
     "CompositeActionWithActionfile_Node"
+    "DeduplicatesResolutionAcrossDepthLevels"
     "DownloadActionFromGraph"
+    "DownloadsNextLevelActionsBeforeRecursing"
+    "MultipleTopLevelActions_BatchesResolution"
+    "NestedCompositeContainers_BatchedResolution"
     "NotPullOrBuildImagesMultipleTimes"
+    "ParallelDownloadsAtSameDepth"
+    "ParallelDownloads_MultipleUniqueActions"
     "RepositoryActionWithActionYamlFile_DockerHubImage"
     "RepositoryActionWithActionfileAndDockerfile"
     "RepositoryActionWithActionfile_DockerHubImage"
