From: "flo" <devloberto@mail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adminneo: add adminer devenv service compatibility
Date: Wed, 04 Feb 2026 10:36:51 +0000
Message-ID: <486883.patch.83d9d4751bbe@nixpkgs.nixlore.dev>
In-Reply-To: <486883@nixpkgs.nixlore.dev>
References: <486883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486883/commits/83d9d4751bbe8eda4563503c532f296bc0fb8988
X-GitHub-Login: devloberto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warning: Unknown: Failed to open stream: No such file or directory in
Unknown on line 0

Fatal error: Failed opening required
'/nix/store/45nbm2lnc8jsrwrrpyp4pkdzhkrqdx20-adminneo-5.2.1/adminer.php'
(include_path='.:/nix/store/xa439av7i5fxlbz53yj9xvgnhiz1vpm1-php-8.4.15/lib/php')
in Unknown on line 0
---
 pkgs/by-name/ad/adminneo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ad/adminneo/package.nix b/pkgs/by-name/ad/adminneo/package.nix
index 286d5377912d..11ba6981522f 100644
--- a/pkgs/by-name/ad/adminneo/package.nix
+++ b/pkgs/by-name/ad/adminneo/package.nix
@@ -32,6 +32,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp compiled/adminneo-${finalAttrs.version}.php $out/adminneo.php
     # for compatibility
     ln -s adminneo.php $out/index.php
+    ln -s adminneo.php $out/adminer.php
   ''
   + (lib.optionalString installPlugins ''
     cp -r compiled/adminneo-plugins $out/
