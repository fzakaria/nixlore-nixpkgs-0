From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/mediawiki: users systematically logged out when settings are updated
Date: Fri, 02 Jan 2026 19:22:11 +0000
Message-ID: <476338.c3706072689@nixpkgs.nixlore.dev>
In-Reply-To: <476338@nixpkgs.nixlore.dev>
References: <476338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476338#issuecomment-3706072689
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One possible solution is indeed to create a dedicated cache:
First, running
```sql
CREATE TABLE `mwnix_persistant_cache` (
  `keyname` varbinary(255) NOT NULL DEFAULT '',
  `value` mediumblob DEFAULT NULL,
  `exptime` binary(14) NOT NULL,
  `modtoken` varbinary(17) NOT NULL DEFAULT '00000000000000000',
  `flags` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`keyname`),
  KEY `exptime` (`exptime`)
);
```
to create the table, then adding

```php
$wgObjectCaches["session_db"] = [ 'class' => SqlBagOStuff::class, 'loggroup' => 'SQLBagOStuff', 'tableName' => 'mwnix_persistant_cache' ];
$wgSessionCacheType = "session_db";
```

to make use of it. That looks like quite an intrusive change, thought.

Another solution would be to update the init script to not clear the cache, but clearing the cache on update might be desirable in some case...


Any opinion?
