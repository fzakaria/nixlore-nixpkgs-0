From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] wireshark: remove obsolete darwinMinVersionHook
Date: Sat, 15 Nov 2025 19:34:19 +0000
Message-ID: <462019.patch.0ef50eb0f6a0@nixpkgs.nixlore.dev>
In-Reply-To: <462019@nixpkgs.nixlore.dev>
References: <462019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462019/commits/0ef50eb0f6a0aee79a0ae4cc164c31467bf811ff
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sniffers/wireshark/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index a80ee39d368d..00364e78ac65 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -9,7 +9,6 @@
   buildPackages,
   c-ares,
   cmake,
-  darwinMinVersionHook,
   fixDarwinDylibNames,
   flex,
   gettext,
@@ -148,8 +147,6 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     gmp
-    # Required by Qt 6
-    (darwinMinVersionHook "12.0")
   ];
 
   strictDeps = true;
