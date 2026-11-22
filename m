From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.amneziawg: set WIREGUARD_VERSION
Date: Sun, 22 Nov 2026 06:47:06 +0000
Message-ID: <591613.patch.cfc394265a98@nixpkgs.nixlore.dev>
In-Reply-To: <591613@nixpkgs.nixlore.dev>
References: <591613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591613/commits/cfc394265a984e93373a9d0bae4f6770c9a047c1
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tools, like networkmanager-amneziawg look at the version of the
module to determine which options are valid, and rejects to connect as
it assumes the loaded amneziawg kernel module is too old.

As can be seen in https://github.com/amnezia-vpn/amneziawg-linux-kernel-module/blob/63ed35de3d3f135b17e8eae0b84949e7700303be/amneziawg-dkms.spec#L47,
Fedora happily patches the Makefile to set `WIREGUARD_VERSION`, so do
the same here too.
---
 pkgs/os-specific/linux/amneziawg/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/amneziawg/default.nix b/pkgs/os-specific/linux/amneziawg/default.nix
index 32ec5822a1ec..6e2ed2c64e8d 100644
--- a/pkgs/os-specific/linux/amneziawg/default.nix
+++ b/pkgs/os-specific/linux/amneziawg/default.nix
@@ -18,6 +18,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-kchxG+8mbXAMxBKo3TZikHuUhJhpNwq5bpPsVKlwsF8=";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'WIREGUARD_VERSION = 1.0.0' 'WIREGUARD_VERSION = ${finalAttrs.version}'
+  '';
+
   sourceRoot = "${finalAttrs.src.name}/src";
   hardeningDisable = [ "pic" ];
   nativeBuildInputs = kernel.moduleBuildDependencies;
