From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fido2-manage: remove incorrect and unnecessary cmakeFlags
Date: Tue, 29 Sep 2026 20:53:39 +0000
Message-ID: <568380.patch.d1c5644daef8@nixpkgs.nixlore.dev>
In-Reply-To: <568380@nixpkgs.nixlore.dev>
References: <568380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568380/commits/d1c5644daef8c2630989d8bba3382d7b5c5b2db3
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fido2-manage/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
index 9cd1a5375c2a..8da3bb92d37e 100644
--- a/pkgs/by-name/fi/fido2-manage/package.nix
+++ b/pkgs/by-name/fi/fido2-manage/package.nix
@@ -71,8 +71,6 @@ stdenv.mkDerivation rec {
     libcouchbase
   ];
 
-  cmakeFlags = [ "-USE_PCSC=ON" ];
-
   postPatch = ''
     substituteInPlace ./src/libfido2.pc.in \
       --replace-fail "\''${prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@"
