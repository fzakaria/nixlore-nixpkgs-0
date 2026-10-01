From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zoom-us: use the lib output of stdenv.cc in the FHS environment
Date: Thu, 01 Oct 2026 04:43:51 +0000
Message-ID: <568883.patch.af42fd2d45ab@nixpkgs.nixlore.dev>
In-Reply-To: <568883@nixpkgs.nixlore.dev>
References: <568883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568883/commits/af42fd2d45ab17d7954e3391541acaeea28c5dcd
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zoom only needs libstdc++, libatomic and libgomp at runtime, which live in gcc's
lib output. Listing the full stdenv.cc.cc also pulls the compiler toolchain and
its man pages into the FHS environment, adding roughly 295 MiB to its closure.

Assisted-by: OpenCode / DeepSeek V4.1 Flash
---
 pkgs/by-name/zo/zoom-us/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 7553f252b63a..20dfc04afa6c 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -181,7 +181,7 @@ let
       pkgs.pipewire
       pkgs.qt6.qtbase
       pkgs.qt6.qtdeclarative
-      pkgs.stdenv.cc.cc
+      pkgs.stdenv.cc.cc.lib # only libstdc++, libatomic and libgomp are needed at runtime
       pkgs.udev
       pkgs.util-linux.lib # provides libuuid.so.1, which Zoom 7.2 links against
       pkgs.wayland
