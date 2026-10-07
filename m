From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] buildLinux: drop obsolete `preUnpack`
Date: Wed, 07 Oct 2026 01:38:21 +0000
Message-ID: <571141.patch.d53079faf7e1@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/d53079faf7e182aa44615be9f10c3ea0df022c93
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added in 2c38df1c5bd2f79b9c6f28118ae0520fdd95974b, and has
been inert since f620b1b693ec25af1aadcb0508710dc22e92453a.
---
 pkgs/os-specific/linux/kernel/generic.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 7016c21eba69..5790a2daeec7 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -194,8 +194,6 @@ lib.makeOverridable (
         sed -e '/fflush(stdout);/i\printf("###");' -i scripts/kconfig/conf.c
       '';
 
-      preUnpack = kernel.preUnpack or "";
-
       inherit (kernel) src patches;
 
       buildPhase =
