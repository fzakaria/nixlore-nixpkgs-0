From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/librenms: load extra extensions in php used for setup and cron
Date: Thu, 21 Aug 2025 23:52:27 +0000
Message-ID: <435715.patch.766f3aecbb58@nixpkgs.nixlore.dev>
In-Reply-To: <435715@nixpkgs.nixlore.dev>
References: <435715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435715/commits/766f3aecbb58eafd0ce810e854a563b186381d77
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise you a warning that eg. opcache could not be loaded which can be misleading.

> PHP Warning:  Failed loading Zend extension 'opcache' (tried: /nix/store/2zh2rhn7by8jidgd6qsrkn5007sd775j-php-8.2.29/lib/php/extensions/opcache (/nix/store/2zh2rhn7by8jidgd6qsrkn5007sd775j-php-8.2.29/lib/php/extensions/opcache: cannot open shared object file: No such file or directory), /nix/store/2zh2rhn7by8jidgd6qsrkn5007sd775j-php-8.2.29/lib/php/extensions/opcache.so (/nix/store/2zh2rhn7by8jidgd6qsrkn5007sd775j-php-8.2.29/lib/php/extensions/opcache.so: cannot open shared object file: No such file or directory)) in Unknown on line 0
---
 nixos/modules/services/monitoring/librenms.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index ef3593cf038c..48af17295682 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -31,7 +31,7 @@ let
         passAsFile = [ "phpOptions" ];
       }
       ''
-        cat $phpPackage/etc/php.ini $phpOptionsPath > $out
+        cat $phpPackage/lib/php.ini $phpPackage/etc/php.ini $phpOptionsPath > $out
       '';
 
   artisanWrapper = pkgs.writeShellScriptBin "librenms-artisan" ''
