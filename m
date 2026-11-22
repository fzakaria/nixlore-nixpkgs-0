From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: switch to replace-fail
Date: Sun, 22 Nov 2026 18:05:40 +0000
Message-ID: <591802.patch.aeba24e563e1@nixpkgs.nixlore.dev>
In-Reply-To: <591802@nixpkgs.nixlore.dev>
References: <591802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591802/commits/aeba24e563e14e8fbf7c3c776ed241f3e568599b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/common.nix   | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 0caa4514e0a0..84634225009f 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -980,11 +980,11 @@ let
       + ''
         # Workaround/fix for https://bugs.chromium.org/p/chromium/issues/detail?id=1313361:
         substituteInPlace BUILD.gn \
-          --replace '"//infra/orchestrator:orchestrator_all",' ""
+          --replace-fail '"//infra/orchestrator:orchestrator_all",' ""
         # Disable build flags that require LLVM 15:
         substituteInPlace build/config/compiler/BUILD.gn \
-          --replace '"-Xclang",' "" \
-          --replace '"-no-opaque-pointers",' ""
+          --replace-fail '"-Xclang",' "" \
+          --replace-fail '"-no-opaque-pointers",' ""
         # remove unused third-party
         for lib in ${toString gnSystemLibraries}; do
           if [ -d "third_party/$lib" ]; then
@@ -999,11 +999,11 @@ let
 
         if [[ -e native_client/SConstruct ]]; then
           # Required for patchShebangs (unsupported interpreter directive, basename: invalid option -- '*', etc.):
-          substituteInPlace native_client/SConstruct --replace "#! -*- python -*-" ""
+          substituteInPlace native_client/SConstruct --replace-fail "#! -*- python -*-" ""
         fi
         if [ -e third_party/harfbuzz-ng/src/src/update-unicode-tables.make ]; then
           substituteInPlace third_party/harfbuzz-ng/src/src/update-unicode-tables.make \
-            --replace "/usr/bin/env -S make -f" "/usr/bin/make -f"
+            --replace-fail "/usr/bin/env -S make -f" "/usr/bin/make -f"
         fi
         if [ -e third_party/webgpu-cts/src/tools/run_deno ]; then
           chmod -x third_party/webgpu-cts/src/tools/run_deno
@@ -1014,18 +1014,18 @@ let
 
         # We want to be able to specify where the sandbox is via CHROME_DEVEL_SANDBOX
         substituteInPlace sandbox/linux/suid/client/setuid_sandbox_host.cc \
-          --replace \
+          --replace-fail \
             'return sandbox_binary;' \
             'return base::FilePath(GetDevelSandboxPath());'
 
         substituteInPlace services/audio/audio_sandbox_hook_linux.cc \
-          --replace \
+          --replace-fail \
             '/usr/share/alsa/' \
             '${alsa-lib}/share/alsa/' \
-          --replace \
+          --replace-fail \
             '/usr/lib/x86_64-linux-gnu/gconv/' \
             '${glibc}/lib/gconv/' \
-          --replace \
+          --replace-fail \
             '/usr/share/locale/' \
             '${glibc}/share/locale/'
 
@@ -1116,7 +1116,7 @@ let
         lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform && stdenv.hostPlatform.isAarch64)
           ''
             substituteInPlace build/toolchain/linux/BUILD.gn \
-              --replace 'toolprefix = "aarch64-linux-gnu-"' 'toolprefix = ""'
+              --replace-fail 'toolprefix = "aarch64-linux-gnu-"' 'toolprefix = ""'
           ''
       + lib.optionalString ungoogled ''
         ${ungoogler}/utils/patches.py . ${ungoogler}/patches
