From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: Include nasm only when targeting x86 arch
Date: Thu, 26 Nov 2026 23:33:15 +0000
Message-ID: <593902.patch.5616aa272e76@nixpkgs.nixlore.dev>
In-Reply-To: <593902@nixpkgs.nixlore.dev>
References: <593902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593902/commits/5616aa272e76aefb99ffd51a4eadf770c622ac66
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NASM is an x86-targeting assembler.
---
 pkgs/by-name/ce/ceph/ceph.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
index 7f0a51e8195e..c39c3db73072 100644
--- a/pkgs/by-name/ce/ceph/ceph.nix
+++ b/pkgs/by-name/ce/ceph/ceph.nix
@@ -158,7 +158,6 @@ stdenv.mkDerivation {
     git
     makeWrapper
     libtool # used e.g. for `qatlib_ext`
-    nasm
     pkg-config
     ceph-python-env
     ceph-python-env.pkgs.python # for the toPythonPath function
@@ -168,6 +167,9 @@ stdenv.mkDerivation {
     # for building docs/man-pages presumably
     doxygen
     graphviz
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isx86 [
+    nasm
   ];
 
   buildInputs =
