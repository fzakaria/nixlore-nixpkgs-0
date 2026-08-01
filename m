From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailutils: link pam only if supported on the host platform
Date: Sat, 01 Aug 2026 18:12:27 +0000
Message-ID: <548150.patch.981e66a7f239@nixpkgs.nixlore.dev>
In-Reply-To: <548150@nixpkgs.nixlore.dev>
References: <548150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548150/commits/981e66a7f2391fffd8e389741b5c21b1a70bbee4
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailutils/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mailutils/package.nix b/pkgs/by-name/ma/mailutils/package.nix
index 225a5ec475ae..5437b47dc3b2 100644
--- a/pkgs/by-name/ma/mailutils/package.nix
+++ b/pkgs/by-name/ma/mailutils/package.nix
@@ -28,6 +28,7 @@
 
   pythonSupport ? true,
   guileSupport ? true,
+  pamSupport ? lib.meta.availableOn stdenv.hostPlatform pam,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -64,11 +65,11 @@ stdenv.mkDerivation (finalAttrs: {
     libmysqlclient
     mailcap
     ncurses
-    pam
     readline
     gsasl
     libxcrypt
   ]
+  ++ lib.optionals pamSupport [ pam ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ net-tools ]
   ++ lib.optionals pythonSupport [ python3 ]
   ++ lib.optionals guileSupport [ guile ];
