From: "myul" <hdx0729@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] siyuan: fix src hash for v3.8.2 tag
Date: Wed, 26 Aug 2026 02:49:35 +0000
Message-ID: <556604.patch.5468954b744c@nixpkgs.nixlore.dev>
In-Reply-To: <556604@nixpkgs.nixlore.dev>
References: <556604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556604/commits/5468954b744cea3c2e01d0e5b1653a19a371469b
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The v3.8.2 GitHub tag archive hash was updated to match what GitHub
actually serves (sha256-MzsfeA... instead of the previously recorded
sha256-9eUf...). fetchFromGitHub hashes the unpacked contents of
GitHub's dynamically-generated /archive tarballs, and the recorded hash
no longer matched, causing fixed-output hash mismatches on ofBorg and
nixpkgs-review.

The kernel vendorHash and pnpmDeps hashes are unaffected (same git tree).

Assisted-by: opencode / big-pickle
---
 pkgs/by-name/si/siyuan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
index 26b202cb5286..908d878dd956 100644
--- a/pkgs/by-name/si/siyuan/package.nix
+++ b/pkgs/by-name/si/siyuan/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "siyuan-note";
     repo = "siyuan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9eUfwnVV2Rkc10BbQzHgmtgUb/sCFHR2jJHwPl5myNw=";
+    hash = "sha256-MzsfeAWApHLDt4+aC9/O+5Dl8OD8p0l+/8tb2ZZyTos=";
   };
 
   kernel = buildGoModule {
