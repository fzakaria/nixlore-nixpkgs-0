From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mediawiki: users systematically logged out when settings are updated
Date: Wed, 07 Jan 2026 17:04:18 +0000
Message-ID: <476338.c3719850795@nixpkgs.nixlore.dev>
In-Reply-To: <476338@nixpkgs.nixlore.dev>
References: <476338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476338#issuecomment-3719850795
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made this simple-ish patch:
```diff
diff --git a/includes/Installer/DatabaseUpdater.php b/includes/Installer/DatabaseUpdater.php
index 20b32f55f52..3ac701cb5de 100644
--- a/includes/Installer/DatabaseUpdater.php
+++ b/includes/Installer/DatabaseUpdater.php
@@ -1304,10 +1304,10 @@ abstract class DatabaseUpdater {
                // but we know that DELETE is available to us
                $this->output( "Purging caches..." );
 
-               // ObjectCache
+               // ObjectCache (but not sessions)
                $this->db->newDeleteQueryBuilder()
                        ->deleteFrom( 'objectcache' )
-                       ->where( ISQLPlatform::ALL_ROWS )
+                       ->where( "keyname NOT LIKE '%:MWSession:%' OR keyname LIKE '%:%:MWSession:%'" )
                        ->caller( __METHOD__ )
                        ->execute();
```
(the first part is actually a key that is calculated someway. On nixos, it’s "mediawiki", but on the test development setup, it’s "my_wiki". The second OR is here to not persist a key if it somehow contains "MWSession" beyond where its key should be.

Nevertheless, I wonder if not purging the cache it all would be better. Or storing it elsewhere. The default settings used for the development environment uses a dedicated SQLite database (like the other databases) for all its cache. I’ll try to locate someplace I could ask that question on a MediaWiki talk page.
