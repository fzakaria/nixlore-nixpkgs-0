From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] x265: limit nasm to x86
Date: Sun, 24 May 2026 03:32:29 +0000
Message-ID: <523529.patch.7e2c2330ce3c@nixpkgs.nixlore.dev>
In-Reply-To: <523529@nixpkgs.nixlore.dev>
References: <523529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523529/commits/7e2c2330ce3cf922e3e81eda90bd2ea22aa22e79
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x265/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index 4a47737d6eaa..e6d5dcc0f7c0 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -76,8 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    nasm
   ]
+  ++ lib.optionals stdenv.hostPlatform.isx86 [ nasm ]
   ++ lib.optionals numaSupport [ numactl ];
 
   cmakeFlags = [
