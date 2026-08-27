From: "nolight132" <contact@nolight.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numen: disable tests on darwin
Date: Thu, 27 Aug 2026 11:11:09 +0000
Message-ID: <557021.patch.0c02e0ad08b6@nixpkgs.nixlore.dev>
In-Reply-To: <557021@nixpkgs.nixlore.dev>
References: <557021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557021/commits/0c02e0ad08b6340f1b68a086a577313081f529e8
X-GitHub-Login: nolight132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vendored date library locates the zoneinfo directory by resolving
/etc/localtime, which the macOS build sandbox does not provide, so 45 of
77 tests fail with "discover_tz_dir failed". The library itself builds
and links on aarch64-darwin.
---
 pkgs/by-name/nu/numen/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/numen/package.nix b/pkgs/by-name/nu/numen/package.nix
index 056b9d291c9f..a5f4039d62ca 100644
--- a/pkgs/by-name/nu/numen/package.nix
+++ b/pkgs/by-name/nu/numen/package.nix
@@ -34,7 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_SYSTEM_CATCH" true)
   ];
 
-  doCheck = true;
+  # needs /etc/localtime
+  doCheck = !stdenv.hostPlatform.isDarwin;
   checkInputs = [ catch2_3 ];
 
   meta = {
