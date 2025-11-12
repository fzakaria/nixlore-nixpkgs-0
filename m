From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] redmine: Use stdenvNoCC instead of stdenv to build package
Date: Wed, 12 Nov 2025 21:37:07 +0000
Message-ID: <461051.patch.67282b0ea6d8@nixpkgs.nixlore.dev>
In-Reply-To: <461051@nixpkgs.nixlore.dev>
References: <461051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461051/commits/67282b0ea6d878cb5e9ee750c93cbbb92305ee53
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A C compiler is not needed in order to build Redmine. So use stdenvNoCC
instead.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/re/redmine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redmine/package.nix b/pkgs/by-name/re/redmine/package.nix
index 5677b4b1b1a4..c8a2e797a606 100644
--- a/pkgs/by-name/re/redmine/package.nix
+++ b/pkgs/by-name/re/redmine/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   bundlerEnv,
   ruby_3_3,
@@ -25,7 +25,7 @@ let
     ];
   };
 in
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "redmine";
   inherit version;
 
