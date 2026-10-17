From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dislocker: enable doCheck
Date: Sat, 17 Oct 2026 07:50:53 +0000
Message-ID: <575164.patch.363a5c7fbc76@nixpkgs.nixlore.dev>
In-Reply-To: <575164@nixpkgs.nixlore.dev>
References: <575164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575164/commits/363a5c7fbc7681b36f1a672572b0db8b3b1e9fb8
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dislocker/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
index 0b87d8d60c72..8c827b22419d 100644
--- a/pkgs/by-name/di/dislocker/package.nix
+++ b/pkgs/by-name/di/dislocker/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
     mbedtls
   ];
 
+  doCheck = true; # runs some sanity checks against crypto library bindings
+
   env.CFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-DFUSE_DARWIN_ENABLE_EXTENSIONS=0";
 
   passthru.updateScript = nix-update-script {
