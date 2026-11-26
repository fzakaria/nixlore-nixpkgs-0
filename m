From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flac: enable strictDeps
Date: Thu, 26 Nov 2026 17:52:19 +0000
Message-ID: <593740.patch.ce889363ccfb@nixpkgs.nixlore.dev>
In-Reply-To: <593740@nixpkgs.nixlore.dev>
References: <593740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593740/commits/ce889363ccfb74649dcf0ea6585b9ec178e93770
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flac/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
index 432c0bd155c2..b66987c6a075 100644
--- a/pkgs/by-name/fl/flac/package.nix
+++ b/pkgs/by-name/fl/flac/package.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ libogg ];
 
+  strictDeps = true;
+
   cmakeFlags = lib.optionals (!stdenv.hostPlatform.isStatic) [
     "-DBUILD_SHARED_LIBS=ON"
   ];
