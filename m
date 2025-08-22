From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/librenms: load extra extensions in php used for setup and cron
Date: Fri, 22 Aug 2025 23:31:14 +0000
Message-ID: <435715.c3215942430@nixpkgs.nixlore.dev>
In-Reply-To: <435715@nixpkgs.nixlore.dev>
References: <435715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435715#issuecomment-3215942430
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same problem still occurs in the VM Test:
```
vm-test-run-librenms> librenms # [   41.298607] librenms-setup-start[1285]: Cannot load Zend OPcache - it was already loaded
vm-test-run-librenms> librenms # [   41.394116] librenms-setup-start[1285]: PHP Warning:  Module "bcmath" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.395559] librenms-setup-start[1285]: PHP Warning:  Module "calendar" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.396849] librenms-setup-start[1285]: PHP Warning:  Module "curl" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.398026] librenms-setup-start[1285]: PHP Warning:  Module "ctype" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.399122] librenms-setup-start[1285]: PHP Warning:  Module "dom" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.400177] librenms-setup-start[1285]: PHP Warning:  Module "exif" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.401276] librenms-setup-start[1285]: PHP Warning:  Module "fileinfo" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.403137] librenms-setup-start[1285]: PHP Warning:  Module "filter" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.404249] librenms-setup-start[1285]: PHP Warning:  Module "ftp" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.405358] librenms-setup-start[1285]: PHP Warning:  Module "gd" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.406429] librenms-setup-start[1285]: PHP Warning:  Module "gettext" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.407539] librenms-setup-start[1285]: PHP Warning:  Module "gmp" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.408740] librenms-setup-start[1285]: PHP Warning:  Module "iconv" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.410254] librenms-setup-start[1285]: PHP Warning:  Module "intl" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.419281] librenms-setup-start[1285]: PHP Warning:  Module "ldap" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.426423] librenms-setup-start[1285]: PHP Warning:  Module "mbstring" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.429504] librenms-setup-start[1285]: PHP Warning:  Module "mysqlnd" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.432210] librenms-setup-start[1285]: PHP Warning:  Module "mysqli" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.435093] librenms-setup-start[1285]: PHP Warning:  Module "openssl" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.436558] librenms-setup-start[1285]: PHP Warning:  Module "pcntl" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.437919] librenms-setup-start[1285]: PHP Warning:  Module "PDO" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.439126] librenms-setup-start[1285]: PHP Warning:  Module "pdo_mysql" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.440325] librenms-setup-start[1285]: PHP Warning:  Module "PDO_ODBC" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.441451] librenms-setup-start[1285]: PHP Warning:  Module "pdo_pgsql" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.442569] librenms-setup-start[1285]: PHP Warning:  Module "pdo_sqlite" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.456660] librenms-setup-start[1285]: PHP Warning:  Module "pgsql" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.460320] librenms-setup-start[1285]: PHP Warning:  Module "posix" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.462870] librenms-setup-start[1285]: PHP Warning:  Module "readline" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.466211] librenms-setup-start[1285]: PHP Warning:  Module "session" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.467856] librenms-setup-start[1285]: PHP Warning:  Module "SimpleXML" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.469298] librenms-setup-start[1285]: PHP Warning:  Module "sockets" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.470616] librenms-setup-start[1285]: PHP Warning:  Module "soap" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.471805] librenms-setup-start[1285]: PHP Warning:  Module "sodium" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.472999] librenms-setup-start[1285]: PHP Warning:  Module "sysvsem" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.485853] librenms-setup-start[1285]: PHP Warning:  Module "sqlite3" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.491311] librenms-setup-start[1285]: PHP Warning:  Module "tokenizer" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.493622] librenms-setup-start[1285]: PHP Warning:  Module "xmlreader" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.495551] librenms-setup-start[1285]: PHP Warning:  Module "xmlwriter" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.497847] librenms-setup-start[1285]: PHP Warning:  Module "zip" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.500665] librenms-setup-start[1285]: PHP Warning:  Module "zlib" is already loaded in Unknown on line 0
vm-test-run-librenms> librenms # [   41.501932] librenms-setup-start[1285]: PHP Warning:  Module "memcached" is already loaded in Unknown on line 0
```
