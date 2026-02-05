From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] openvswitch: restore argument completion test
Date: Thu, 05 Feb 2026 16:51:37 +0000
Message-ID: <487343.patch.fd2d89a7f622@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/fd2d89a7f622ecbe4f5382cdc75421af43e1a806
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvswitch/package.nix              |  7 ++-----
 .../patches/disable-bash-arg-completion-test.patch   | 12 ------------
 2 files changed, 2 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/by-name/op/openvswitch/patches/disable-bash-arg-completion-test.patch

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index 85541ae0868f..0cf56e84bd81 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -6,6 +6,7 @@
 
   autoconf,
   automake,
+  bashInteractive,
   dpdk,
   fetchFromGitHub,
   installShellFiles,
@@ -48,11 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     "tools"
   ];
 
-  patches = [
-    # 8: vsctl-bashcomp - argument completion FAILED (completion.at:664)
-    ./patches/disable-bash-arg-completion-test.patch
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -143,6 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeCheckInputs = [
+    bashInteractive # compgen is needed by the argument completion test.
     iproute2
     openssl
   ]
diff --git a/pkgs/by-name/op/openvswitch/patches/disable-bash-arg-completion-test.patch b/pkgs/by-name/op/openvswitch/patches/disable-bash-arg-completion-test.patch
deleted file mode 100644
index 2b4542741763..000000000000
--- a/pkgs/by-name/op/openvswitch/patches/disable-bash-arg-completion-test.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/tests/completion.at b/tests/completion.at
-index b6155af25..6367cb545 100644
---- a/tests/completion.at
-+++ b/tests/completion.at
-@@ -425,6 +425,7 @@ AT_CLEANUP
- 
- 
- AT_SETUP([vsctl-bashcomp - argument completion])
-+AT_SKIP_IF([true])
- AT_SKIP_IF([test -z ${BASH_VERSION+x}])
- AT_SKIP_IF([eval 'test ${BASH_VERSINFO[[0]]} -lt 4'])
- OVS_VSWITCHD_START(
