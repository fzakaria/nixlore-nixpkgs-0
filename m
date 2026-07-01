From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usrsctp: make unused-but-set-variable non-fatal for gcc 16
Date: Wed, 01 Jul 2026 11:52:30 +0000
Message-ID: <537391.patch.c249d818530c@nixpkgs.nixlore.dev>
In-Reply-To: <537391@nixpkgs.nixlore.dev>
References: <537391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537391/commits/c249d818530c629aa1bb63d047cd64eed32002e9
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since usrsctp builds with -Werror by default, and gcc 16's unused
variable analysis is better than previous versions, this causes a build
failure. a fix for this particular variable has been submitted upstream,
but this is sufficient in the interim.
---
 pkgs/by-name/us/usrsctp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/us/usrsctp/package.nix b/pkgs/by-name/us/usrsctp/package.nix
index 760e0f5a70d7..a5342203305a 100644
--- a/pkgs/by-name/us/usrsctp/package.nix
+++ b/pkgs/by-name/us/usrsctp/package.nix
@@ -38,6 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  # GCC 16's unused variable analysis is more advanced, leading to a build
+  # failure since usrsctp builds with -Werror.
+  # https://github.com/sctplab/usrsctp/pull/744
+  cmakeFlags = [ (lib.cmakeFeature "CMAKE_C_FLAGS" "-Wno-error=unused-but-set-variable") ];
+
   # https://github.com/sctplab/usrsctp/issues/662
   postPatch = ''
     substituteInPlace usrsctplib/CMakeLists.txt \
