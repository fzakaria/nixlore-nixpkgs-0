From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP: libxml is acting differently from upstream since PHP 8.4.14
Date: Thu, 04 Dec 2025 20:57:44 +0000
Message-ID: <467537.c3614293216@nixpkgs.nixlore.dev>
In-Reply-To: <467537@nixpkgs.nixlore.dev>
References: <467537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467537#issuecomment-3614293216
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it took a while to compile but I can confirm that the issue is in 'libxml2', versions above 2.14.6

Here is the output from latest PHP 8.4 + libxml2:2.14.6
```
./result/bin/php -v
PHP 8.4.15 (cli) (built: Nov 18 2025 17:26:05) (NTS)
Copyright (c) The PHP Group
Zend Engine v4.4.15, Copyright (c) Zend Technologies
    with Zend OPcache v8.4.15, Copyright (c), by Zend Technologies

./result/bin/php -i | grep libxml
libxml Version => 2.14.6
libxml
libxml2 Version => 2.14.6

./result/bin/php php_test.php 
utf-8
```
The libxml2 project is hosted here: https://gitlab.gnome.org/GNOME/libxml2
Changelog since 2.14.6: https://gitlab.gnome.org/GNOME/libxml2/-/compare/2.15...2.14

There are a couple of commits that mention encoding but I can't spot where this error originates
