From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nettle_4: init at 4.0
Date: Sat, 30 May 2026 14:28:11 +0000
Message-ID: <525975.patch.20aed63e9061@nixpkgs.nixlore.dev>
In-Reply-To: <525975@nixpkgs.nixlore.dev>
References: <525975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525975/commits/20aed63e9061b76fb04c4ae221d2a114a4c10e70
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`neatvnc` in nixpkgs-wayland needs this and presumably other programs will
too in the near future.
---
 pkgs/development/libraries/nettle/4.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix         |  1 +
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/development/libraries/nettle/4.nix

diff --git a/pkgs/development/libraries/nettle/4.nix b/pkgs/development/libraries/nettle/4.nix
new file mode 100644
index 000000000000..ec8d44b3d75e
--- /dev/null
+++ b/pkgs/development/libraries/nettle/4.nix
@@ -0,0 +1,10 @@
+{ callPackage, fetchurl }:
+
+callPackage ./generic.nix rec {
+  version = "4.0";
+
+  src = fetchurl {
+    url = "mirror://gnu/nettle/nettle-${version}.tar.gz";
+    hash = "sha256-Ot28ANoBhGsjL7O8RTU46lRo2kMDPyG7NFyx6Qc/UJQ=";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65b5569dfecf..d9718bd0d86f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6262,6 +6262,7 @@ with pkgs;
       };
 
   nettle = import ../development/libraries/nettle { inherit callPackage fetchurl; };
+  nettle_4 = import ../development/libraries/nettle/4.nix { inherit callPackage fetchurl; };
 
   libnghttp2 = nghttp2.lib;
 
