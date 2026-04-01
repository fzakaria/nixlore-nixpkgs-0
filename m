From: "kontsevoye" <kontsevoye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php.extensions.grpc: broken mark for PHP 8.5 can be removed
Date: Wed, 01 Apr 2026 17:17:03 +0000
Message-ID: <505748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505748
X-GitHub-Login: kontsevoye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`pkgs/development/php-packages/grpc/default.nix` marks the PHP grpc extension as `broken` for PHP >= 8.5:

```nix
broken = lib.versionAtLeast php.version "8.5";
```

This was added because of [grpc/grpc#40242](https://github.com/grpc/grpc/issues/40242) — `zend_exception_get_default()` was removed in PHP 8.5.

## The fix is already in nixos-unstable

The fix landed in **grpc 1.78.0** (which nixos-unstable currently ships). The code now uses a version guard:

```c
#if PHP_VERSION_ID >= 80500
    zend_throw_exception(zend_ce_exception,
#else
    zend_throw_exception(zend_exception_get_default(TSRMLS_C),
#endif
```

Source: [grpc/grpc v1.78.0 src/php/ext/grpc/call.c](https://github.com/grpc/grpc/blob/v1.78.0/src/php/ext/grpc/call.c)

## Tested locally

Built and verified on PHP 8.5.4 with grpc 1.78.0 from nixos-unstable (with `broken` overridden to `false`):

```
$ php -m | grep grpc
grpc
$ php -r "echo phpversion('grpc');"
1.78.0
$ php -r "var_dump(class_exists('Grpc\ChannelCredentials'));"
bool(true)
$ php -r "\$ch = new Grpc\Channel('localhost:0', ['credentials' => Grpc\ChannelCredentials::createInsecure()]); \$ch->close(); echo 'OK';"
OK
```

## Proposed change

Remove the `broken` line and the unused `php` argument from `default.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505748
