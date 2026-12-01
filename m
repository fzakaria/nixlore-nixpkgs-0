From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/87] libvirt: depend on libssh2 explicitly
Date: Tue, 01 Dec 2026 15:28:19 +0000
Message-ID: <596149.patch.c45e4bc2c3bc@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/c45e4bc2c3bc41a855d3b9fe3c2471317a0788cd
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We build with -Dlibssh2=enabled, which is a hard requirement in meson.
So far it only resolved because curl pulls libssh2 in transitively via
curlMinimal's scpSupport, which defaults to true.

Make this more robust and explicit.

On-behalf-of: SAP philipp.schuster@sap.com
Signed-off-by: Philipp Schuster <philipp.schuster@cyberus-technology.de>
---
 pkgs/by-name/li/libvirt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index 6d4103f1388c..653a7d910b16 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -14,6 +14,7 @@
   iproute2,
   iptables,
   libpcap,
+  libssh2,
   libtasn1,
   libxml2,
   libxslt,
@@ -209,6 +210,7 @@ stdenv.mkDerivation rec {
     glib
     gnutls
     libpcap
+    libssh2
     libtasn1
     libxml2
     python3
