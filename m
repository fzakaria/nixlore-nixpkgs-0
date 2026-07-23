From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] thc-hydra: remove gtk 2 support
Date: Thu, 23 Jul 2026 02:13:05 +0000
Message-ID: <544746.patch.69ce33021c5a@nixpkgs.nixlore.dev>
In-Reply-To: <544746@nixpkgs.nixlore.dev>
References: <544746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544746/commits/69ce33021c5aac61a928149c2dcccd0902340ba6
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk 2 is unmaintained upstream and is being removed from Nixpkgs where
possible. gtk 2 being disabled is already the default, so there's little
reason to keep the support around.
---
 pkgs/by-name/th/thc-hydra/package.nix | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/pkgs/by-name/th/thc-hydra/package.nix b/pkgs/by-name/th/thc-hydra/package.nix
index 4e8abd6bb1ba..80b92eb23e03 100644
--- a/pkgs/by-name/th/thc-hydra/package.nix
+++ b/pkgs/by-name/th/thc-hydra/package.nix
@@ -11,10 +11,6 @@
   libmysqlclient,
   libpq,
   samba,
-  withGUI ? false,
-  makeWrapper,
-  pkg-config,
-  gtk2,
 }:
 
 stdenv.mkDerivation rec {
@@ -43,11 +39,6 @@ stdenv.mkDerivation rec {
         --replace-fail "-lcurses" "-lncurses"
     '';
 
-  nativeBuildInputs = lib.optionals withGUI [
-    pkg-config
-    makeWrapper
-  ];
-
   buildInputs = [
     zlib
     openssl
@@ -58,18 +49,12 @@ stdenv.mkDerivation rec {
     libmysqlclient
     libpq
     samba
-  ]
-  ++ lib.optional withGUI gtk2;
+  ];
 
   enableParallelBuilding = true;
 
   env.DATADIR = "/share/${pname}";
 
-  postInstall = lib.optionalString withGUI ''
-    wrapProgram $out/bin/xhydra \
-      --add-flags --hydra-path --add-flags "$out/bin/hydra"
-  '';
-
   meta = {
     description = "Very fast network logon cracker which support many different services";
     homepage = "https://github.com/vanhauser-thc/thc-hydra"; # https://www.thc.org/
