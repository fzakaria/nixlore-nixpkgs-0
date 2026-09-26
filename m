From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zookeeper: 3.9.5 -> 3.10.0
Date: Sat, 26 Sep 2026 03:15:55 +0000
Message-ID: <567045.patch.ff5691ecbb16@nixpkgs.nixlore.dev>
In-Reply-To: <567045@nixpkgs.nixlore.dev>
References: <567045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567045/commits/ff5691ecbb1664f8791ca1a75952fe8433c7cc58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zookeeper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zo/zookeeper/package.nix b/pkgs/by-name/zo/zookeeper/package.nix
index bfd9dff4cc9c..6a3877e13cf0 100644
--- a/pkgs/by-name/zo/zookeeper/package.nix
+++ b/pkgs/by-name/zo/zookeeper/package.nix
@@ -11,18 +11,18 @@
 }:
 let
   # Latest supported LTS JDK for Zookeeper 3.9:
-  # https://zookeeper.apache.org/doc/r3.9.5/zookeeperAdmin.html#sc_requiredSoftware
+  # https://zookeeper.apache.org/doc/r3.10.0/zookeeperAdmin.html#sc_requiredSoftware
   # JDK 11 has no riscv64 port.
   jre =
     if lib.meta.availableOn stdenv.hostPlatform jdk11_headless then jdk11_headless else jdk17_headless;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zookeeper";
-  version = "3.9.5"; # Don't forget to update zookeeper_mt's hash!
+  version = "3.10.0"; # Don't forget to update zookeeper_mt's hash!
 
   src = fetchurl {
     url = "mirror://apache/zookeeper/zookeeper-${finalAttrs.version}/apache-zookeeper-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha512-uqHCHdpNVyOPynUeT6K78dr/mihhKxJeSX3M1cGI7mRJ4veZR+R0wt1NGZknidTTayexui/rgMKwxF598OIqqA==";
+    hash = "sha512-QdxBVMqUai/MjDBzJlXiHa0cnlbwkRM8a9AUNDRuAz/gzYsahDCdbu8cXNYlcOPa4gMYta7srd9IOrs/3Zl7sg==";
   };
 
   nativeBuildInputs = [ makeWrapper ];
