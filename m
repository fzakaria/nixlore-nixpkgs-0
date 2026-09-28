From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] tcl.tclRequiresCheckHook: refer to tclsh by absolute path
Date: Mon, 28 Sep 2026 12:53:22 +0000
Message-ID: <567863.patch.fee414494c00@nixpkgs.nixlore.dev>
In-Reply-To: <567863@nixpkgs.nixlore.dev>
References: <567863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567863/commits/fee414494c00769d62f1bc266848ddb7daa8aaa5
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, tcl has to be put in nativeBuildInputs or the hook fails.
---
 pkgs/development/interpreters/tcl/generic.nix                | 1 +
 pkgs/development/interpreters/tcl/tcl-requires-check-hook.sh | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 535ac2bd30d0..fcc9966ef069 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -225,6 +225,7 @@ stdenv.mkDerivation (finalAttrs: {
           name = "tcl-requires-check-hook";
           substitutions = {
             tcl_hook = ./tcl-requires-check-hook.tcl;
+            tclsh = lib.getExe finalAttrs.finalPackage;
           };
           meta = {
             inherit (finalAttrs.meta) maintainers platforms;
diff --git a/pkgs/development/interpreters/tcl/tcl-requires-check-hook.sh b/pkgs/development/interpreters/tcl/tcl-requires-check-hook.sh
index 6e3066d03b48..9600416c55dd 100644
--- a/pkgs/development/interpreters/tcl/tcl-requires-check-hook.sh
+++ b/pkgs/development/interpreters/tcl/tcl-requires-check-hook.sh
@@ -7,7 +7,7 @@ tclRequiresCheckPhase () {
     if [ -n "$tclRequiresCheck" ]; then
         export TCLLIBPATH="$out/lib $TCLLIBPATH" # Redundant if tcl-package-hook is also used
         # FIXME: For some reason the output gets swallowed unless we pipe it through cat‽
-        tclsh @tcl_hook@ 2>&1 | cat
+        @tclsh@ @tcl_hook@ 2>&1 | cat
     fi
 }
 
