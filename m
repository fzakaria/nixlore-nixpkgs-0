From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] net-tools: split man output
Date: Thu, 22 Jan 2026 12:31:15 +0000
Message-ID: <482663.patch.93f712baa4fe@nixpkgs.nixlore.dev>
In-Reply-To: <482663@nixpkgs.nixlore.dev>
References: <482663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482663/commits/93f712baa4feaf75179776908a7265be875699c8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/net-tools/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/net-tools/default.nix b/pkgs/os-specific/linux/net-tools/default.nix
index a3efee9ad0bc..cad8c516b766 100644
--- a/pkgs/os-specific/linux/net-tools/default.nix
+++ b/pkgs/os-specific/linux/net-tools/default.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
     "CC=${stdenv.cc.targetPrefix}cc"
     "AR=${stdenv.cc.targetPrefix}ar"
     "BASEDIR=$(out)"
+    # multiple-outputs.sh will move these manpages to $man automatically
     "mandir=/share/man"
     "HAVE_ARP_TOOLS=1"
     "HAVE_PLIP_TOOLS=1"
@@ -38,6 +39,10 @@ stdenv.mkDerivation rec {
     "HAVE_HOSTNAME_SYMLINKS=1"
     "HAVE_MII=1"
   ];
+  outputs = [
+    "out"
+    "man"
+  ];
 
   meta = {
     homepage = "http://net-tools.sourceforge.net/";
