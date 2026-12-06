From: "crumblingMizzle" <77518303+crumblingMizzle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] libraspberrypi: fix build w/ glibc-2.44
Date: Sun, 06 Dec 2026 17:28:12 +0000
Message-ID: <598381.patch.a138269b29b1@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/a138269b29b100daf89e09455ed220b65a022b42
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libraspberrypi/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libraspberrypi/package.nix b/pkgs/by-name/li/libraspberrypi/package.nix
index b9939b7d4c6e..c1fb2e498af8 100644
--- a/pkgs/by-name/li/libraspberrypi/package.nix
+++ b/pkgs/by-name/li/libraspberrypi/package.nix
@@ -22,7 +22,11 @@ stdenv.mkDerivation {
     pkg-config
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-std=gnu17"
+    # Fix build w/ glibc-2.44
+    "-Wno-error=discarded-qualifiers"
+  ];
 
   cmakeFlags = [
     # -DARM64=ON disables all targets that only build on 32-bit ARM; this allows
