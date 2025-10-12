From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsmasq: enable parallel building
Date: Sun, 12 Oct 2025 05:53:19 +0000
Message-ID: <451242.patch.59b82cff97d6@nixpkgs.nixlore.dev>
In-Reply-To: <451242@nixpkgs.nixlore.dev>
References: <451242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451242/commits/59b82cff97d66225e18028251311a292a7ec7a28
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the change `dnsmasq` builds 10 seconds on my machine.
After the change it builds 2.5 seconds.
---
 pkgs/by-name/dn/dnsmasq/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dn/dnsmasq/package.nix b/pkgs/by-name/dn/dnsmasq/package.nix
index b5f4872b0cdb..3b7699cf87c0 100644
--- a/pkgs/by-name/dn/dnsmasq/package.nix
+++ b/pkgs/by-name/dn/dnsmasq/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation rec {
     "PKG_CONFIG=${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config"
   ];
 
+  enableParallelBuilding = true;
+
   postBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
     make -C contrib/lease-tools
   '';
