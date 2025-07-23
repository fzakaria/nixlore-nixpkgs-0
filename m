From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.llhttp: fix build
Date: Wed, 23 Jul 2025 07:27:06 +0000
Message-ID: <427670.patch.2487fb86b996@nixpkgs.nixlore.dev>
In-Reply-To: <427670@nixpkgs.nixlore.dev>
References: <427670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427670/commits/2487fb86b996540b9f2431be1fe9c31259a4b62f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables building static libraries for llhttp. Keeping the shared lib
flags unconditional looks odd, but still doesn't build them on
pkgsStatic, so all good.
---
 pkgs/by-name/ll/llhttp/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llhttp/package.nix b/pkgs/by-name/ll/llhttp/package.nix
index e1e34082491f..2a3363269b7f 100644
--- a/pkgs/by-name/ll/llhttp/package.nix
+++ b/pkgs/by-name/ll/llhttp/package.nix
@@ -28,9 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-  ];
+  cmakeFlags =
+    [
+      "-DBUILD_SHARED_LIBS=ON"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isStatic) [
+      "-DBUILD_STATIC_LIBS=ON"
+    ];
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version-regex=release/v(.+)" ];
