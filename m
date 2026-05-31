From: "Cameron Brown" <me@cbrxyz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3: 4.24 -> 4.25.1
Date: Sun, 31 May 2026 15:24:41 +0000
Message-ID: <526392.patch.f42c7fa7e605@nixpkgs.nixlore.dev>
In-Reply-To: <526392@nixpkgs.nixlore.dev>
References: <526392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526392/commits/f42c7fa7e6050f0a1abfc14218ec41fd67dd6714
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/i3/i3/package.nix b/pkgs/by-name/i3/i3/package.nix
index 7a2432747630..dab8b208f809 100644
--- a/pkgs/by-name/i3/i3/package.nix
+++ b/pkgs/by-name/i3/i3/package.nix
@@ -39,13 +39,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "i3";
-  version = "4.24";
+  version = "4.25.1";
 
   src = fetchFromGitHub {
     owner = "i3";
     repo = "i3";
     tag = finalAttrs.version;
-    hash = "sha256-2tuhfB/SMN+osCBfZtw/yDPhNNEhBH4Qo6dexpqVWYk=";
+    hash = "sha256-gXm0jzRAHXnjEfmUtlB+Pr/ZNNuZVRk6KWBCxRNDneU=";
   };
 
   nativeBuildInputs = [
@@ -91,13 +91,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs .
-
-    # This testcase generates a Perl executable file with a shebang, and
-    # patchShebangs can't replace a shebang in the middle of a file.
-    if [ -f testcases/t/318-i3-dmenu-desktop.t ]; then
-      substituteInPlace testcases/t/318-i3-dmenu-desktop.t \
-        --replace-fail "#!/usr/bin/env perl" "#!${lib.getExe perl}"
-    fi
   '';
 
   # xvfb-run is available only on Linux
