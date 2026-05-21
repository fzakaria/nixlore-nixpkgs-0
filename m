From: "Georgy Charkseliani" <giordano2407@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdupes: fix non-deterministic Darwin build
Date: Thu, 21 May 2026 18:19:48 +0000
Message-ID: <522749.patch.f328a8e92116@nixpkgs.nixlore.dev>
In-Reply-To: <522749@nixpkgs.nixlore.dev>
References: <522749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522749/commits/f328a8e921161eed6ac30cde99bbc57f6c3bdd7b
X-GitHub-Login: ultrasaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable Mach-O UUID generation on Darwin so repeated builds produce identical binaries.

Assisted-by: OpenCode (openai/gpt-5.5)
---
 pkgs/by-name/jd/jdupes/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/jd/jdupes/package.nix b/pkgs/by-name/jd/jdupes/package.nix
index 102dd142399a..ead415792c01 100644
--- a/pkgs/by-name/jd/jdupes/package.nix
+++ b/pkgs/by-name/jd/jdupes/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontConfigure = true;
 
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-no_uuid";
+
   makeFlags = [
     "PREFIX=${placeholder "out"}"
     # don't link with ../libjodycode
