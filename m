From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.ovn: fix build
Date: Wed, 10 Sep 2025 23:19:26 +0000
Message-ID: <441913.patch.ad4761bbb6e9@nixpkgs.nixlore.dev>
In-Reply-To: <441913@nixpkgs.nixlore.dev>
References: <441913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441913/commits/ad4761bbb6e9a39927caa6565092e1bfb0e835cc
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ovn/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index dbc1e9b595ba..04df1fc24747 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -35,11 +35,13 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libbpf
     libcap_ng
     numactl
     openssl
     unbound
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
+    libbpf
     xdp-tools
   ];
 
@@ -58,7 +60,8 @@ stdenv.mkDerivation rec {
     "--with-dbdir=/var/lib/ovn"
     "--sbindir=$(out)/bin"
     "--enable-ssl"
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isStatic "--with-openssl=${lib.getLib openssl.dev}";
 
   enableParallelBuilding = true;
 
