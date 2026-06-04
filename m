From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitte: init at 0.6.1
Date: Thu, 04 Jun 2026 17:38:25 +0000
Message-ID: <524465.c4624673162@nixpkgs.nixlore.dev>
In-Reply-To: <524465@nixpkgs.nixlore.dev>
References: <524465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524465#issuecomment-4624673162
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice!

you could also add an update script.

It could already be used to upgrade gitte to 0.6.1
```patch
commit 87bba8d7bc55b50eabea7e6cf3cb118bf9227709
Author: Dyego Aurélio <dyegoaurelio@gmail.com>
Date:   Thu Jun 4 14:35:53 2026 -0300

    gitte: add update script

diff --git a/pkgs/by-name/gi/gitte/package.nix b/pkgs/by-name/gi/gitte/package.nix
index a997b93f97bc..db30f4adc154 100644
--- a/pkgs/by-name/gi/gitte/package.nix
+++ b/pkgs/by-name/gi/gitte/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromCodeberg,
+  nix-update-script,
   meson,
   ninja,
   pkg-config,
@@ -61,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://codeberg.org/ckruse/Gitte";
     mainProgram = "gitte";
```
