From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libconfig: enable __structuredAttrs
Date: Mon, 26 Oct 2026 22:38:18 +0000
Message-ID: <579423.patch.e136d5ddbdb6@nixpkgs.nixlore.dev>
In-Reply-To: <579423@nixpkgs.nixlore.dev>
References: <579423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579423/commits/e136d5ddbdb6b2c60a800f29bde5e34f95180f3f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libconfig/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libconfig/package.nix b/pkgs/by-name/li/libconfig/package.nix
index 26d99990b2d0..934f4307a1d7 100644
--- a/pkgs/by-name/li/libconfig/package.nix
+++ b/pkgs/by-name/li/libconfig/package.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = lib.optionals (!finalAttrs.finalPackage.doCheck) [ "-DBUILD_TESTS:BOOL=OFF" ];
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://hyperrealm.github.io/libconfig/";
     changelog = "https://github.com/hyperrealm/libconfig/blob/v${finalAttrs.version}/ChangeLog";
