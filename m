From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/61] rstudio: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:33 +0000
Message-ID: <447364.patch.1a0918ae7784@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/1a0918ae778491fa891720d9d1a705eaac6aecc6
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rstudio/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
index 94ee478ea25f..510a1a39eebb 100644
--- a/pkgs/by-name/rs/rstudio/package.nix
+++ b/pkgs/by-name/rs/rstudio/package.nix
@@ -24,7 +24,6 @@
   yarnConfigHook,
   zip,
 
-  apple-sdk_11,
   boost187,
   electron_37,
   fontconfig,
@@ -160,9 +159,6 @@ stdenv.mkDerivation rec {
     soci
     sqlite.dev
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_11
-  ]
   ++ lib.optionals (!server) [
     fontconfig
   ]
