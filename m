From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neofetch: default x11Support to true on Linux only
Date: Wed, 27 Aug 2025 05:13:50 +0000
Message-ID: <437396.patch.db86cf426260@nixpkgs.nixlore.dev>
In-Reply-To: <437396@nixpkgs.nixlore.dev>
References: <437396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437396/commits/db86cf426260aa78e016c0664de995f666e08b46
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neofetch currently fails to build on platforms other than Linux with
x11Support = true as ueberzug 18.3.1 only works on Linux (see #437381).
Only set x11Support to true for Linux. Other platforms could be
supported by switching to ueberzugpp.

Fixes: #436876
---
 pkgs/by-name/ne/neofetch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neofetch/package.nix b/pkgs/by-name/ne/neofetch/package.nix
index f4ba8f9ec05c..54f1f0884324 100644
--- a/pkgs/by-name/ne/neofetch/package.nix
+++ b/pkgs/by-name/ne/neofetch/package.nix
@@ -5,7 +5,7 @@
   bash,
   makeWrapper,
   pciutils,
-  x11Support ? !stdenvNoCC.hostPlatform.isOpenBSD,
+  x11Support ? stdenvNoCC.hostPlatform.isLinux,
   ueberzug,
   fetchpatch,
 }:
