From: "Dave Nicponski" <dave.nicponski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sleepwatcher: add new to nixpkgs at version 2.2.1
Date: Sun, 26 Oct 2025 15:48:10 +0000
Message-ID: <455914.patch.55e7d2f0136b@nixpkgs.nixlore.dev>
In-Reply-To: <455914@nixpkgs.nixlore.dev>
References: <455914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455914/commits/55e7d2f0136bc25bb9128108aa22326aaf641576
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/sleepwatcher/default.nix           | 50 +++++++++++++++++++
 pkgs/top-level/darwin-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/sleepwatcher/default.nix

diff --git a/pkgs/os-specific/darwin/sleepwatcher/default.nix b/pkgs/os-specific/darwin/sleepwatcher/default.nix
new file mode 100644
index 000000000000..34d963ce8fec
--- /dev/null
+++ b/pkgs/os-specific/darwin/sleepwatcher/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sleepwatcher";
+  version = "2.2.1";
+
+  src = fetchurl {
+    url = "https://www.bernhard-baehr.de/sleepwatcher_${version}.tgz";
+    sha256 = "0gk4x4x04wz7y0kp19p1jjcxhqqk9n29l4dw3wa72y0n09knbwab";
+  };
+
+  sourceRoot = "sleepwatcher_${version}/sources";
+
+  buildPhase = ''
+    # Modern build: x86_64 and arm64 only (skip obsolete i386)
+    if [ "$(uname -m)" = "arm64" ]; then
+      $CC -O3 -mmacosx-version-min=10.4 -arch arm64 -o sleepwatcher sleepwatcher.c -framework IOKit -framework CoreFoundation
+    else
+      $CC -O3 -mmacosx-version-min=10.4 -arch x86_64 -o sleepwatcher sleepwatcher.c -framework IOKit -framework CoreFoundation
+    fi
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/man/man8
+    install -m 0755 sleepwatcher $out/bin/sleepwatcher
+    install -m 0444 ../sleepwatcher.8 $out/share/man/man8/sleepwatcher.8
+  '';
+
+  meta = {
+    description = "Monitors sleep, wakeup and idleness of a Mac";
+    longDescription = ''
+      SleepWatcher is a command line tool (daemon) for macOS that monitors
+      sleep, wakeup and idleness of a Mac. It can be used to execute a Unix
+      command when the Mac or the display of the Mac goes to sleep mode or wakes
+      up, after a given time without user interaction or when the user resumes
+      activity after a break or when the power supply of a Mac notebook is attached
+      or detached. It also can send the Mac to sleep mode or retrieve the time since
+      last user activity.
+    '';
+    homepage = "https://www.bernhard-baehr.de/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ virusdave ];
+    platforms = lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 3375bc4f6186..859bca9ed427 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -121,6 +121,8 @@ makeScopeWithSplicing' {
 
         openwith = callPackage ../os-specific/darwin/openwith { };
 
+        sleepwatcher = callPackage ../os-specific/darwin/sleepwatcher { };
+
         trash = callPackage ../os-specific/darwin/trash { };
 
         inherit (self.file_cmds) xattr;
