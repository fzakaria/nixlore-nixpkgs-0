From: "Julien Langlois" <yourstruly@julienlanglois.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl: fix cross-compilation
Date: Tue, 15 Sep 2026 18:19:35 +0000
Message-ID: <563653.patch.80720ac0aaa6@nixpkgs.nixlore.dev>
In-Reply-To: <563653@nixpkgs.nixlore.dev>
References: <563653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563653/commits/80720ac0aaa6c33fc3cbd3f45bdf86840df02261
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/generic.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index f5d3e863361d..e5893bebc76a 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -41,7 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/usr/local/etc/zoneinfo" ""
   ''
   + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
-    substituteInPlace unix/configure unix/configure.in \
+    substituteInPlace unix/configure unix/configure.${
+      if lib.versionAtLeast version "9.0" then "ac" else "in"
+    } \
       --replace-fail '`uname -s`' '${stdenv.hostPlatform.uname.system}'
   ''
   # A shared Cygwin build tries to configure the windows build system
