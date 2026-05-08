From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libuiohook: fix build with gcc 15
Date: Fri, 08 May 2026 14:28:01 +0000
Message-ID: <518080.patch.f8637ce0f824@nixpkgs.nixlore.dev>
In-Reply-To: <518080@nixpkgs.nixlore.dev>
References: <518080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518080/commits/f8637ce0f82482c6d2922646c8f410356b3c2929
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libuiohook/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libuiohook/package.nix b/pkgs/by-name/li/libuiohook/package.nix
index 63008f738ad5..7cee3840645d 100644
--- a/pkgs/by-name/li/libuiohook/package.nix
+++ b/pkgs/by-name/li/libuiohook/package.nix
@@ -63,6 +63,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-DENABLE_TEST:BOOL=ON"
   ];
 
+  # Mismatched arg counts in tests break under gcc 15's C23 default.
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-std=gnu17";
+  };
+
   postInstall = ''
     mkdir -p $test/share
     cp ./uiohook_tests $test/share
