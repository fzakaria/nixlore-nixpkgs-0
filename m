From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ccache: 4.14.1 -> 4.14.2
Date: Tue, 20 Oct 2026 00:56:22 +0000
Message-ID: <576177.patch.ea6a0610bbb6@nixpkgs.nixlore.dev>
In-Reply-To: <576177@nixpkgs.nixlore.dev>
References: <576177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576177/commits/ea6a0610bbb600ffd62b29dd8b60cf5c315095ef
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccache/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
index 7ad5402cb553..f1d8af0626d3 100644
--- a/pkgs/by-name/cc/ccache/package.nix
+++ b/pkgs/by-name/cc/ccache/package.nix
@@ -12,17 +12,18 @@
   xxhash,
   zstd,
   bashInteractive,
-  doctest,
-  xcodebuild,
-  makeWrapper,
   ctestCheckHook,
+  elfutils,
   writableTmpDirAsHomeHook,
+  xcodebuild,
+  doctest,
+  makeWrapper,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ccache";
-  version = "4.14.1";
+  version = "4.14.2";
 
   src = fetchFromGitHub {
     owner = "ccache";
@@ -41,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
         exit 1
       fi
     '';
-    hash = "sha256-Di37jkZ8w0/FOFxFbUUT34HjOoPxUxwoqPJWeVds1Vo=";
+    hash = "sha256-DGanom9sfn/UoBJAlvyViusZyc+7c9v0UKwIr8IvYrk=";
   };
 
   outputs = [
@@ -90,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     # bashInteractive, but not bash.
     bashInteractive
     ctestCheckHook
+    elfutils # eu-elfcmp
     writableTmpDirAsHomeHook
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin xcodebuild;
@@ -98,6 +100,13 @@ stdenv.mkDerivation (finalAttrs: {
     doctest
   ];
 
+  # Some tests require running $CC -march=native
+  # Test artifacts aren't installed to $out, so this shouldn't affect
+  # reproducibility
+  preCheck = ''
+    export NIX_ENFORCE_NO_NATIVE=0
+  '';
+
   disabledTests = [
     "test.fileclone" # flaky on hydra, also seems to fail on zfs
     "test.trim_dir" # flaky on hydra (possibly filesystem-specific?)
