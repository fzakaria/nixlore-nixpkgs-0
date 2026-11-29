From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiredtiger: fix build
Date: Sun, 29 Nov 2026 11:14:25 +0000
Message-ID: <594982.patch.a3c0d48265ec@nixpkgs.nixlore.dev>
In-Reply-To: <594982@nixpkgs.nixlore.dev>
References: <594982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594982/commits/a3c0d48265ec5e9643231e245802f81c47fd8e27
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiredtiger/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wiredtiger/package.nix b/pkgs/by-name/wi/wiredtiger/package.nix
index cf63d5449226..71f7cd2f6190 100644
--- a/pkgs/by-name/wi/wiredtiger/package.nix
+++ b/pkgs/by-name/wi/wiredtiger/package.nix
@@ -44,7 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-array-bounds";
+  env.NIX_CFLAGS_COMPILE = ''
+    -Wno-array-bounds
+    -Wno-implicit-function-declaration
+  '';
 
   passthru.updateScript = nix-update-script { };
 
