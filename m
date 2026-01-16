From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] attr: add inline patch comments
Date: Fri, 16 Jan 2026 11:58:54 +0000
Message-ID: <480677.patch.05550b12561e@nixpkgs.nixlore.dev>
In-Reply-To: <480677@nixpkgs.nixlore.dev>
References: <480677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480677/commits/05550b12561eb2654b861eea51f28aed7a5c6418
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To better match the style guide, copy the patch message as a comment
in the nix file.
---
 pkgs/development/libraries/attr/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/attr/default.nix b/pkgs/development/libraries/attr/default.nix
index 046d19925b44..ea471f1e3413 100644
--- a/pkgs/development/libraries/attr/default.nix
+++ b/pkgs/development/libraries/attr/default.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ gettext ];
 
+  # tools/attr.c: Add missing libgen.h include for basename(3)
+  # Fixes compilation issue with musl and modern C99 compilers.
+  # See: https://bugs.gentoo.org/926294
   patches = [ ./musl.patch ];
 
   postPatch = ''
