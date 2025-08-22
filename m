From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/librenms: load extra extensions in php used for setup and cron
Date: Fri, 22 Aug 2025 20:17:23 +0000
Message-ID: <435715.c3215513042@nixpkgs.nixlore.dev>
In-Reply-To: <435715@nixpkgs.nixlore.dev>
References: <435715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435715#issuecomment-3215513042
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the NixOS Test succeeds, but now it seems like that each PHP call produces many log lines with warnings that some modules are already loaded. Is that really what we want?

```
vm-test-run-librenms> librenms # [   20.840438] librenms-setup-start[1162]: Cannot load Zend OPcache - it was already loaded
vm-test-run-librenms> librenms # [   20.897241] librenms-setup-start[1162]: PHP Warning:  Module "bcmath" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.898341] librenms-setup-start[1162]: PHP Warning:  Module "calendar" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.899266] librenms-setup-start[1162]: PHP Warning:  Module "curl" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.900169] librenms-setup-start[1162]: PHP Warning:  Module "ctype" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.901059] librenms-setup-start[1162]: PHP Warning:  Module "dom" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.901985] librenms-setup-start[1162]: PHP Warning:  Module "exif" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.904155] librenms-setup-start[1162]: PHP Warning:  Module "fileinfo" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.905232] librenms-setup-start[1162]: PHP Warning:  Module "filter" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.906163] librenms-setup-start[1162]: PHP Warning:  Module "ftp" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.907028] librenms-setup-start[1162]: PHP Warning:  Module "gd" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.907866] librenms-setup-start[1162]: PHP Warning:  Module "gettext" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.908754] librenms-setup-start[1162]: PHP Warning:  Module "gmp" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.909607] librenms-setup-start[1162]: PHP Warning:  Module "iconv" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.910483] librenms-setup-start[1162]: PHP Warning:  Module "intl" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.911372] librenms-setup-start[1162]: PHP Warning:  Module "ldap" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.912298] librenms-setup-start[1162]: PHP Warning:  Module "mbstring" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.913225] librenms-setup-start[1162]: PHP Warning:  Module "mysqlnd" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.916387] librenms-setup-start[1162]: PHP Warning:  Module "mysqli" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.917311] librenms-setup-start[1162]: PHP Warning:  Module "openssl" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.918216] librenms-setup-start[1162]: PHP Warning:  Module "pcntl" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.919094] librenms-setup-start[1162]: PHP Warning:  Module "PDO" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.919935] librenms-setup-start[1162]: PHP Warning:  Module "pdo_mysql" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.920841] librenms-setup-start[1162]: PHP Warning:  Module "PDO_ODBC" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.921743] librenms-setup-start[1162]: PHP Warning:  Module "pdo_pgsql" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.922649] librenms-setup-start[1162]: PHP Warning:  Module "pdo_sqlite" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.923558] librenms-setup-start[1162]: PHP Warning:  Module "pgsql" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.926415] librenms-setup-start[1162]: PHP Warning:  Module "posix" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.927319] librenms-setup-start[1162]: PHP Warning:  Module "readline" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.928285] librenms-setup-start[1162]: PHP Warning:  Module "session" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.929284] librenms-setup-start[1162]: PHP Warning:  Module "SimpleXML" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.930213] librenms-setup-start[1162]: PHP Warning:  Module "sockets" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.931210] librenms-setup-start[1162]: PHP Warning:  Module "soap" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.932077] librenms-setup-start[1162]: PHP Warning:  Module "sodium" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.932937] librenms-setup-start[1162]: PHP Warning:  Module "sysvsem" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.933821] librenms-setup-start[1162]: PHP Warning:  Module "sqlite3" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.935553] librenms-setup-start[1162]: PHP Warning:  Module "tokenizer" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.936794] librenms-setup-start[1162]: PHP Warning:  Module "xmlreader" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.937740] librenms-setup-start[1162]: PHP Warning:  Module "xmlwriter" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.938651] librenms-setup-start[1162]: PHP Warning:  Module "zip" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.939515] librenms-setup-start[1162]: PHP Warning:  Module "zlib" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   20.940383] librenms-setup-start[1162]: PHP Warning:  Module "memcached" is already loaded in Unknown on line 0
```
