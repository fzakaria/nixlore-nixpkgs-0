From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "nixos/release: fixup eval after changing gitlab tests (#472720)"
Date: Sat, 20 Dec 2025 17:07:29 +0000
Message-ID: <472751.patch.6608d85243d8@nixpkgs.nixlore.dev>
In-Reply-To: <472751@nixpkgs.nixlore.dev>
References: <472751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472751/commits/6608d85243d8398737e88b0be63134457dc4198e
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d882ea3db998fc2869a09e1b453833b9a87957cc, reversing
changes made to fac2e6698e80a0a43c67a0ed42fcb3072091ad63.
---
 nixos/release-combined.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 6730a9faa4d8..da66d7c323f3 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -98,8 +98,7 @@ rec {
 
         (onFullSupported "nixos.tests.firewall")
         (onFullSupported "nixos.tests.fontconfig-default-fonts")
-        (onFullSupported "nixos.tests.gitlab.gitlab")
-        (onFullSupported "nixos.tests.gitlab.runner")
+        (onFullSupported "nixos.tests.gitlab")
         (onFullSupported "nixos.tests.gnome")
         (onSystems [ "x86_64-linux" ] "nixos.tests.hibernate")
         (onFullSupported "nixos.tests.i3wm")
