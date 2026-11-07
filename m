From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nickel: fix build with system libs
Date: Sat, 07 Nov 2026 20:54:29 +0000
Message-ID: <584683.patch.4bab073cc6c0@nixpkgs.nixlore.dev>
In-Reply-To: <584683@nixpkgs.nixlore.dev>
References: <584683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584683/commits/4bab073cc6c0669c8116767e90e7a493eb898086
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ni/nickel/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
index 24c86d39b2a1..fb3691331116 100644
--- a/pkgs/by-name/ni/nickel/package.nix
+++ b/pkgs/by-name/ni/nickel/package.nix
@@ -6,6 +6,7 @@
   python3,
   gitMinimal,
   versionCheckHook,
+  oniguruma,
   pkg-config,
   nixVersions,
   nix-update-script,
@@ -36,12 +37,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     python3
     gitMinimal
-  ]
-  ++ lib.optionals enableNixImport [
     pkg-config
   ];
 
-  buildInputs = lib.optionals enableNixImport [
+  buildInputs = [
+    oniguruma
+  ]
+  ++ lib.optionals enableNixImport [
     nixVersions.nix_2_34
     boost
   ];
