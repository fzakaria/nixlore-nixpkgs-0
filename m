From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] Revert "pcre2: `__structuredAttrs`, `strictDeps`, `enableParallelBuilding`"
Date: Mon, 14 Sep 2026 05:08:00 +0000
Message-ID: <563094.patch.a0896799ca03@nixpkgs.nixlore.dev>
In-Reply-To: <563094@nixpkgs.nixlore.dev>
References: <563094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563094/commits/a0896799ca03a7f835e4ff4e1f2cbe7bb1c90d9b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7f0dc0dd94dbafb11badbb4584d8be72285910e7.
I think this backport is more risks than worth for stable NixOS 26.05.
(and noone's argued against that opinion so far)
---
 pkgs/by-name/pc/pcre2/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/pc/pcre2/package.nix b/pkgs/by-name/pc/pcre2/package.nix
index 1c83a5993d57..be3159712ddc 100644
--- a/pkgs/by-name/pc/pcre2/package.nix
+++ b/pkgs/by-name/pc/pcre2/package.nix
@@ -17,10 +17,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-tsaP3286wxOItQqon/D8ScAMmHwW57UUZJHRIAPyyO0=";
   };
 
-  __structuredAttrs = true;
-  strictDeps = true;
-  enableParallelBuilding = true;
-
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
 
   configureFlags = [
