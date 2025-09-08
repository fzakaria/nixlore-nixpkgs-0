From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] thelounge: fix darwin build
Date: Mon, 08 Sep 2025 22:42:54 +0000
Message-ID: <441323.patch.8a858655025d@nixpkgs.nixlore.dev>
In-Reply-To: <441323@nixpkgs.nixlore.dev>
References: <441323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441323/commits/8a858655025dfb47d43516f5aee5b6940bcdeae9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thelounge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thelounge/package.nix b/pkgs/by-name/th/thelounge/package.nix
index 95a633300a37..1038b2bb0d97 100644
--- a/pkgs/by-name/th/thelounge/package.nix
+++ b/pkgs/by-name/th/thelounge/package.nix
@@ -8,11 +8,11 @@
   fixup-yarn-lock,
   python3,
   npmHooks,
-  cctools,
   sqlite,
   srcOnly,
   buildPackages,
   nixosTests,
+  xcbuild,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3.pkgs.distutils
     npmHooks.npmInstallHook
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild ];
   buildInputs = [ sqlite ];
 
   configurePhase = ''
