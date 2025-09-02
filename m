From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtk: switch to libpq
Date: Tue, 02 Sep 2025 20:49:29 +0000
Message-ID: <439715.patch.90136e90252d@nixpkgs.nixlore.dev>
In-Reply-To: <439715@nixpkgs.nixlore.dev>
References: <439715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439715/commits/90136e90252dea46afe8384c945a08aebe878e9a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consumers who only need libpq, should use `libpq` to reduce the number
of rebuilds for `postgresql`. Otherwise we might have too many rebuilds
to get minor updates for PostgreSQL straight into master.
---
 pkgs/development/libraries/vtk/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index ac9b3aabec17..c3bf478fb471 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -54,7 +54,7 @@
   openvdb,
   c-blosc,
   unixODBC,
-  postgresql,
+  libpq,
   libmysqlclient,
   ffmpeg,
   libjpeg,
@@ -174,7 +174,7 @@ stdenv.mkDerivation (finalAttrs: {
     imath
     c-blosc
     unixODBC
-    postgresql
+    libpq
     libmysqlclient
     ffmpeg
     opencascade-occt
