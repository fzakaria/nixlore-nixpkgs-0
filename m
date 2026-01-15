From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rofimoji: only disable x11/wayland on macOS
Date: Thu, 15 Jan 2026 10:06:29 +0000
Message-ID: <480317.patch.c34e1856b80d@nixpkgs.nixlore.dev>
In-Reply-To: <480317@nixpkgs.nixlore.dev>
References: <480317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480317/commits/c34e1856b80d8d3387ef2e0fa3bc25d91d1e78b4
X-GitHub-Login: Lqp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not that it matters too much for nixpkgs, but wayland/x11 also is a thing beyond Linux.
---
 pkgs/by-name/ro/rofimoji/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rofimoji/package.nix b/pkgs/by-name/ro/rofimoji/package.nix
index e03e3e369cb1..f30040df2022 100644
--- a/pkgs/by-name/ro/rofimoji/package.nix
+++ b/pkgs/by-name/ro/rofimoji/package.nix
@@ -5,8 +5,8 @@
   installShellFiles,
   stdenv,
 
-  waylandSupport ? stdenv.isLinux,
-  x11Support ? stdenv.isLinux,
+  waylandSupport ? (!stdenv.hostPlatform.isDarwin),
+  x11Support ? (!stdenv.hostPlatform.isDarwin),
 
   wl-clipboard,
   wtype,
