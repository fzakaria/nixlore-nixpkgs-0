From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] networkd-dispatcher: use pygobject3 without cairo
Date: Sat, 30 May 2026 21:41:35 +0000
Message-ID: <526138.patch.8268a14c5c16@nixpkgs.nixlore.dev>
In-Reply-To: <526138@nixpkgs.nixlore.dev>
References: <526138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526138/commits/8268a14c5c1610213af1eb84c1a46fd253184c49
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids GUI runtime dependencies
---
 pkgs/by-name/ne/networkd-dispatcher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/networkd-dispatcher/package.nix b/pkgs/by-name/ne/networkd-dispatcher/package.nix
index c7a8df5b73c3..d09a7561bd28 100644
--- a/pkgs/by-name/ne/networkd-dispatcher/package.nix
+++ b/pkgs/by-name/ne/networkd-dispatcher/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     (python3.withPackages (ps: [
       ps.dbus-python
-      ps.pygobject3
+      (ps.pygobject3.override { withCairo = false; })
     ]))
   ];
 
