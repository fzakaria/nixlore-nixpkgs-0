From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/25] qt6Packages.futuresql: migrate to finalAttrs
Date: Tue, 20 Oct 2026 11:52:18 +0000
Message-ID: <576368.patch.2b394e39735d@nixpkgs.nixlore.dev>
In-Reply-To: <576368@nixpkgs.nixlore.dev>
References: <576368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576368/commits/2b394e39735ddd1611f150fce6c8d0a4bb75564f
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-opus-4-8
---
 pkgs/development/libraries/futuresql/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/futuresql/default.nix b/pkgs/development/libraries/futuresql/default.nix
index 05e3a86e519b..4f4044d1636b 100644
--- a/pkgs/development/libraries/futuresql/default.nix
+++ b/pkgs/development/libraries/futuresql/default.nix
@@ -5,12 +5,12 @@
   kdePackages,
   qtbase,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "futuresql";
   version = "0.1.1";
 
   src = fetchurl {
-    url = "mirror://kde/stable/futuresql/futuresql-${version}.tar.xz";
+    url = "mirror://kde/stable/futuresql/futuresql-${finalAttrs.version}.tar.xz";
     hash = "sha256-5E7Y1alhizynuimD7ZxfdXLm4KWxmflIaINLccy+vUM=";
   };
 
@@ -23,4 +23,4 @@ stdenv.mkDerivation rec {
 
   # a library, nothing to wrap
   dontWrapQtApps = true;
-}
+})
