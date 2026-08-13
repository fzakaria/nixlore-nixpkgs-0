From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] system-sendmail: write package tests
Date: Thu, 13 Aug 2026 01:08:30 +0000
Message-ID: <552078.patch.96f16359812d@nixpkgs.nixlore.dev>
In-Reply-To: <552078@nixpkgs.nixlore.dev>
References: <552078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552078/commits/96f16359812dee3d1326515230401f7201e47677
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system-sendmail/package.nix |  7 ++-
 pkgs/by-name/sy/system-sendmail/test.nix    | 50 +++++++++++++++++++++
 2 files changed, 55 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/sy/system-sendmail/test.nix

diff --git a/pkgs/by-name/sy/system-sendmail/package.nix b/pkgs/by-name/sy/system-sendmail/package.nix
index f381a140846d..497bfa589538 100644
--- a/pkgs/by-name/sy/system-sendmail/package.nix
+++ b/pkgs/by-name/sy/system-sendmail/package.nix
@@ -1,9 +1,10 @@
 {
   lib,
   stdenv,
+  callPackage,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "system-sendmail";
   version = lib.trivial.release;
 
@@ -26,6 +27,8 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.tests = callPackage ./test.nix { system-sendmail = finalAttrs.finalPackage; };
+
   meta = {
     description = ''
       A sendmail wrapper that calls the system sendmail. Do not install as system-wide sendmail!
@@ -35,4 +38,4 @@ stdenv.mkDerivation {
     mainProgram = "sendmail";
     maintainers = with lib.maintainers; [ h7x4 ];
   };
-}
+})
diff --git a/pkgs/by-name/sy/system-sendmail/test.nix b/pkgs/by-name/sy/system-sendmail/test.nix
new file mode 100644
index 000000000000..f5e1db23ff36
--- /dev/null
+++ b/pkgs/by-name/sy/system-sendmail/test.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  runCommand,
+  writeShellScriptBin,
+  system-sendmail,
+}:
+
+let
+  sendmail = lib.getExe system-sendmail;
+
+  fakeSendmail = writeShellScriptBin "sendmail" ''
+    echo "fake sendmail called with: $*"
+  '';
+in
+{
+  forwards-args =
+    runCommand "system-sendmail-test-forwards-args" { nativeBuildInputs = [ fakeSendmail ]; }
+      ''
+        actual="$('${sendmail}' -t -oi)"
+        expected="fake sendmail called with: -t -oi"
+
+        if [ "$actual" != "$expected" ]; then
+          echo "Expected: $expected"
+          echo "Actual:   $actual"
+          exit 1
+        fi
+
+        touch "$out"
+      '';
+
+  skips-self = runCommand "system-sendmail-test-skips-self" { } ''
+    set +e
+    output="$(PATH="${system-sendmail}/bin" '${sendmail}' -t 2>&1)"
+    status="$?"
+    set -e
+
+    if [ "$status" -eq 0 ]; then
+      echo "Expected system-sendmail to fail when no real sendmail is available"
+      echo "Output: $output"
+      exit 1
+    fi
+
+    if [ "$output" != "Unable to find system sendmail." ]; then
+      echo "Unexpected output: $output"
+      exit 1
+    fi
+
+    touch "$out"
+  '';
+}
