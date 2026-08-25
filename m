From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsepol: fix cross compilation from Darwin
Date: Tue, 25 Aug 2026 01:03:07 +0000
Message-ID: <556269.patch.feac2fc912e6@nixpkgs.nixlore.dev>
In-Reply-To: <556269@nixpkgs.nixlore.dev>
References: <556269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556269/commits/feac2fc912e6e14ecec7199afc37ed7e33e25d12
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OS overrides `uname` based detection of target platform that doesn't
work when building darwin -> linux.
---
 pkgs/by-name/li/libsepol/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libsepol/package.nix b/pkgs/by-name/li/libsepol/package.nix
index cefaad72d6ca..a81941faaf6c 100644
--- a/pkgs/by-name/li/libsepol/package.nix
+++ b/pkgs/by-name/li/libsepol/package.nix
@@ -35,7 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isStatic [
     "DISABLE_SHARED=y"
-  ];
+  ]
+  ++
+    lib.optionals (stdenv.buildPlatform.parsed.kernel.name != stdenv.hostPlatform.parsed.kernel.name)
+      [
+        "OS=${if stdenv.hostPlatform.isDarwin then "Darwin" else "Linux"}"
+      ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error";
 
