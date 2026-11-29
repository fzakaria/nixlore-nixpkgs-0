From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] vips: build devdoc on darwin
Date: Sun, 29 Nov 2026 16:23:48 +0000
Message-ID: <595108.patch.1d4f7df268cc@nixpkgs.nixlore.dev>
In-Reply-To: <595108@nixpkgs.nixlore.dev>
References: <595108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595108/commits/1d4f7df268cc977603d9df82afc0f4933b8e0e38
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk-doc used to hang on darwin, but vips has used gi-docgen since 8.17.
---
 pkgs/by-name/vi/vips/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index 7d4044d6ed36..aea18ea78a55 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -48,7 +48,6 @@
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
   withDevDoc ?
     withIntrospection
-    && !stdenv.hostPlatform.isDarwin
     && !stdenv.hostPlatform.isFreeBSD
     && !(stdenv.hostPlatform.isRiscV && stdenv.hostPlatform.isLinux),
 
