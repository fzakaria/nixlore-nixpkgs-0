From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] pkgsStatic.ovn: fix build
Date: Thu, 11 Sep 2025 17:07:54 +0000
Message-ID: <442100.patch.51fc1dc154cd@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/51fc1dc154cd63d359a78b1aeab70c0c522dee44
X-GitHub-Login: qweered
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
 
