From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lldap: use system sqlite and zstd
Date: Tue, 03 Nov 2026 01:59:18 +0000
Message-ID: <582515.patch.1fe4d1a42f95@nixpkgs.nixlore.dev>
In-Reply-To: <582515@nixpkgs.nixlore.dev>
References: <582515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582515/commits/1fe4d1a42f958bac63e84e44807abf38e9c7906c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, including sqlite and zstd.
this fixes the build on current staging-next.

https://hydra.nixos.org/build/351649579
---
 pkgs/by-name/ll/lldap/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ll/lldap/package.nix b/pkgs/by-name/ll/lldap/package.nix
index 36b8a001853b..dc7c33ea1575 100644
--- a/pkgs/by-name/ll/lldap/package.nix
+++ b/pkgs/by-name/ll/lldap/package.nix
@@ -3,6 +3,9 @@
   fetchFromGitHub,
   lib,
   makeWrapper,
+  pkg-config,
+  sqlite,
+  zstd,
   nixosTests,
   rustPlatform,
   rustc,
@@ -43,7 +46,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "lldap_set_password"
   ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    sqlite
+    zstd
+  ];
+
   postInstall = ''
     wrapProgram $out/bin/lldap \
       --set LLDAP_ASSETS_PATH ${finalAttrs.finalPackage.frontend}
