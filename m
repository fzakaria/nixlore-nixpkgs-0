From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] sbsigntool: make unused-but-set-variable non-fatal for gcc 16
Date: Fri, 24 Jul 2026 15:00:06 +0000
Message-ID: <545260.patch.fb7e01a3b646@nixpkgs.nixlore.dev>
In-Reply-To: <545260@nixpkgs.nixlore.dev>
References: <545260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545260/commits/fb7e01a3b6468d5d472e4a43810640cf765f7c4f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since sbsigntool builds with -Werror by default, and gcc 16's unused
variable analysis is better than previous versions, this causes a build
failure.
---
 pkgs/by-name/sb/sbsigntool/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sb/sbsigntool/package.nix b/pkgs/by-name/sb/sbsigntool/package.nix
index 4721ada70681..f0031367fea8 100644
--- a/pkgs/by-name/sb/sbsigntool/package.nix
+++ b/pkgs/by-name/sb/sbsigntool/package.nix
@@ -61,6 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
     automake --add-missing -Wno-portability
   '';
 
+  # GCC 16's unused variable analysis is more advanced, leading to a build
+  # failure since sbsigntool builds with -Wno-error.
+  configureFlags = [ "CFLAGS=-Wno-error=unused-but-set-variable" ];
+
   makeFlags = [
     "AR=${stdenv.cc.targetPrefix}ar"
   ];
