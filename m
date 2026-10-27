From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iptables: fix arm build failure
Date: Tue, 27 Oct 2026 20:21:04 +0000
Message-ID: <579778.patch.edebb1675875@nixpkgs.nixlore.dev>
In-Reply-To: <579778@nixpkgs.nixlore.dev>
References: <579778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579778/commits/edebb1675875aafc0c116ba19f1ce404eb635637
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/iptables/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ip/iptables/package.nix b/pkgs/by-name/ip/iptables/package.nix
index edac9389c652..8f0712e000af 100644
--- a/pkgs/by-name/ip/iptables/package.nix
+++ b/pkgs/by-name/ip/iptables/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   fetchurl,
   autoreconfHook,
   pkg-config,
@@ -75,6 +76,13 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional (!nftablesCompat) "--disable-nftables";
 
+  patches = [
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/LibreELEC/LibreELEC.tv/db99cd88ef44613c1ded52a284df3304e1de9d6e/packages/network/iptables/patches/0001-include-linux-types.h-add-__s128-and-__u128.patch";
+      hash = "sha256-COdSExbxcEsoqLXl51iBoVnlHmvqablWFCbLH6QMe5I=";
+    })
+  ];
+
   enableParallelBuilding = true;
 
   postInstall = lib.optionalString nftablesCompat ''
