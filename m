From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] stdenv/darwin: include libplist in bootstrap tools
Date: Thu, 29 Oct 2026 06:09:16 +0000
Message-ID: <580394.patch.f5216bc20399@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/f5216bc2039957ca55794f8dcbe7de2078ebb1df
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The community forked sigtool links against libplist.
---
 pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
index ead8343515be..5d49a50c4985 100644
--- a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
@@ -22,6 +22,7 @@
   ld64,
   libffi,
   libiconv,
+  libplist,
   libxml2,
   llvmPackages,
   ncurses,
@@ -180,6 +181,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       # copy sigtool
       cp -d ${getBin darwin.sigtool}/bin/{codesign,sigtool} $out/bin
+      cp -d ${getLib libplist}/lib/libplist*.dylib $out/lib
 
       # tools needed to unpack bootstrap archive
       mkdir -p unpack/bin unpack/lib
