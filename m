From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rmpc: add nix-update-script
Date: Sun, 01 Feb 2026 12:51:36 +0000
Message-ID: <485924.patch.846f15b91079@nixpkgs.nixlore.dev>
In-Reply-To: <485924@nixpkgs.nixlore.dev>
References: <485924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485924/commits/846f15b91079126b3fc00f1a09604693b0181a40
X-GitHub-Login: faukah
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
