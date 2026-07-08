From: "George Huebner" <ghuebner@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quartus-prime-lite: fix crash under Rosetta Linux emulation
Date: Wed, 08 Jul 2026 21:40:59 +0000
Message-ID: <539724.patch.53704efe2c51@nixpkgs.nixlore.dev>
In-Reply-To: <539724@nixpkgs.nixlore.dev>
References: <539724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539724/commits/53704efe2c51bf6e097592bc1830126a56ab610d
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quartus-prime-lite/quartus.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index 6cc137a2087d..72085ff607ee 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   unstick,
+  radare2,
   fetchurl,
   withQuesta ? true,
   supportedDevices ? [
@@ -81,7 +82,10 @@ stdenv.mkDerivation {
   inherit version;
   pname = "quartus-prime-lite-unwrapped";
 
-  nativeBuildInputs = [ unstick ];
+  nativeBuildInputs = [
+    unstick
+    radare2
+  ];
 
   buildCommand =
     let
@@ -120,6 +124,9 @@ stdenv.mkDerivation {
       # replace /proc pentium check with a true statement. this allows usage under emulation.
       substituteInPlace $out/quartus/adm/qenv.sh \
         --replace-fail 'grep sse /proc/cpuinfo > /dev/null 2>&1' ':'
+
+      # vendored copy of sqlite3 contains undocumented x87 instructions that rosetta does not support; patch them out with equivalent instructions
+      r2 -q -w -c '(patch; wx+ 0xdd; wx 0xd); .(patch) @@/ao ffreep' $out/quartus/linux64/libccl_sqlite3.so
     '';
 
   meta = {
