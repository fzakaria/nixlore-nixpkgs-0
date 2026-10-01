From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zoom-us: 7.1.5.4332 -> 7.2.1.5760
Date: Thu, 01 Oct 2026 04:43:49 +0000
Message-ID: <568883.patch.951e1d32834f@nixpkgs.nixlore.dev>
In-Reply-To: <568883@nixpkgs.nixlore.dev>
References: <568883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568883/commits/951e1d32834f252212039d13e2f8aea08261d46a
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zoom 7.2 links /opt/zoom/zoom against libuuid.so.1, which is not part of the FHS
environment yet. Add util-linux's lib output, which provides libuuid.so.1, so the
binary can start instead of exiting with status 127.

Assisted-by: OpenCode / DeepSeek V4.1 Flash
---
 pkgs/by-name/zo/zoom-us/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index f867eb87f659..7553f252b63a 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -54,20 +54,20 @@ let
   # Zoom versions are released at different times per platform and often with different versions.
   # We write them on three lines like this (rather than using {}) so that the updater script can
   # find where to edit them.
-  versions.aarch64-darwin = "7.1.5.84650";
+  versions.aarch64-darwin = "7.2.2.88465";
 
   # This is the fallback version so that evaluation can produce a meaningful result.
-  versions.x86_64-linux = "7.1.5.4332";
+  versions.x86_64-linux = "7.2.1.5760";
 
   srcs = {
     aarch64-darwin = fetchurl {
       url = "https://zoom.us/client/${versions.aarch64-darwin}/zoomusInstallerFull.pkg?archType=arm64";
       name = "zoomusInstallerFull.pkg";
-      hash = "sha256-Sc9wr2dBdvNwi507UZ9YVCTEQsz3RP2WWTJ5Z5ccgnk=";
+      hash = "sha256-/xXZJu9acUxmg8wj7WKKfC/EPQgKiKxUr04gC6A6JFY=";
     };
     x86_64-linux = fetchurl {
       url = "https://zoom.us/client/${versions.x86_64-linux}/zoom_x86_64.pkg.tar.xz";
-      hash = "sha256-5znZNrySgRrs9I5zhqN5p5dPfXpEHXKf8o2dWeYTPso=";
+      hash = "sha256-Nuh5j0L1bqinPHcqrFlKMPFqGqTRUdYVdrPcgufS5Qo=";
     };
   };
 
@@ -183,6 +183,7 @@ let
       pkgs.qt6.qtdeclarative
       pkgs.stdenv.cc.cc
       pkgs.udev
+      pkgs.util-linux.lib # provides libuuid.so.1, which Zoom 7.2 links against
       pkgs.wayland
       pkgs.libx11
       pkgs.libxcomposite
