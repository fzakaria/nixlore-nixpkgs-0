From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/release{,-small}: add systemd-nsresourced-mountfsd nixosTests
Date: Mon, 19 Oct 2026 07:12:35 +0000
Message-ID: <575864.patch.e0fe5e63dbf8@nixpkgs.nixlore.dev>
In-Reply-To: <575864@nixpkgs.nixlore.dev>
References: <575864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575864/commits/e0fe5e63dbf8d55588aecc079cac77e3c4b48820
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 2 ++
 nixos/release-small.nix    | 4 ++++
 2 files changed, 6 insertions(+)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index bef6da72d233..be18016f68fd 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -185,6 +185,8 @@ rec {
         (onFullSupported "nixos.tests.shadow.login")
         (onFullSupported "nixos.tests.simple-container")
         (onFullSupported "nixos.tests.simple-vm")
+        (onFullSupported "nixos.tests.systemd-nsresourced-mountfsd")
+        (onFullSupported "nixos.tests.latestKernel.systemd-nsresourced-mountfsd")
         (onFullSupported "nixos.tests.sway")
         (onFullSupported "nixos.tests.switchTest")
         (onFullSupported "nixos.tests.switchTest-basics")
diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 9a304e1e24b9..ef644a772f3f 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -70,11 +70,13 @@ rec {
         proxy
         simple-container
         simple-vm
+        systemd-nsresourced-mountfsd
         ;
       latestKernel = {
         inherit (nixos'.tests.latestKernel)
           login
           kernel-module-verification
+          systemd-nsresourced-mountfsd
           ;
       };
       installer = {
@@ -158,6 +160,7 @@ rec {
           "nixos.tests.latestKernel.kernel-module-verification"
           "nixos.tests.login"
           "nixos.tests.latestKernel.login"
+          "nixos.tests.latestKernel.systemd-nsresourced-mountfsd"
           "nixos.tests.misc"
           "nixos.tests.nat.firewall"
           "nixos.tests.nat.standalone"
@@ -172,6 +175,7 @@ rec {
           "nixos.tests.proxy"
           "nixos.tests.simple-container"
           "nixos.tests.simple-vm"
+          "nixos.tests.systemd-nsresourced-mountfsd"
           "nixpkgs.jdk"
           "nixpkgs.tests.stdenv.tests-stdenv-gcc-stageCompare"
           "nixpkgs.opensshTest"
