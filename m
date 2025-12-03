From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PHP: libxml is acting differently from upstream since PHP 8.4.14
Date: Wed, 03 Dec 2025 17:24:44 +0000
Message-ID: <467537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467537
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

I've been investigating an issue where text is mangled and got all the way here after I was not able to reproduce the bug in Windows. It seems you do some patching that causes bugs in PHP you are shipping, since PHP 8.4.14. Concretely, libxml in version nixos is shipping does not detect UTF-8 in some cases, but windows-1252. More is clear in reproducer steps below which prove which Nxpkgs versions are broken, correct and that upstream doesn't have such behaviour.

Context: https://github.com/FreshRSS/FreshRSS/pull/8279

### Steps to reproduce
```
gadelat@Kaby-Lake:~/ > cat php_test.php
<?php

$doc = new DOMDocument();
$doc->loadHTML(file_get_contents('https://www.npc.sk/aktuality'));
$doc->loadHTML($doc->saveHTML(), LIBXML_NOWARNING);

echo $doc->encoding;
gadelat@Kaby-Lake:~/ > # Upstream PHP 8.4.15 behaves correctly
gadelat@Kaby-Lake:~/ > podman run -it --mount=type=bind,source=php_test.php,target=/php_test.php docker.io/library/php:8.4.15-cli php -derror_reporting=0 php_test.php
utf-8%
gadelat@Kaby-Lake:~/ >  # Nix's PHP 8.4.15 is not behaving correctly
gadelat@Kaby-Lake:~/ > nix run nixpkgs#php -- -v
PHP 8.4.15 (cli) (built: Nov 18 2025 17:26:05) (NTS)
Copyright (c) The PHP Group
Zend Engine v4.4.15, Copyright (c) Zend Technologies
    with Zend OPcache v8.4.15, Copyright (c), by Zend Technologies
gadelat@Kaby-Lake:~/ > nix run nixpkgs#php php_test.php
windows-1252%
gadelat@Kaby-Lake:~/ >  # Last Nix's PHP behaving correctly is PHP 8.4.13
gadelat@Kaby-Lake:~/ > nix run github:nixos/nixpkgs/9fefb7cdc44667d1eaa639b271c59b3edeeea2bd#php -- -v
PHP 8.4.13 (cli) (built: Sep 23 2025 14:14:32) (NTS)
Copyright (c) The PHP Group
Zend Engine v4.4.13, Copyright (c) Zend Technologies
    with Zend OPcache v8.4.13, Copyright (c), by Zend Technologies
gadelat@Kaby-Lake:~/ > nix run github:nixos/nixpkgs/9fefb7cdc44667d1eaa639b271c59b3edeeea2bd#php php_test.php
utf-8%
gadelat@Kaby-Lake:~/ >
```
### Expected behaviour

utf-8 should be outputted

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 26.05 (Yarara), 26.05.20251127.2fad6ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/fqyqwsw82v7jr6ncgrrg7cama5sl577r-source`
 ```
### Notify maintainers

@NixOS/php

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467537
