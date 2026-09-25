From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] ovn: configure vendored OVS runtime directories
Date: Fri, 25 Sep 2026 02:37:35 +0000
Message-ID: <566699.patch.5bfdc26271e9@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699/commits/5bfdc26271e9bd42575deec91927e27a9c1eb703
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ovn-controller uses runtime paths compiled into the vendored OVS.
Keep those paths under /var instead of the build or store paths.

The OVN module added in subsequent commits places the OVS database
socket under /var/run/openvswitch, where ovn-controller must find it.

Assisted-by: Codex, gpt-5.6-sol high
---
 pkgs/by-name/ov/ovn/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index 96b3820cf053..aed9335f2fe0 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -102,7 +102,12 @@ stdenv.mkDerivation (finalAttrs: {
   preConfigure = ''
     pushd ovs
     ./boot.sh
-    ./configure --with-dbdir=/var/lib/openvswitch ${lib.optionalString stdenv.hostPlatform.isStatic withOpensslConfigureFlag}
+    # ovn-controller uses the run directory compiled into the vendored OVS.
+    ./configure \
+      --localstatedir=/var \
+      --sharedstatedir=/var \
+      --with-dbdir=/var/lib/openvswitch \
+      ${lib.optionalString stdenv.hostPlatform.isStatic withOpensslConfigureFlag}
     make -j $NIX_BUILD_CORES
     popd
   '';
