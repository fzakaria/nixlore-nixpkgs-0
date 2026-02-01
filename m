From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] rmpc: add nix-update-script
Date: Sun, 01 Feb 2026 07:40:57 +0000
Message-ID: <485860.patch.002ce03f0b54@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/002ce03f0b54432aca2b9776858f7cf5c0059e4f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmpc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/rm/rmpc/package.nix b/pkgs/by-name/rm/rmpc/package.nix
index d8900243481b..42128469f9bc 100644
--- a/pkgs/by-name/rm/rmpc/package.nix
+++ b/pkgs/by-name/rm/rmpc/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
   installShellFiles,
   pkg-config,
   cmake,
@@ -26,6 +27,8 @@ rustPlatform.buildRustPackage rec {
     cmake
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   env.VERGEN_GIT_DESCRIBE = version;
 
   postInstall = ''
