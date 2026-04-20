From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xskat: fix build with gcc15
Date: Mon, 20 Apr 2026 21:27:56 +0000
Message-ID: <511881.patch.0a1a562959ad@nixpkgs.nixlore.dev>
In-Reply-To: <511881@nixpkgs.nixlore.dev>
References: <511881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511881/commits/0a1a562959adceaadc944dc579e62829a0946fa1
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xskat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xs/xskat/package.nix b/pkgs/by-name/xs/xskat/package.nix
index 4aadc81e238e..280ec9da3db3 100644
--- a/pkgs/by-name/xs/xskat/package.nix
+++ b/pkgs/by-name/xs/xskat/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "8ba52797ccbd131dce69b96288f525b0d55dee5de4008733f7a5a51deb831c10";
   };
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-int";
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17 -Wno-implicit-int";
 
   preInstall = ''
     sed -i Makefile \
