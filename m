From: "Varun Narravula" <varun@snare.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/26] zig: use vendored dependencies when available in build hooks
Date: Sat, 30 Aug 2025 06:09:40 +0000
Message-ID: <438523.patch.e172a2a4cf2e@nixpkgs.nixlore.dev>
In-Reply-To: <438523@nixpkgs.nixlore.dev>
References: <438523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438523/commits/e172a2a4cf2eed661a22fbc83501eef81226b3be
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/setup-hook.sh | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
index 9be840e45308..cb130fe4e7a0 100644
--- a/pkgs/development/compilers/zig/setup-hook.sh
+++ b/pkgs/development/compilers/zig/setup-hook.sh
@@ -34,6 +34,11 @@ function zigBuildPhase {
       zigDefaultCpuFlag zigDefaultOptimizeFlag
   fi
 
+  if [[ -n ${zigDeps-} ]]; then
+    # TODO: use concatTo
+    flagsArray+=("--system" "$zigDeps")
+  fi
+
   echoCmd 'zig build flags' "${flagsArray[@]}"
   TERM=dumb zig build "${flagsArray[@]}" --verbose
 
@@ -61,6 +66,11 @@ function zigCheckPhase {
       zigDefaultCpuFlag zigDefaultOptimizeFlag
   fi
 
+  if [[ -n ${zigDeps-} ]]; then
+    # TODO: use concatTo
+    flagsArray+=("--system" "$zigDeps")
+  fi
+
   echoCmd 'zig check flags' "${flagsArray[@]}"
   TERM=dumb zig build test "${flagsArray[@]}" --verbose
 
@@ -95,6 +105,11 @@ function zigInstallPhase {
     flagsArray+=("${prefixKey:---prefix}" "$prefix")
   fi
 
+  if [[ -n ${zigDeps-} ]]; then
+    # TODO: use concatTo
+    flagsArray+=("--system" "$zigDeps")
+  fi
+
   echoCmd 'zig install flags' "${flagsArray[@]}"
   TERM=dumb zig build install "${flagsArray[@]}" --verbose
 
