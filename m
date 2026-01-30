From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/62] mdadm: split man output
Date: Fri, 30 Jan 2026 10:46:31 +0000
Message-ID: <485288.patch.e959d5197836@nixpkgs.nixlore.dev>
In-Reply-To: <485288@nixpkgs.nixlore.dev>
References: <485288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485288/commits/e959d5197836e8d8736edd613d81642c43d4487b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdadm4/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdadm4/package.nix b/pkgs/by-name/md/mdadm4/package.nix
index c4e2ec5dbde1..c2e3e65cb5f3 100644
--- a/pkgs/by-name/md/mdadm4/package.nix
+++ b/pkgs/by-name/md/mdadm4/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     "INSTALL=install"
     "BINDIR=$(out)/sbin"
     "SYSTEMD_DIR=$(out)/lib/systemd/system"
-    "MANDIR=$(out)/share/man"
+    "MANDIR=$(man)/share/man"
     "RUN_DIR=/dev/.mdadm"
     "STRIP="
   ]
@@ -49,6 +49,11 @@ stdenv.mkDerivation rec {
     "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
   ];
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   installFlags = [ "install-systemd" ];
 
   enableParallelBuilding = true;
