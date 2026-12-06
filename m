From: "BIOS9" <15035908+BIOS9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] slinktool: 4.5.0 -> 5.1.0
Date: Sun, 06 Dec 2026 17:29:12 +0000
Message-ID: <598381.patch.01077a03f53e@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/01077a03f53ea61a3107853d00a7e10b656acec7
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The slinktool v5 update introduced support for TLS using mbedtls. Attempting to build mbedtls with the `-std=gnu89` compile flag in the `v4.5.0` nix build failed.

The nixpkgs update bot has also been failing to update the package due to the failing build. [e.g.](https://nixpkgs-update-logs.nixos.org/slinktool/2026-12-01.log)

This commit bumps the slink source version to v5.1.0 and also removes the gnu89 compile flag.

[slinktool v5.0.0 release notes](https://github.com/EarthScope/slinktool/releases/tag/v5.0.0)
[slinktool v5.1.0 release notes](https://github.com/EarthScope/slinktool/releases/tag/v5.1.0)
---
 pkgs/by-name/sl/slinktool/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sl/slinktool/package.nix b/pkgs/by-name/sl/slinktool/package.nix
index b48501bd6eb8..e26d81ebc527 100644
--- a/pkgs/by-name/sl/slinktool/package.nix
+++ b/pkgs/by-name/sl/slinktool/package.nix
@@ -8,18 +8,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slinktool";
-  version = "4.5.0";
+  version = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "EarthScope";
     repo = "slinktool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4UUvjlSqtBTiO200pb4FEFXEvUAmA4OlegrgF4wZII4=";
+    hash = "sha256-C8fgTYbg9sMRppGbigAxvBt4x15bYwbrGO6z7NO4mII=";
   };
 
-  # slinktool uses K&R-style function pointers in some places; fails with modern GCC
-  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
-
   installPhase = ''
     runHook preInstall
 
