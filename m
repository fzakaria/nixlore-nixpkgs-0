From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libcdio-paranoia: fix Darwin build by setting `CFLAGS=-std=gnu17`
Date: Sun, 26 Apr 2026 10:01:52 +0000
Message-ID: <513650.patch.a7e19c9a6d3f@nixpkgs.nixlore.dev>
In-Reply-To: <513650@nixpkgs.nixlore.dev>
References: <513650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513650/commits/a7e19c9a6d3f3c1f2a420233e6c92198ed4b50f7
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This regressed due to the autoconf update (tracked in #511329). It
should fix #513465.
---
 pkgs/by-name/li/libcdio-paranoia/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcdio-paranoia/package.nix b/pkgs/by-name/li/libcdio-paranoia/package.nix
index 661e3d04e89a..e038b76cd8f0 100644
--- a/pkgs/by-name/li/libcdio-paranoia/package.nix
+++ b/pkgs/by-name/li/libcdio-paranoia/package.nix
@@ -30,7 +30,10 @@ stdenv.mkDerivation (finalAttrs: {
     libiconv
   ];
 
-  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-ld-version-script" ];
+  configureFlags = [
+    "CFLAGS=-std=gnu17"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-ld-version-script" ];
 
   meta = {
     description = "CD paranoia on top of libcdio";
