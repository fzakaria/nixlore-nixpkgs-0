From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] librist: fix darwin build
Date: Mon, 28 Sep 2026 12:54:36 +0000
Message-ID: <567863.patch.db264f2d396f@nixpkgs.nixlore.dev>
In-Reply-To: <567863@nixpkgs.nixlore.dev>
References: <567863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567863/commits/db264f2d396f14d5ce31bd8e0e2aeb4d69251501
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/346613734/step/6/log
---
 pkgs/by-name/li/librist/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librist/package.nix b/pkgs/by-name/li/librist/package.nix
index 21d163f974d5..918743e08e8f 100644
--- a/pkgs/by-name/li/librist/package.nix
+++ b/pkgs/by-name/li/librist/package.nix
@@ -35,7 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # glibc 2.43 C23 const-preserving strchr/strstr macros
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+  };
 
   buildInputs = [
     cjson
