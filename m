From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halloy: 2026.10 -> 2026.10.1
Date: Wed, 09 Dec 2026 11:16:11 +0000
Message-ID: <599786.patch.62c21a1e62da@nixpkgs.nixlore.dev>
In-Reply-To: <599786@nixpkgs.nixlore.dev>
References: <599786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599786/commits/62c21a1e62dad65ce20013b19aa367dc2afcc084
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Halloy from 2026.10 to 2026.10.1 with the new release containing
support for X25519MLKEM768 for the first type.

Because of the PQ-TLS cipher support, I would argue that a backport is
justified, given the recent accelerated pace in terms of PQ deployment
and the fact that certain services, including my own IRC bouncer, are
now hybrid-PQ only for authentication, making this patch required for
continued use.
---
 pkgs/by-name/ha/halloy/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index dbea6f7c9543..dc3671348030 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -7,7 +7,6 @@
   libxkbcommon,
   makeBinaryWrapper,
   nix-update-script,
-  openssl,
   sqlite,
   pkg-config,
   rustPlatform,
@@ -19,6 +18,7 @@
   libxcb,
   alsa-lib,
   zstd,
+  aws-lc,
 
   # Halloy comes with native support for a Tor proxy using Arti
   # https://halloy.chat/configuration/proxy#tor
@@ -27,16 +27,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "halloy";
-  version = "2026.10";
+  version = "2026.10.1";
 
   src = fetchFromGitHub {
     owner = "squidowl";
     repo = "halloy";
     tag = finalAttrs.version;
-    hash = "sha256-DgyS7uoLxXoH7NkcEohW9xbuWnm6VBbjIODBW3IGSUA=";
+    hash = "sha256-A+Nu/5mQtUAdPoyZVN2+9gvt9qaPC9GZ7F8/GHHocQg=";
   };
 
-  cargoHash = "sha256-S/6JHaAbT6aylj9qx40YEiMpN7Am8RFy2EpoYkbaWl4=";
+  cargoHash = "sha256-ug4NNP9DcS5mRvv19qsiwcHBYeNpJcGvr60pYklF+gU=";
 
   buildFeatures = lib.optional withTor "tor";
 
@@ -47,8 +47,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    openssl
     sqlite
+    aws-lc
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
