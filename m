From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] gtk-gnutella: fix build with gcc 15
Date: Wed, 20 May 2026 23:59:38 +0000
Message-ID: <522424.patch.68a07022a6b3@nixpkgs.nixlore.dev>
In-Reply-To: <522424@nixpkgs.nixlore.dev>
References: <522424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522424/commits/68a07022a6b3bf4590555bcf1bbf9d95e6360d9d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk-gnutella/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gt/gtk-gnutella/package.nix b/pkgs/by-name/gt/gtk-gnutella/package.nix
index eb22ca254827..c5a0f2a989b6 100644
--- a/pkgs/by-name/gt/gtk-gnutella/package.nix
+++ b/pkgs/by-name/gt/gtk-gnutella/package.nix
@@ -53,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     "--topless"
   ];
 
+  # Classic 'incompatible pointer type'
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   enableParallelBuilding = true;
 
   postInstall = ''
