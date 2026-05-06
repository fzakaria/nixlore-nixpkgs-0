From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npiet: fix build with gcc 15
Date: Wed, 06 May 2026 07:09:01 +0000
Message-ID: <517167.patch.3a7f2594fc8c@nixpkgs.nixlore.dev>
In-Reply-To: <517167@nixpkgs.nixlore.dev>
References: <517167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517167/commits/3a7f2594fc8ccb0e3a8a74bc6b0022fedabf7e92
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npiet/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/np/npiet/package.nix b/pkgs/by-name/np/npiet/package.nix
index cbc1592129e4..9899a4db55fb 100644
--- a/pkgs/by-name/np/npiet/package.nix
+++ b/pkgs/by-name/np/npiet/package.nix
@@ -37,6 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'exec wish' 'exec ${tk}/bin/wish'
   '';
 
+  # K&R-style decls clash with GCC 15's default of -std=gnu23.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   strictDeps = true;
 
   passthru.tests =
