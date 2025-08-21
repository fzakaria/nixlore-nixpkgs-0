From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbsd.compat: Fix cross-compilation from darwin
Date: Thu, 21 Aug 2025 14:47:33 +0000
Message-ID: <435590.patch.dfa2862afce7@nixpkgs.nixlore.dev>
In-Reply-To: <435590@nixpkgs.nixlore.dev>
References: <435590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435590/commits/dfa2862afce7e94350b912822891abdd3e1769ef
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
index e0be2bb0621c..747457afa821 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
@@ -32,6 +32,10 @@ mkDerivation (
 
     preConfigure = ''
       make include/.stamp configure nbtool_config.h.in defs.mk.in
+    ''
+    + lib.optionalString stdenv.buildPlatform.isDarwin ''
+      # Fix cross-compilation from darwin, remove after update to netbsd 10.0
+      substituteInPlace Makefile --replace-warn "-no-cpp-precomp" ""
     '';
 
     configurePlatforms = [
