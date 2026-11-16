From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] dyalog: add installCheckPhase
Date: Mon, 16 Nov 2026 13:01:18 +0000
Message-ID: <589001.patch.cd31ddb93738@nixpkgs.nixlore.dev>
In-Reply-To: <589001@nixpkgs.nixlore.dev>
References: <589001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589001/commits/cd31ddb937388e9482a93006b4ca5e8a0ea634be
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conga, SQAPL and the .NET bridge are loaded at runtime, so a renamed
library or an incompatible .NET only shows up when they are used. Run a
small script against each enabled component.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/dy/dyalog/package.nix | 34 ++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
index 2550ea886b89..d0f072667477 100644
--- a/pkgs/by-name/dy/dyalog/package.nix
+++ b/pkgs/by-name/dy/dyalog/package.nix
@@ -186,6 +186,40 @@ stdenv.mkDerivation (finalAttrs: {
     patchelf ${dyalogHome}/libcef.so --add-needed libudev.so --add-needed libGL.so
   '';
 
+  # Conga, SQAPL and .NET are loaded at runtime, so autoPatchelfHook cannot notice when they break
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    export HOME=$(mktemp -d)
+
+    # usage: check EXPECTED APL-LINE...
+    check() {
+      local expected=$1
+      shift
+      printf '%s\n' "$@" > check.apls
+      # dyalog -script terminates output lines with \r
+      local output=$($out/bin/dyalogscript check.apls | tr '\r' '\n')
+      if [[ "$output" != "$expected" ]]; then
+        echo "dyalogscript check failed for: $*"
+        echo "expected '$expected', got '$output'"
+        exit 1
+      fi
+    }
+
+    check 55 '⎕←+/⍳10'
+    check 0 "'DRC'⎕CY'conga'" "⎕←⊃DRC.Init'''"
+  ''
+  + lib.optionalString dotnetSupport ''
+    check 1 "⎕USING←'System'" '⎕←2000<DateTime.Now.Year'
+  ''
+  + lib.optionalString sqaplSupport ''
+    check 0 "'SQA'⎕CY'sqapl'" "⎕←⊃SQA.Init'''"
+  ''
+  + ''
+    runHook postInstallCheck
+  '';
+
   meta = {
     changelog = "https://dyalog.com/dyalog/dyalog-versions/${
       lib.replaceStrings [ "." ] [ "" ] finalAttrs.shortVersion
