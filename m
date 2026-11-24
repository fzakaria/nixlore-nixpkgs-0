From: =?utf-8?q?Stefan_N=C3=BCrnberger?= <stefan.nuernberger@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmod: enable signature inspection
Date: Tue, 24 Nov 2026 17:02:00 +0000
Message-ID: <592642.patch.4152e1cb3601@nixpkgs.nixlore.dev>
In-Reply-To: <592642@nixpkgs.nixlore.dev>
References: <592642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592642/commits/4152e1cb36010caeb5aaf385ad77977a0a503fd2
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add openssl to the build to enable signature information in modinfo etc.
---
 pkgs/os-specific/linux/kmod/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kmod/default.nix b/pkgs/os-specific/linux/kmod/default.nix
index 8d991af68fca..943bf9dd2882 100644
--- a/pkgs/os-specific/linux/kmod/default.nix
+++ b/pkgs/os-specific/linux/kmod/default.nix
@@ -14,6 +14,8 @@
   meson,
   ninja,
   zlib,
+  openssl,
+  withOpenssl ? true,
 }:
 
 let
@@ -58,13 +60,16 @@ stdenv.mkDerivation (finalAttrs: {
     xz
     zstd
     zlib
+  ]
+  ++ lib.optionals withOpenssl [
+    openssl
   ];
 
   mesonFlags = [
     (lib.mesonOption "sysconfdir" "/etc")
     (lib.mesonEnable "xz" true)
     (lib.mesonEnable "zstd" true)
-    (lib.mesonEnable "openssl" false)
+    (lib.mesonEnable "openssl" withOpenssl)
     (lib.mesonOption "modulesdirs" modulesDirs)
     (lib.mesonBool "docs" withDevdoc)
     (lib.mesonBool "manpages" true)
