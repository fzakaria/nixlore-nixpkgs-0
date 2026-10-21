From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libglvnd: enable strictDeps
Date: Wed, 21 Oct 2026 21:55:49 +0000
Message-ID: <577046.patch.e5bf284cd14c@nixpkgs.nixlore.dev>
In-Reply-To: <577046@nixpkgs.nixlore.dev>
References: <577046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577046/commits/e5bf284cd14c97e91f76e89e61a982d1ed43ddc5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libglvnd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libglvnd/package.nix b/pkgs/by-name/li/libglvnd/package.nix
index 063a5a7fbfe5..ef38a2edee78 100644
--- a/pkgs/by-name/li/libglvnd/package.nix
+++ b/pkgs/by-name/li/libglvnd/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     xorgproto
   ];
 
+  strictDeps = true;
+
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace src/GLX/Makefile.am \
       --replace "-Wl,-Bsymbolic " ""
