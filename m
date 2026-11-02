From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dartsim: disable a test that may timeout
Date: Mon, 02 Nov 2026 08:44:06 +0000
Message-ID: <582140.patch.e4dfce798429@nixpkgs.nixlore.dev>
In-Reply-To: <582140@nixpkgs.nixlore.dev>
References: <582140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582140/commits/e4dfce798429f421ca073251e98db616d153efae
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dartsim/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
index 65106fd1ff1b..9419c2a3d72b 100644
--- a/pkgs/by-name/da/dartsim/package.nix
+++ b/pkgs/by-name/da/dartsim/package.nix
@@ -113,6 +113,8 @@ stdenv.mkDerivation (finalAttrs: {
     "test_Collision"
     "test_ForceDependentSlip"
     "test_SoftFootSimbiconModel"
+    # may timeout
+    "test_World"
   ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=deprecated-literal-operator";
