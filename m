From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libretro.gearsystem: set core version
Date: Mon, 30 Nov 2026 16:36:34 +0000
Message-ID: <595658.patch.22b699b3c203@nixpkgs.nixlore.dev>
In-Reply-To: <595658@nixpkgs.nixlore.dev>
References: <595658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595658/commits/22b699b3c20361bcc912947d0b40d7c0c92eb3e8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libretroPackages/cores/gearsystem.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix b/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
index 18a30390dfac..174bc75d9c45 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  gitMinimal,
   mkLibretroCore,
   nix-update-script,
 }:
@@ -20,7 +19,8 @@ mkLibretroCore (finalAttrs: {
   sourceRoot = "source/platforms/libretro";
   makefile = "Makefile";
 
-  extraNativeBuildInputs = [ gitMinimal ];
+  # Otherwise read with git describe, the core reports "undefined"
+  makeFlags = [ "GIT_VERSION=${finalAttrs.version}" ];
 
   # The libretro Makefile writes object files outside sourceRoot.
   postPatch = ''
