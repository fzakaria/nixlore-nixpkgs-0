From: =?utf-8?q?Jean-Fran=C3=A7ois_Dessureault?= <6100619+JeffDess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openconnect: set update script
Date: Thu, 15 Jan 2026 13:39:50 +0000
Message-ID: <480375.patch.54208707ae2b@nixpkgs.nixlore.dev>
In-Reply-To: <480375@nixpkgs.nixlore.dev>
References: <480375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480375/commits/54208707ae2b5353405aa57c5d7559fea8d33a2b
X-GitHub-Login: JeffDess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openconnect/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openconnect/package.nix b/pkgs/by-name/op/openconnect/package.nix
index ff4056cfc531..0978124a5dbe 100644
--- a/pkgs/by-name/op/openconnect/package.nix
+++ b/pkgs/by-name/op/openconnect/package.nix
@@ -17,6 +17,7 @@
     stdenv.hostPlatform.isLinux && stdenv.buildPlatform == stdenv.hostPlatform, # xdg-utils doesn't cross-compile
   xdg-utils,
   autoreconfHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
@@ -63,6 +64,8 @@ stdenv.mkDerivation {
     autoreconfHook
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "VPN Client for Cisco's AnyConnect SSL VPN";
     homepage = "https://www.infradead.org/openconnect/";
