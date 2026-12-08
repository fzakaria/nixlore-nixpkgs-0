From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.git-annex: drop support-bup-0.34 patch
Date: Tue, 08 Dec 2026 14:46:56 +0000
Message-ID: <599365.patch.0b87767d7c8d@nixpkgs.nixlore.dev>
In-Reply-To: <599365@nixpkgs.nixlore.dev>
References: <599365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599365/commits/0b87767d7c8d5ad756b9420940488c1d1b03973c
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../development/haskell-modules/configuration-common.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 384cc2e9246f..e571be7ac44f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -767,15 +767,6 @@ with haskellLib;
             # TODO(@sternenseemann): submit upstreamable patch resolving this
             # (this should be possible by also taking PREFIX into account).
             ./patches/git-annex-no-usr-prefix.patch
-            (fetchpatch {
-              name = "support-bup-0.34.patch";
-              url = "http://source.git-annex.branchable.com/?p=source.git;a=patch;h=0b0bd012976b20b3857d532f00a1fc7a9bab12a3";
-              excludes = [
-                "CHANGELOG"
-                "doc/bugs/support_new_bup_version.mdwn"
-              ];
-              hash = "sha256-d/PII/daPkevjqqx73iPUFnN+FyeCtzk2+QaAZi4FLo=";
-            })
             # Allow building with crypton >= 1.1 until upstream adds support
             ./patches/git-annex-crypton-1.1.patch
           ];
