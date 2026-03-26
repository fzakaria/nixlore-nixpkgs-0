From: "Jakuzure" <shin@posteo.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certinfo: set version via ldflags and drop stale libx11 input
Date: Thu, 26 Mar 2026 08:01:37 +0000
Message-ID: <503639.patch.d23ca67c2f2d@nixpkgs.nixlore.dev>
In-Reply-To: <503639@nixpkgs.nixlore.dev>
References: <503639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503639/commits/d23ca67c2f2dfd1f8c058669fca47c04c716e71d
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certinfo/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ce/certinfo/package.nix b/pkgs/by-name/ce/certinfo/package.nix
index 2a7c06bb7c87..f442ff5b503d 100644
--- a/pkgs/by-name/ce/certinfo/package.nix
+++ b/pkgs/by-name/ce/certinfo/package.nix
@@ -3,7 +3,6 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  libx11,
 }:
 
 buildGoModule (finalAttrs: {
@@ -17,10 +16,9 @@ buildGoModule (finalAttrs: {
     sha256 = "sha256-2Feb2+7UJ+39waO9rFyT3ZDlEdS5s3uLuxUiDh4iuJE=";
   };
 
-  # clipboard functionality not working on Darwin
-  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libx11 ];
+  ldflags = [
+    "-X main.Version=${finalAttrs.version}"
+  ];
 
   vendorHash = null;
 
