From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.greenlet: fix loongarch64-linux build
Date: Tue, 26 Aug 2025 15:50:14 +0000
Message-ID: <437164.patch.1084d9612d69@nixpkgs.nixlore.dev>
In-Reply-To: <437164@nixpkgs.nixlore.dev>
References: <437164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437164/commits/1084d9612d699068964588aea0d6c1da7573e3fe
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/greenlet/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/greenlet/default.nix b/pkgs/development/python-modules/greenlet/default.nix
index 03638e41377b..bde1bee459cd 100644
--- a/pkgs/development/python-modules/greenlet/default.nix
+++ b/pkgs/development/python-modules/greenlet/default.nix
@@ -37,7 +37,9 @@ let
     ];
 
     # https://github.com/python-greenlet/greenlet/issues/395
-    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isPower64 "-fomit-frame-pointer";
+    env.NIX_CFLAGS_COMPILE = lib.optionalString (
+      stdenv.hostPlatform.isPower64 || stdenv.hostPlatform.isLoongArch64
+    ) "-fomit-frame-pointer";
 
     preCheck = ''
       pushd ${placeholder "out"}/${python.sitePackages}
