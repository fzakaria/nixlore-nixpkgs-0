From: =?utf-8?q?Leon_Schwarz=C3=A4ugl?= <leon.schwarzaeugl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opensaml-cpp: fix build for x86_64-linux
Date: Thu, 21 May 2026 20:10:25 +0000
Message-ID: <522781.patch.90d53229ffaf@nixpkgs.nixlore.dev>
In-Reply-To: <522781@nixpkgs.nixlore.dev>
References: <522781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522781/commits/90d53229ffaf0c6fe489e7e22b6fb198489b4d66
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensaml-cpp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opensaml-cpp/package.nix b/pkgs/by-name/op/opensaml-cpp/package.nix
index 04666474979c..c024baf4cd70 100644
--- a/pkgs/by-name/op/opensaml-cpp/package.nix
+++ b/pkgs/by-name/op/opensaml-cpp/package.nix
@@ -37,7 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  configureFlags = [ "--with-xmltooling=${xml-tooling-c}" ];
+  configureFlags = [
+    "--with-boost=${boost.dev}"
+    "--with-xmltooling=${xml-tooling-c}"
+  ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-std=c++14";
 
