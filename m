From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lame: enable strictDeps
Date: Thu, 26 Nov 2026 13:10:48 +0000
Message-ID: <593617.patch.530ebac2f9d5@nixpkgs.nixlore.dev>
In-Reply-To: <593617@nixpkgs.nixlore.dev>
References: <593617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593617/commits/530ebac2f9d5a04a678773023402deb3e4f234c0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lame/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/la/lame/package.nix b/pkgs/by-name/la/lame/package.nix
index 3c4efc573f1f..803e74467b77 100644
--- a/pkgs/by-name/la/lame/package.nix
+++ b/pkgs/by-name/la/lame/package.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = lib.optional decoderSupport libmpg123 ++ lib.optional sndfileFileIOSupport libsndfile;
 
+  strictDeps = true;
+
   configureFlags = [
     (lib.enableFeature nasmSupport "nasm")
     (lib.enableFeature cpmlSupport "cpml")
