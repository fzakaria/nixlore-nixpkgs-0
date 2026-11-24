From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libblake3: enable strictDeps
Date: Tue, 24 Nov 2026 12:30:20 +0000
Message-ID: <592549.patch.53f8fa218a95@nixpkgs.nixlore.dev>
In-Reply-To: <592549@nixpkgs.nixlore.dev>
References: <592549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592549/commits/53f8fa218a95a53f2a3734c4d13d112de103f50c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libblake3/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
index 3c0550a91723..a097a39741f2 100644
--- a/pkgs/by-name/li/libblake3/package.nix
+++ b/pkgs/by-name/li/libblake3/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     onetbb
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     (lib.cmakeBool "BLAKE3_USE_TBB" useTBB)
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
