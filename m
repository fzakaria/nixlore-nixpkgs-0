From: "Dave Nicponski" <dave.nicponski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sleepwatcher: init at 2.2.1
Date: Thu, 13 Nov 2025 17:33:49 +0000
Message-ID: <461312.patch.702847bff634@nixpkgs.nixlore.dev>
In-Reply-To: <461312@nixpkgs.nixlore.dev>
References: <461312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461312/commits/702847bff6347e5a807cce770934b790ca0b7284
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c582770baaae537be727b63378ae25e9ce2a5e63)
---
 pkgs/by-name/sl/sleepwatcher/package.nix | 58 ++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/sl/sleepwatcher/package.nix

diff --git a/pkgs/by-name/sl/sleepwatcher/package.nix b/pkgs/by-name/sl/sleepwatcher/package.nix
new file mode 100644
index 000000000000..b65116a04406
--- /dev/null
+++ b/pkgs/by-name/sl/sleepwatcher/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sleepwatcher";
+  version = "2.2.1";
+
+  src = fetchurl {
+    url = "https://www.bernhard-baehr.de/sleepwatcher_${finalAttrs.version}.tgz";
+    sha256 = "0gk4x4x04wz7y0kp19p1jjcxhqqk9n29l4dw3wa72y0n09knbwab";
+  };
+
+  sourceRoot = "sleepwatcher_${finalAttrs.version}/sources";
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Build for modern architectures only (skip obsolete i386)
+    $CC -O3 \
+      -arch ${if stdenv.hostPlatform.isAarch64 then "arm64" else "x86_64"} \
+      -o sleepwatcher sleepwatcher.c \
+      -framework IOKit -framework CoreFoundation
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/share/man/man8
+    install -m 0755 sleepwatcher $out/bin/sleepwatcher
+    install -m 0444 ../sleepwatcher.8 $out/share/man/man8/sleepwatcher.8
+
+    runHook postInstall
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
+    license = lib.licenses.gpl3Only;
+    mainProgram = "sleepwatcher";
+    maintainers = with lib.maintainers; [ virusdave ];
+    platforms = lib.platforms.darwin;
+  };
+})
