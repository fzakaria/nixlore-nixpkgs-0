From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl: drop unused hash for version 2.4.10
Date: Fri, 31 Jul 2026 17:53:42 +0000
Message-ID: <547849.patch.32c5219625f7@nixpkgs.nixlore.dev>
In-Reply-To: <547849@nixpkgs.nixlore.dev>
References: <547849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547849/commits/32c5219625f77d932f294a456aba12cf7f85ec59
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stumpwm` stopped using this in
346f25967b4ec3c4799371466f832785b8297525. We removed `sbcl_2_4_10` from
`pkgs/top-level/all-packages.nix`, but forgot to remove this orphaned hash.
---
 pkgs/development/compilers/sbcl/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 3289dd72f3ab..2af4de8074ab 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -28,8 +28,6 @@ let
   versionMap = {
     # Necessary for Nyxt
     "2.4.6".sha256 = "sha256-pImQeELa4JoXJtYphb96VmcKrqLz7KH7cCO8pnw/MJE=";
-    # Necessary for stumpwm
-    "2.4.10".sha256 = "sha256-zus5a2nSkT7uBIQcKva+ylw0LOFGTD/j5FPy3hDF4vg=";
     # By unofficial and very loose convention we keep the latest version of
     # SBCL, and the previous one in case someone quickly needs to roll back.
     "2.6.5".sha256 = "sha256-kex19kclLtbmrq6bGhP0fHxs/ZtoSI3Gnxpv6lrMtEA=";
