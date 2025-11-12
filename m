From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gerrit: Use stdenvNoCC instead of stdenv to build package
Date: Wed, 12 Nov 2025 21:37:08 +0000
Message-ID: <461051.patch.25444f605d01@nixpkgs.nixlore.dev>
In-Reply-To: <461051@nixpkgs.nixlore.dev>
References: <461051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461051/commits/25444f605d01e4ff7f9e92a80638da066ee2841e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A C compiler is not needed in order to build Gerrit. So use stdenvNoCC
instead.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ge/gerrit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerrit/package.nix b/pkgs/by-name/ge/gerrit/package.nix
index 7aeadaa219a4..f6071285086e 100644
--- a/pkgs/by-name/ge/gerrit/package.nix
+++ b/pkgs/by-name/ge/gerrit/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   gitUpdater,
   nixosTests,
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "gerrit";
   version = "3.12.3";
 
