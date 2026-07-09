From: "zinzilulo" <214774502+zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] gnatcoll-*: avoid stdenv SDK
Date: Thu, 09 Jul 2026 10:25:18 +0000
Message-ID: <539937.patch.92a132aa156f@nixpkgs.nixlore.dev>
In-Reply-To: <539937@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937/commits/92a132aa156f7db3e2c1586cd1fd9364f1d4360d
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use stdenvNoCC so gnatcoll-* use the SDK provided by GNAT.
---
 pkgs/development/ada-modules/gnatcoll/bindings.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ada-modules/gnatcoll/bindings.nix b/pkgs/development/ada-modules/gnatcoll/bindings.nix
index a370cc5f015e..2d5d34e3da57 100644
--- a/pkgs/development/ada-modules/gnatcoll/bindings.nix
+++ b/pkgs/development/ada-modules/gnatcoll/bindings.nix
@@ -1,5 +1,5 @@
 {
-  stdenv,
+  stdenvNoCC,
   lib,
   fetchFromGitHub,
   gnat,
@@ -34,7 +34,7 @@ let
   };
 in
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "gnatcoll-${component}";
   version = "25.0.0";
 
