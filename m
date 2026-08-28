From: "nolight132" <contact@nolight.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] numen: disable tests on darwin
Date: Fri, 28 Aug 2026 23:54:45 +0000
Message-ID: <557555.patch.8928bb7aefb5@nixpkgs.nixlore.dev>
In-Reply-To: <557555@nixpkgs.nixlore.dev>
References: <557555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557555/commits/8928bb7aefb57f2a1eafc2ae18c9c0ef1c563f8c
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
