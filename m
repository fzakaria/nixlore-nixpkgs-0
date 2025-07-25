From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] dbus: disable X11 on Darwin
Date: Fri, 25 Jul 2025 18:59:05 +0000
Message-ID: <428426.patch.7c99b0b81359@nixpkgs.nixlore.dev>
In-Reply-To: <428426@nixpkgs.nixlore.dev>
References: <428426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428426/commits/7c99b0b81359001ac8581d6808e60e982771eaeb
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dbus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
index b92b0e98b0b2..a6c41fca07ad 100644
--- a/pkgs/development/libraries/dbus/default.nix
+++ b/pkgs/development/libraries/dbus/default.nix
@@ -14,7 +14,7 @@
   xmlto,
   autoreconfHook,
   autoconf-archive,
-  x11Support ? (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
+  x11Support ? !stdenv.hostPlatform.isDarwin,
   xorg,
 }:
 
