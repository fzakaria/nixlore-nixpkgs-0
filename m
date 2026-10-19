From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/release{,-small}: add kernel-module-verification nixosTests
Date: Mon, 19 Oct 2026 07:12:34 +0000
Message-ID: <575864.patch.6b6c5d7a8874@nixpkgs.nixlore.dev>
In-Reply-To: <575864@nixpkgs.nixlore.dev>
References: <575864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575864/commits/6b6c5d7a8874412878c50d26b3d9e987f5278e42
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 2 ++
 nixos/release-small.nix    | 4 ++++
 2 files changed, 6 insertions(+)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 9b548b87fcdc..bef6da72d233 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -127,6 +127,8 @@ rec {
         (onFullSupported "nixos.tests.keymap.dvorak-programmer")
         (onFullSupported "nixos.tests.keymap.neo")
         (onFullSupported "nixos.tests.keymap.qwertz")
+        (onFullSupported "nixos.tests.kernel-module-verification")
+        (onFullSupported "nixos.tests.latestKernel.kernel-module-verification")
         (onFullSupported "nixos.tests.latestKernel.login")
         (onFullSupported "nixos.tests.lightdm")
         (onFullSupported "nixos.tests.login")
diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 8db36109abf7..9a304e1e24b9 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -59,6 +59,7 @@ rec {
         containers-ip
         firewall
         ipv6
+        kernel-module-verification
         login
         misc
         nat
@@ -73,6 +74,7 @@ rec {
       latestKernel = {
         inherit (nixos'.tests.latestKernel)
           login
+          kernel-module-verification
           ;
       };
       installer = {
@@ -152,6 +154,8 @@ rec {
           "nixos.tests.firewall"
           "nixos.tests.ipv6"
           "nixos.tests.installer.simpleUefiSystemdBoot"
+          "nixos.tests.kernel-module-verification"
+          "nixos.tests.latestKernel.kernel-module-verification"
           "nixos.tests.login"
           "nixos.tests.latestKernel.login"
           "nixos.tests.misc"
