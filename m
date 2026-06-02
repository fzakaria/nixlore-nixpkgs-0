From: =?utf-8?q?Jos=C3=A9_Albornoz?= <jojo@eljojo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komodo: fix core build by raising recursion_limit
Date: Tue, 02 Jun 2026 04:53:50 +0000
Message-ID: <526977.patch.601adce498f4@nixpkgs.nixlore.dev>
In-Reply-To: <526977@nixpkgs.nixlore.dev>
References: <526977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526977/commits/601adce498f4152842f691e4d921b14ddee60805
X-GitHub-Login: eljojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustc 1.95 computes the listener router's async block layout deeply enough
that komodo_core overflows the default recursion_limit (128):

  error: queries overflow the depth limit!
    = note: query depth increased by 130 when computing layout of
      `{async block@bin/core/src/listener/router.rs}`

Add a patch raising recursion_limit to 512 on the core crate so the binary
compiles again.
---
 pkgs/by-name/ko/komodo/core-recursion-limit.patch | 7 +++++++
 pkgs/by-name/ko/komodo/package.nix                | 4 ++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/ko/komodo/core-recursion-limit.patch

diff --git a/pkgs/by-name/ko/komodo/core-recursion-limit.patch b/pkgs/by-name/ko/komodo/core-recursion-limit.patch
new file mode 100644
index 000000000000..0404253b9e9c
--- /dev/null
+++ b/pkgs/by-name/ko/komodo/core-recursion-limit.patch
@@ -0,0 +1,7 @@
+--- a/bin/core/src/main.rs
++++ b/bin/core/src/main.rs
+@@ -1,2 +1,4 @@
++#![recursion_limit = "512"]
++
+ #[macro_use]
+ extern crate tracing;
diff --git a/pkgs/by-name/ko/komodo/package.nix b/pkgs/by-name/ko/komodo/package.nix
index 19a21ebc968f..8668f2783257 100644
--- a/pkgs/by-name/ko/komodo/package.nix
+++ b/pkgs/by-name/ko/komodo/package.nix
@@ -20,6 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Temporary fix to get build to pass until https://github.com/moghtech/komodo/pull/1122
   patches = [
     ./rustc-1_9_2-fixes.patch
+    # rustc 1.95 computes the listener router's async block layout deeply enough
+    # that komodo_core overflows the default recursion_limit (128). Raise it on
+    # the `core` crate so the binary compiles.
+    ./core-recursion-limit.patch
   ];
 
   cargoHash = "sha256-jf/Jp28g3inGn5jQp3cACdhl//tbXTMc1vP1K3g/CyQ=";
