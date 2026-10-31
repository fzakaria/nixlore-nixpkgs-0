From: "cybardev" <50134239+cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccache: fix darwin build
Date: Sat, 31 Oct 2026 05:43:39 +0000
Message-ID: <581275.patch.071435b1d693@nixpkgs.nixlore.dev>
In-Reply-To: <581275@nixpkgs.nixlore.dev>
References: <581275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581275/commits/071435b1d6931251217ada8355cd96c4aa891c09
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccache/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
index 685a90b11e97..9f1566d9884f 100644
--- a/pkgs/by-name/cc/ccache/package.nix
+++ b/pkgs/by-name/cc/ccache/package.nix
@@ -93,10 +93,10 @@ stdenv.mkDerivation (finalAttrs: {
     # bashInteractive, but not bash.
     bashInteractive
     ctestCheckHook
-    elfutils # eu-elfcmp
     versionCheckHook
     writableTmpDirAsHomeHook
   ]
+  ++ lib.optional stdenv.hostPlatform.isLinux elfutils # eu-elfcmp
   ++ lib.optional stdenv.hostPlatform.isDarwin xcodebuild;
 
   checkInputs = [
@@ -108,7 +108,13 @@ stdenv.mkDerivation (finalAttrs: {
   # reproducibility
   preCheck = ''
     export NIX_ENFORCE_NO_NATIVE=0
-  '';
+  ''
+  +
+    # Darwin wrapper flags trigger warnings, which the test suite
+    # treats as errors. Silence these warnings.
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      export NIX_CFLAGS_COMPILE="''${NIX_CFLAGS_COMPILE:-} -Wno-unused-command-line-argument"
+    '';
 
   disabledTests = [
     "test.fileclone" # flaky on hydra, also seems to fail on zfs
