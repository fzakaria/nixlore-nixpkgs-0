From: "Thomas Gerbet" <thomas.gerbet@enalean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] net-snmp: fix darwin build
Date: Tue, 27 Jan 2026 06:57:08 +0000
Message-ID: <484297.patch.1858025ca34e@nixpkgs.nixlore.dev>
In-Reply-To: <484297@nixpkgs.nixlore.dev>
References: <484297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484297/commits/1858025ca34e16f5b4dc0baeb05eb9af555fa350
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #484253
---
 pkgs/by-name/ne/net-snmp/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ne/net-snmp/package.nix b/pkgs/by-name/ne/net-snmp/package.nix
index b48964047045..adc075842649 100644
--- a/pkgs/by-name/ne/net-snmp/package.nix
+++ b/pkgs/by-name/ne/net-snmp/package.nix
@@ -48,6 +48,13 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux "--with-mnttab=/proc/mounts";
 
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      # https://github.com/net-snmp/net-snmp/pull/1053
+      "-Wno-declaration-after-statement"
+    ]
+  );
+
   postPatch = ''
     substituteInPlace testing/fulltests/support/simple_TESTCONF.sh --replace-fail "/bin/netstat" "${net-tools}/bin/netstat"
   '';
