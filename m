From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] net-cpp: Disable -Werror
Date: Tue, 20 Oct 2026 14:07:07 +0000
Message-ID: <576421.patch.c7cb37abe86a@nixpkgs.nixlore.dev>
In-Reply-To: <576421@nixpkgs.nixlore.dev>
References: <576421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576421/commits/c7cb37abe86a9e2b526591378d5d34d0c5c80d7c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New deprecations in Boost 1.90, needs adjustment upstream.
---
 pkgs/by-name/ne/net-cpp/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/net-cpp/package.nix b/pkgs/by-name/ne/net-cpp/package.nix
index 0befac7ca6c2..ed512636724d 100644
--- a/pkgs/by-name/ne/net-cpp/package.nix
+++ b/pkgs/by-name/ne/net-cpp/package.nix
@@ -74,7 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    (lib.cmakeBool "ENABLE_WERROR" true)
+    # https://gitlab.com/ubports/development/core/lib-cpp/net-cpp/-/work_items/7
+    (lib.cmakeBool "ENABLE_WERROR" false)
   ];
 
   env.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
