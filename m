From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathemagix: fix build by pinning SIMD to sse2
Date: Sat, 07 Nov 2026 20:08:41 +0000
Message-ID: <584669.patch.bbc9fb975354@nixpkgs.nixlore.dev>
In-Reply-To: <584669@nixpkgs.nixlore.dev>
References: <584669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584669/commits/bbc9fb975354e7a1e7d066756185272bd64b69c4
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/ma/mathemagix/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/mathemagix/package.nix b/pkgs/by-name/ma/mathemagix/package.nix
index 1a61e289c4d5..a341c7c733b2 100644
--- a/pkgs/by-name/ma/mathemagix/package.nix
+++ b/pkgs/by-name/ma/mathemagix/package.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     bison
   ];
 
+  configureFlags = lib.optionals stdenv.hostPlatform.isx86_64 [ "--enable-simd=sse2" ];
+
   preConfigure = ''
     export HOME="$PWD"
   '';
