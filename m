From: "Erik Jensen" <erikjensen@rkjnsn.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] afsctool: fetch submodules to enable LZFSE
Date: Sun, 31 May 2026 19:17:18 +0000
Message-ID: <526464.patch.c3deca82ebb7@nixpkgs.nixlore.dev>
In-Reply-To: <526464@nixpkgs.nixlore.dev>
References: <526464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526464/commits/c3deca82ebb7080b34aef27a0578e9b8b5175075
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

afsctool pulls in Apple's open-source LZFSE and LZVN code via a submodule. Without it, only zlib is supported.
---
 pkgs/by-name/af/afsctool/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/af/afsctool/package.nix b/pkgs/by-name/af/afsctool/package.nix
index 526b11ade2fb..2879be3d1ab9 100644
--- a/pkgs/by-name/af/afsctool/package.nix
+++ b/pkgs/by-name/af/afsctool/package.nix
@@ -17,7 +17,12 @@ stdenv.mkDerivation rec {
     owner = "RJVB";
     repo = "afsctool";
     tag = "v${version}";
-    hash = "sha256-cZ0P9cygj+5GgkDRpQk7P9z8zh087fpVfrYXMRRVUAI=";
+    fetchSubmodules = true;
+    gitConfigFile = builtins.toFile "gitconfig" ''
+      [url "https://github.com/"]
+      insteadOf = "git://github.com/"
+    '';
+    hash = "sha256-irWPQnnV5mHZS7pw9PAWp6MO/3MahKaOIZCr6awcwEg=";
   };
 
   cmakeFlags = [
