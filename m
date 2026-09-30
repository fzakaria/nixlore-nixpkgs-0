From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zookeeper: add riscv64 support
Date: Wed, 30 Sep 2026 06:21:16 +0000
Message-ID: <568502.patch.9e510c3759cb@nixpkgs.nixlore.dev>
In-Reply-To: <568502@nixpkgs.nixlore.dev>
References: <568502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568502/commits/9e510c3759cb0a5c2cef809642e10f04ba638eae
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zookeeper/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zookeeper/package.nix b/pkgs/by-name/zo/zookeeper/package.nix
index e90cd30c6dde..bfd9dff4cc9c 100644
--- a/pkgs/by-name/zo/zookeeper/package.nix
+++ b/pkgs/by-name/zo/zookeeper/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   jdk11_headless,
+  jdk17_headless,
   makeWrapper,
   nixosTests,
   bash,
@@ -11,7 +12,9 @@
 let
   # Latest supported LTS JDK for Zookeeper 3.9:
   # https://zookeeper.apache.org/doc/r3.9.5/zookeeperAdmin.html#sc_requiredSoftware
-  jre = jdk11_headless;
+  # JDK 11 has no riscv64 port.
+  jre =
+    if lib.meta.availableOn stdenv.hostPlatform jdk11_headless then jdk11_headless else jdk17_headless;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zookeeper";
