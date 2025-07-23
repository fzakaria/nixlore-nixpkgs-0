From: "Ashelyn Dawn" <git@ashen.earth>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mediawiki: update maintenance script usage
Date: Wed, 23 Jul 2025 02:24:27 +0000
Message-ID: <427623.patch.0918d45da948@nixpkgs.nixlore.dev>
In-Reply-To: <427623@nixpkgs.nixlore.dev>
References: <427623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427623/commits/0918d45da948ccbcc81eab645514e6c850146106
X-GitHub-Login: ashen-dawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calling maintenance scripts directly was deprecated in 1.40, so we
should call them via run.php instead

Release notes: https://www.mediawiki.org/wiki/Release_notes/1.40#Upgrading_notes_for_1.40
---
 nixos/modules/services/web-apps/mediawiki.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
index 138c997bd945..ef68bd389368 100644
--- a/nixos/modules/services/web-apps/mediawiki.nix
+++ b/nixos/modules/services/web-apps/mediawiki.nix
@@ -714,7 +714,7 @@ in
         fi
 
         echo "exit( \$this->getPrimaryDB()->tableExists( 'user' ) ? 1 : 0 );" | \
-        ${php}/bin/php ${pkg}/share/mediawiki/maintenance/eval.php --conf ${mediawikiConfig} && \
+        ${php}/bin/php ${pkg}/share/mediawiki/maintenance/run.php eval --conf ${mediawikiConfig} && \
         ${php}/bin/php ${pkg}/share/mediawiki/maintenance/install.php \
           --confpath /tmp \
           --scriptpath / \
