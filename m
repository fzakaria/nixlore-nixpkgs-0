From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vboot-utils: drop glibc-2.44 workaround
Date: Mon, 19 Oct 2026 22:55:39 +0000
Message-ID: <576156.patch.9cb5145131cd@nixpkgs.nixlore.dev>
In-Reply-To: <576156@nixpkgs.nixlore.dev>
References: <576156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576156/commits/9cb5145131cd31bebc1af5991e29bac45dd98a22
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer needed as of 157.16852.
---
 pkgs/by-name/vb/vboot-utils/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/vb/vboot-utils/package.nix b/pkgs/by-name/vb/vboot-utils/package.nix
index d94fcea85847..3fe7068e673b 100644
--- a/pkgs/by-name/vb/vboot-utils/package.nix
+++ b/pkgs/by-name/vb/vboot-utils/package.nix
@@ -36,9 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withFlashrom finalAttrs.passthru.flashromChromeos;
 
-  # Fix build w/ glibc-2.44
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
-
   enableParallelBuilding = true;
 
   postPatch = ''
