From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easytag: fix linux / GCC 15 build
Date: Thu, 08 Jan 2026 08:57:00 +0000
Message-ID: <478006.patch.7a0e05025aa6@nixpkgs.nixlore.dev>
In-Reply-To: <478006@nixpkgs.nixlore.dev>
References: <478006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478006/commits/7a0e05025aa68550e4997404f2b0fdbcd64ddd90
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easytag/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/easytag/package.nix b/pkgs/by-name/ea/easytag/package.nix
index 1f3fb23e165d..a54f365bf1e1 100644
--- a/pkgs/by-name/ea/easytag/package.nix
+++ b/pkgs/by-name/ea/easytag/package.nix
@@ -40,7 +40,12 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  NIX_LDFLAGS = "-lid3tag -lz";
+  env = {
+    NIX_LDFLAGS = "-lid3tag -lz";
+    # Note: this allows id3lib to be found at configure time, and also prevents
+    # compilation errors on Linux (GCC 15). Clang / Darwin seems to be unaffected.
+    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=c17 -Wno-implicit-function-declaration";
+  };
 
   nativeBuildInputs = [
     pkg-config
