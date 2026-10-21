From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freetype: enable strictDeps
Date: Wed, 21 Oct 2026 22:07:14 +0000
Message-ID: <577053.patch.672531a3f833@nixpkgs.nixlore.dev>
In-Reply-To: <577053@nixpkgs.nixlore.dev>
References: <577053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577053/commits/672531a3f833d58d9bea8a0be1657d03a515be12
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freetype/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
index 460e787f59a6..90ec5b2e44bc 100644
--- a/pkgs/by-name/fr/freetype/package.nix
+++ b/pkgs/by-name/fr/freetype/package.nix
@@ -64,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
   # FreeType requires GNU Make, which is not part of stdenv on FreeBSD.
   ++ lib.optional (!stdenv.hostPlatform.isLinux) gnumake;
 
+  strictDeps = true;
+
   patches = [
     ./enable-table-validation.patch
 
