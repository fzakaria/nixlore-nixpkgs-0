From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] libev: fix cygwin build
Date: Tue, 30 Sep 2025 16:25:05 +0000
Message-ID: <447520.patch.b61f4fa24cef@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/b61f4fa24cefc89e1d66b86c262f4ff329f9ec40
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libev/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libev/package.nix b/pkgs/by-name/li/libev/package.nix
index 86462cc5380f..deeb6333ed6e 100644
--- a/pkgs/by-name/li/libev/package.nix
+++ b/pkgs/by-name/li/libev/package.nix
@@ -5,7 +5,8 @@
   fetchpatch,
   updateAutotoolsGnuConfigScriptsHook,
   # Note: -static hasn’t work on darwin
-  static ? with stdenv.hostPlatform; isStatic && !isDarwin,
+  # cygwin requires libtool -no-undefined for shared
+  static ? with stdenv.hostPlatform; (isStatic && !isDarwin) || isCygwin,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
