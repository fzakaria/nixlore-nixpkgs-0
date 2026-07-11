From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] timbreid: enable parallel building
Date: Sat, 11 Jul 2026 21:55:22 +0000
Message-ID: <540871.patch.0d76345cd23f@nixpkgs.nixlore.dev>
In-Reply-To: <540871@nixpkgs.nixlore.dev>
References: <540871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540871/commits/0d76345cd23fb2b0679a47944cb3550d67d5907c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timbreid/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ti/timbreid/package.nix b/pkgs/by-name/ti/timbreid/package.nix
index 827e9e407e2f..31dca749e93f 100644
--- a/pkgs/by-name/ti/timbreid/package.nix
+++ b/pkgs/by-name/ti/timbreid/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     "all"
   ];
 
+  enableParallelBuilding = true;
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/
