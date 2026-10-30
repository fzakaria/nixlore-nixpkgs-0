From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n-m3u8dl-re: fix shaka-packager binary path
Date: Fri, 30 Oct 2026 10:27:40 +0000
Message-ID: <580912.patch.f95eb7effb1b@nixpkgs.nixlore.dev>
In-Reply-To: <580912@nixpkgs.nixlore.dev>
References: <580912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580912/commits/f95eb7effb1be9cabc3d4099442966e3d64af684
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- enable tests
- DecryptionBinaryPath needs to be handled properly
- use XDG state directory for default logs

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/n-/n-m3u8dl-re/fix-log-dir.patch | 19 ++++++++++++
 .../n-/n-m3u8dl-re/fix-shaka-packager.patch   | 31 +++++++++++++++++++
 pkgs/by-name/n-/n-m3u8dl-re/package.nix       |  6 ++++
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/n-/n-m3u8dl-re/fix-log-dir.patch
 create mode 100644 pkgs/by-name/n-/n-m3u8dl-re/fix-shaka-packager.patch

diff --git a/pkgs/by-name/n-/n-m3u8dl-re/fix-log-dir.patch b/pkgs/by-name/n-/n-m3u8dl-re/fix-log-dir.patch
new file mode 100644
index 000000000000..60f9f58ec5dd
--- /dev/null
+++ b/pkgs/by-name/n-/n-m3u8dl-re/fix-log-dir.patch
@@ -0,0 +1,19 @@
+diff --git a/src/N_m3u8DL-RE.Common/Log/Logger.cs b/src/N_m3u8DL-RE.Common/Log/Logger.cs
+index 30dfa1c..71202cf 100644
+--- a/src/N_m3u8DL-RE.Common/Log/Logger.cs
++++ b/src/N_m3u8DL-RE.Common/Log/Logger.cs
+@@ -33,7 +33,13 @@ public static partial class Logger
+ 
+         try
+         {
+-            var logDir = Path.GetDirectoryName(LogFilePath) ?? (Path.GetDirectoryName(Environment.ProcessPath) + "/Logs");
++            var logDir = Path.GetDirectoryName(LogFilePath);
++            if (string.IsNullOrEmpty(logDir))
++            {
++                logDir = OperatingSystem.IsWindows()
++                    ? Path.Combine(Path.GetDirectoryName(Environment.ProcessPath)!, "Logs")
++                    : Path.Combine(Environment.GetEnvironmentVariable("XDG_STATE_HOME") ?? Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.UserProfile), ".local", "state"), "N_m3u8DL-RE", "Logs");
++            }
+             if (!Directory.Exists(logDir))
+             {
+                 Directory.CreateDirectory(logDir);
diff --git a/pkgs/by-name/n-/n-m3u8dl-re/fix-shaka-packager.patch b/pkgs/by-name/n-/n-m3u8dl-re/fix-shaka-packager.patch
new file mode 100644
index 000000000000..39be8c53d078
--- /dev/null
+++ b/pkgs/by-name/n-/n-m3u8dl-re/fix-shaka-packager.patch
@@ -0,0 +1,31 @@
+diff --git a/src/N_m3u8DL-RE/Program.cs b/src/N_m3u8DL-RE/Program.cs
+index dc4b6b4..eed7c56 100644
+--- a/src/N_m3u8DL-RE/Program.cs
++++ b/src/N_m3u8DL-RE/Program.cs
+@@ -159,7 +159,7 @@ internal class Program
+             {
+                 case DecryptEngine.SHAKA_PACKAGER:
+                 {
+-                    var file = FindShakaPackager();
++                    var file = option.DecryptionBinaryPath ?? FindShakaPackager();
+                     if (file == null) throw new FileNotFoundException(ResString.shakaPackagerNotFound);
+                     option.DecryptionBinaryPath = file;
+                     Logger.Extra($"shaka-packager => {option.DecryptionBinaryPath}");
+@@ -167,7 +167,7 @@ internal class Program
+                 }
+                 case DecryptEngine.MP4DECRYPT:
+                 {
+-                    var file = GlobalUtil.FindExecutable("mp4decrypt");
++                    var file = option.DecryptionBinaryPath ?? GlobalUtil.FindExecutable("mp4decrypt");
+                     if (file == null) throw new FileNotFoundException(ResString.mp4decryptNotFound);
+                     option.DecryptionBinaryPath = file;
+                     Logger.Extra($"mp4decrypt => {option.DecryptionBinaryPath}");
+@@ -433,7 +433,7 @@ internal class Program
+ 
+     private static string? FindShakaPackager()
+     {
+-        var file = GlobalUtil.FindExecutable("shaka-packager");
++        var file = GlobalUtil.FindExecutable("shaka-packager") ?? GlobalUtil.FindExecutable("packager");
+         if (file != null) return file;
+ 
+         // 按照架构优先搜索同架构二进制
diff --git a/pkgs/by-name/n-/n-m3u8dl-re/package.nix b/pkgs/by-name/n-/n-m3u8dl-re/package.nix
index 1cc6c748aeeb..745f4e5e648c 100644
--- a/pkgs/by-name/n-/n-m3u8dl-re/package.nix
+++ b/pkgs/by-name/n-/n-m3u8dl-re/package.nix
@@ -17,6 +17,10 @@ buildDotnetModule (finalAttrs: {
   patches = [
     # error: PublishTrimmed is implied by native compilation and cannot be disabled
     ./publish-fix.patch
+    # logs directory is read-only, fallback to xdg state dir for logging
+    ./fix-log-dir.patch
+    # resolve shaka-packager executable path properly
+    ./fix-shaka-packager.patch
   ];
 
   # from openutau/default.nix
@@ -24,6 +28,8 @@ buildDotnetModule (finalAttrs: {
   # [...]/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.targets(248,5): error MSB4018: System.IO.IOException: The process cannot access the file '[...]/N_m3u8DL-RE.Common.deps.json' because it is being used by another process. [[...]/N_m3u8DL-RE.Common.csproj]
   enableParallelBuilding = false;
 
+  doCheck = true;
+
   projectFile = "src/N_m3u8DL-RE.sln";
   nugetDeps = ./deps.json;
 
