From: "Ihar Hrachyshka" <ihrachyshka@nvidia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openvswitch: add LGPL2.1+ and SISSL
Date: Fri, 19 Sep 2025 16:04:19 +0000
Message-ID: <444386.patch.076836804882@nixpkgs.nixlore.dev>
In-Reply-To: <444386@nixpkgs.nixlore.dev>
References: <444386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444386/commits/076836804882f425864224ae6c8c3f368734210d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGPL2.1 is for ovs-bugtool (recently moved to `tools` output). SSISL for
a small part of ovs library.
---
 pkgs/by-name/op/openvswitch/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index 112f08c29488..3479014f9bcb 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -160,7 +160,11 @@ stdenv.mkDerivation rec {
       to VMware's vNetwork distributed vswitch or Cisco's Nexus 1000V.
     '';
     homepage = "https://www.openvswitch.org/";
-    license = lib.licenses.asl20;
+    license = with lib.licenses; [
+      asl20
+      lgpl21Plus # ovs-bugtool
+      sissl11 # lib/sflow
+    ];
     maintainers = with lib.maintainers; [
       adamcstephens
       booxter
