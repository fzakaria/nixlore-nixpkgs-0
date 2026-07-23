From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] yersinia: remove gtk 2 support
Date: Thu, 23 Jul 2026 02:13:03 +0000
Message-ID: <544746.patch.e6d9672c1307@nixpkgs.nixlore.dev>
In-Reply-To: <544746@nixpkgs.nixlore.dev>
References: <544746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544746/commits/e6d9672c1307b853e8a1c0244aaa1eb1f18a39a0
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk 2 is unmaintained upstream and is being removed from Nixpkgs where
possible. gtk 2 being disabled is already the default, so there's little
reason to keep the support around.
---
 pkgs/by-name/ye/yersinia/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ye/yersinia/package.nix b/pkgs/by-name/ye/yersinia/package.nix
index 8de177b26463..83eca37d529a 100644
--- a/pkgs/by-name/ye/yersinia/package.nix
+++ b/pkgs/by-name/ye/yersinia/package.nix
@@ -8,9 +8,6 @@
   ncurses,
   libpcap,
   libnet,
-  # alpha version of GTK interface
-  withGtk ? false,
-  gtk2,
   # enable remote admin interface
   enableAdmin ? false,
 }:
@@ -44,17 +41,16 @@ stdenv.mkDerivation {
     libpcap
     libnet
     ncurses
-  ]
-  ++ lib.optional withGtk gtk2;
+  ];
 
   autoreconfPhase = "./autogen.sh";
 
   configureFlags = [
     "--with-pcap-includes=${lib.getDev libpcap}/include"
     "--with-libnet-includes=${lib.getDev libnet}/include"
+    "--disable-gtk"
   ]
-  ++ lib.optional (!enableAdmin) "--disable-admin"
-  ++ lib.optional (!withGtk) "--disable-gtk";
+  ++ lib.optional (!enableAdmin) "--disable-admin";
 
   makeFlags = [ "LDFLAGS=-lncurses" ];
 
