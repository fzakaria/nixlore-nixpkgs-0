From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: disable `brlttySupport` on darwin by default
Date: Sun, 19 Jul 2026 09:12:34 +0000
Message-ID: <543459.patch.2e67fe9a22ed@nixpkgs.nixlore.dev>
In-Reply-To: <543459@nixpkgs.nixlore.dev>
References: <543459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543459/commits/2e67fe9a22edc9ace25075903bd59b7c68528488
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It pulled `bluez` which doesn't evaluate on darwin,
consequently blocking the nixpkgs-unstable channel.
---
 pkgs/by-name/qe/qemu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index 944990532f7f..ffbaf3b44edd 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -99,7 +99,7 @@
   capstone,
   valgrindSupport ? false,
   valgrind-light,
-  brlttySupport ? !minimal,
+  brlttySupport ? !minimal && !stdenv.hostPlatform.isDarwin,
   brltty,
   pluginsSupport ? !stdenv.hostPlatform.isStatic,
   enableDocs ? !minimal || toolsOnly,
