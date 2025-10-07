From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lldpd: fix cross compilation
Date: Tue, 07 Oct 2025 00:42:49 +0000
Message-ID: <449301.patch.dd52227aa5d9@nixpkgs.nixlore.dev>
In-Reply-To: <449301@nixpkgs.nixlore.dev>
References: <449301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449301/commits/dd52227aa5d9ebebd4eb7bab6195406662732e2b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/lldpd/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ll/lldpd/package.nix b/pkgs/by-name/ll/lldpd/package.nix
index e85b8cce0c92..5cfad1396ea9 100644
--- a/pkgs/by-name/ll/lldpd/package.nix
+++ b/pkgs/by-name/ll/lldpd/package.nix
@@ -43,6 +43,11 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
+  preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+    # Yes, this works and is required for cross :'/
+    export PATH=$PATH:${net-snmp.dev}/bin
+  '';
+
   enableParallelBuilding = true;
 
   outputs = [
