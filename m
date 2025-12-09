From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yersinia: get include dirs from dev outputs
Date: Tue, 09 Dec 2025 16:31:47 +0000
Message-ID: <469339.patch.c5574ef62367@nixpkgs.nixlore.dev>
In-Reply-To: <469339@nixpkgs.nixlore.dev>
References: <469339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469339/commits/c5574ef623671109c45320ded800d72498620e5f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yersinia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ye/yersinia/package.nix b/pkgs/by-name/ye/yersinia/package.nix
index e2717c3c6fcc..f808289008c9 100644
--- a/pkgs/by-name/ye/yersinia/package.nix
+++ b/pkgs/by-name/ye/yersinia/package.nix
@@ -39,8 +39,8 @@ stdenv.mkDerivation {
   autoreconfPhase = "./autogen.sh";
 
   configureFlags = [
-    "--with-pcap-includes=${libpcap}/include"
-    "--with-libnet-includes=${libnet}/include"
+    "--with-pcap-includes=${lib.getDev libpcap}/include"
+    "--with-libnet-includes=${lib.getDev libnet}/include"
   ]
   ++ lib.optional (!enableAdmin) "--disable-admin"
   ++ lib.optional (!withGtk) "--disable-gtk";
