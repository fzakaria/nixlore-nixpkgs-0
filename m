From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfoam-unwrapped: mark broken on darwin
Date: Wed, 25 Nov 2026 14:35:10 +0000
Message-ID: <593099.patch.75355ed7f522@nixpkgs.nixlore.dev>
In-Reply-To: <593099@nixpkgs.nixlore.dev>
References: <593099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593099/commits/75355ed7f522a5ccefce377207d988419d16e52f
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/op/openfoam-unwrapped/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openfoam-unwrapped/package.nix b/pkgs/by-name/op/openfoam-unwrapped/package.nix
index 047c3c0f96e8..f5317bd85bb3 100644
--- a/pkgs/by-name/op/openfoam-unwrapped/package.nix
+++ b/pkgs/by-name/op/openfoam-unwrapped/package.nix
@@ -188,5 +188,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ Zirconium419122 ];
     platforms = lib.platforms.all;
+    # On darwin the case-insensitive /nix store lets lnInclude/string.H
+    # shadow <string.h>, which libc++ rejects
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
