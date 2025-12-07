From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] driftnet: fix build
Date: Sun, 07 Dec 2025 19:53:04 +0000
Message-ID: <468764.patch.bb058ee8ec19@nixpkgs.nixlore.dev>
In-Reply-To: <468764@nixpkgs.nixlore.dev>
References: <468764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468764/commits/bb058ee8ec1935059a8d5d502725f34105e9350f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to fail with

    error: initialization of 'unsigned char' from 'void *' makes integer from pointer without a cast
---
 pkgs/by-name/dr/driftnet/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dr/driftnet/package.nix b/pkgs/by-name/dr/driftnet/package.nix
index 7c7fdb19d060..cc9e0a3fc5c9 100644
--- a/pkgs/by-name/dr/driftnet/package.nix
+++ b/pkgs/by-name/dr/driftnet/package.nix
@@ -49,6 +49,8 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";
+
   meta = {
     description = "Watches network traffic, and picks out and displays JPEG and GIF images for display";
     homepage = "https://github.com/deiv/driftnet";
