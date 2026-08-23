From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.typer: fix compat with click 8.4.0
Date: Sun, 23 Aug 2026 23:52:11 +0000
Message-ID: <555900.patch.8adca88e4c12@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/8adca88e4c123d27f22761b1c7806cf1ccaee170
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/fastapi/typer/discussions/1939
---
 pkgs/development/python-modules/typer/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index 7465b92890ea..beb77566a7ed 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -38,6 +38,8 @@ buildPythonPackage rec {
     for f in $(find tests -type f -print); do
       # replace `sys.executable -m coverage run` with `sys.executable`
       sed -z -i 's/"-m",\n\?\s*"coverage",\n\?\s*"run",//g' "$f"
+      # Click 8.4.0 changed the output format
+      sed -i -E 's/"No such option: ([^"]*)"/"No such option '"'"'\1'"'"'"/g' "$f"
     done
   '';
 
@@ -67,6 +69,11 @@ buildPythonPackage rec {
     # fails also on Linux
     "test_show_completion"
     "test_install_completion"
+    # Click 8.4.0 now provides typo suggestions, so disabling the pre-existing
+    # typer option doesn't actually disable typo suggestions.
+    # The click format is sufficiently similar to typer's that it causes this
+    # test to fail.
+    "test_typo_suggestion_disabled"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     "test_install_completion"
