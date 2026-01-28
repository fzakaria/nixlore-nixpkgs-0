From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unrar-free: fix darwin build
Date: Wed, 28 Jan 2026 19:37:29 +0000
Message-ID: <484831.patch.01b93689bcf4@nixpkgs.nixlore.dev>
In-Reply-To: <484831@nixpkgs.nixlore.dev>
References: <484831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484831/commits/01b93689bcf47ef80c46679dd83ab12d45c85c42
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unrar-free/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unrar-free/package.nix b/pkgs/by-name/un/unrar-free/package.nix
index 3f445bfd2e02..4fe0e9d8d41c 100644
--- a/pkgs/by-name/un/unrar-free/package.nix
+++ b/pkgs/by-name/un/unrar-free/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  argp-standalone,
   fetchFromGitLab,
   autoreconfHook,
   libarchive,
@@ -24,7 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [ libarchive ];
+  buildInputs = [
+    libarchive
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    argp-standalone
+  ];
+
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-largp";
 
   setupHook = ./setup-hook.sh;
 
@@ -50,6 +58,5 @@ stdenv.mkDerivation (finalAttrs: {
       thiagokokada
     ];
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
