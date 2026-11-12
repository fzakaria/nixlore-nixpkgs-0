From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmocka: enable strictDeps, enable structuredAttrs
Date: Thu, 12 Nov 2026 19:09:06 +0000
Message-ID: <587314.patch.517a0a8fc905@nixpkgs.nixlore.dev>
In-Reply-To: <587314@nixpkgs.nixlore.dev>
References: <587314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587314/commits/517a0a8fc905c125138428df2deaebebeff28319
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmocka/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cm/cmocka/package.nix b/pkgs/by-name/cm/cmocka/package.nix
index f2e4e6a38955..c6944631700e 100644
--- a/pkgs/by-name/cm/cmocka/package.nix
+++ b/pkgs/by-name/cm/cmocka/package.nix
@@ -20,12 +20,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  strictDeps = true;
+
   cmakeFlags =
     lib.optional finalAttrs.finalPackage.doCheck "-DUNIT_TESTING=ON"
     ++ lib.optional stdenv.hostPlatform.isStatic "-DBUILD_SHARED_LIBS=OFF";
 
   doCheck = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Lightweight library to simplify and generalize unit tests for C";
     longDescription = ''
