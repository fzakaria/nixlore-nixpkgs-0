From: "Zhengyi Fu" <i@fuzy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] josh: 26.05.08 -> 26.08.28
Date: Sun, 06 Dec 2026 17:29:23 +0000
Message-ID: <598381.patch.9ba26ba43aa7@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/9ba26ba43aa7772bee0340d21a5a9b181b364c65
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/josh/package.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/jo/josh/package.nix b/pkgs/by-name/jo/josh/package.nix
index cb0acd896dba..26d14edc877a 100644
--- a/pkgs/by-name/jo/josh/package.nix
+++ b/pkgs/by-name/jo/josh/package.nix
@@ -7,10 +7,12 @@
   pkg-config,
   makeWrapper,
   git,
+  aws-lc,
+  cacert,
 }:
 
 let
-  version = "26.05.08";
+  version = "26.08.28";
 in
 
 rustPlatform.buildRustPackage {
@@ -21,10 +23,10 @@ rustPlatform.buildRustPackage {
     owner = "josh-project";
     repo = "josh";
     rev = "r${version}";
-    hash = "sha256-rG5ZkEH8ZL8t0sDnBnNPtVtaR1I8BoulXlFh0HCpMsw=";
+    hash = "sha256-9n4SO275NK3ioQVOW+mhTLr9UXnjsmqxjYV2trmlOp4=";
   };
 
-  cargoHash = "sha256-/hMn80jHDF9gh+K8IOV5zXllzJkCdcmvI/NmbKFd/uM=";
+  cargoHash = "sha256-rUL7GJmHTmOGAybSSoWFPeulDds/9GgYoEDg3nJ5O48=";
 
   nativeBuildInputs = [
     pkg-config
@@ -34,14 +36,22 @@ rustPlatform.buildRustPackage {
   buildInputs = [
     libgit2
     openssl
+    aws-lc
+  ];
+
+  nativeCheckInputs = [
+    cacert
+    git
   ];
 
   cargoBuildFlags = [ "--workspace" ];
-  # josh-proxy's inline tests need to interact with a specific test environment
+  # hyperlink_is_plain_text_when_not_a_tty assumes stderr is not a tty, which
+  # does not hold during a nix build (the builder's stderr is a tty).
   cargoTestFlags = [
     "--workspace"
-    "--exclude"
-    "josh-proxy"
+    "--"
+    "--skip"
+    "hyperlink_is_plain_text_when_not_a_tty"
   ];
 
   # used to teach josh itself about its version number
