From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/phpfpm: `php-fpm` silencing workers' log in stderr with php-fpm config `catch_workers_output = true`
Date: Sat, 31 Oct 2026 07:54:38 +0000
Message-ID: <581292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581292
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

See https://github.com/php/php-src/issues/25077

### Steps to reproduce
```nix
services.phpfpm.pools.test25077 = {
  user = "nobody";
  settings.catch_workers_output = true;
};
```
```sh
echo '<?php 1' > test.php
journalctl -n0 -fu phpfpm-test25077 &
SCRIPT_FILENAME=$PWD/test.php REQUEST_METHOD=GET nix shell nixpkgs#fcgi --command cgi-fcgi -bind -connect /run/phpfpm/test25077.sock |& cat /dev/null
```
### Expected behaviour

Background `journalctl` output new logs like
```
NOTICE: PHP message: PHP Parse error:  syntax error, unexpected end of file in /foo/bar/test.php on line 2
```
### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

php-fpm config `error_log = syslog` is set in
https://github.com/NixOS/nixpkgs/blob/dad186ef35cb7731b4309c1f5415c1e577e57c94/nixos/modules/services/web-servers/phpfpm/default.nix#L356-L359
that introduced in commit 562a8ca4a287fb88476496d663864f0746f34d2f of #1924, and can only be overwrite with `lib.mkForce`: https://github.com/NixOS/nixpkgs/blob/fd6b109ce87159cb0f3e902913c4482c07cdac66/nixos/modules/services/web-servers/phpfpm/default.nix#L238-L266

also in
https://github.com/NixOS/nixpkgs/blob/dad186ef35cb7731b4309c1f5415c1e577e57c94/pkgs/development/interpreters/php/service.nix#L154-L158
https://github.com/NixOS/nixpkgs/blob/dad186ef35cb7731b4309c1f5415c1e577e57c94/pkgs/development/interpreters/php/generic.nix#L419-L421
but I didn't find its usage beside `pkgs.php.passthru.services.default.imports`.

php-fpm config `catch_workers_output = yes` is currently set in 16 NixOS modules: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+catch_workers_output&type=code
```sh
$ git grep catch_workers_output # on 4e03afeea56fd9fd86ced423880fe261f564f593
nixos/modules/services/mail/roundcube.nix:        "catch_workers_output" = true;
nixos/modules/services/web-apps/baikal.nix:          "catch_workers_output" = 1;
nixos/modules/services/web-apps/engelsystem.nix:        "catch_workers_output" = true;
nixos/modules/services/web-apps/freescout.nix:        "catch_workers_output" = true;
nixos/modules/services/web-apps/freshrss.nix:            "catch_workers_output" = true;
nixos/modules/services/web-apps/grav.nix:            catch_workers_output = "yes";
nixos/modules/services/web-apps/grav.nix:          "catch_workers_output" = 1;
nixos/modules/services/web-apps/grocy.nix:        "catch_workers_output" = true;
nixos/modules/services/web-apps/grocy.nix:          "catch_workers_output" = true;
nixos/modules/services/web-apps/kanboard.nix:          "catch_workers_output" = true;
nixos/modules/services/web-apps/loops-server.nix:      "catch_workers_output" = true;
nixos/modules/services/web-apps/loops-server.nix:        "catch_workers_output" = "yes";
nixos/modules/services/web-apps/matomo.nix:            "catch_workers_output" = true;
nixos/modules/services/web-apps/movim.nix:          "catch_workers_output" = true;
nixos/modules/services/web-apps/movim.nix:          "catch_workers_output" = true;
nixos/modules/services/web-apps/nextcloud.nix:    catch_workers_output = "yes";
nixos/modules/services/web-apps/pixelfed.nix:      "catch_workers_output" = true;
nixos/modules/services/web-apps/pixelfed.nix:        "catch_workers_output" = "yes";
nixos/modules/services/web-apps/rss-bridge.nix:          "catch_workers_output" = 1;
nixos/modules/services/web-apps/selfoss.nix:          "catch_workers_output" = 1;
nixos/modules/services/web-apps/tt-rss.nix:          "catch_workers_output" = 1;
```
I suggest three ways to fix this:
1. Add the php-fpm option [`-O, --force-stderr` "Force output to stderr in nodaemonize even if stderr is not a TTY."](https://manned.org/man/php-fpm#:~:text=%2D%2Dforce%2Dstderr) to
   https://github.com/NixOS/nixpkgs/blob/732df89248174a66d109a11cd3b49f62ba846080/nixos/modules/services/web-servers/phpfpm/default.nix#L392
   for keeping the journald socket, that provided by systemd unit option `StandardError=journal` by default, instead of `/dev/null` as the `stderr` of php-fpm.

2. Explicitly set php (not php-fpm) config [`error_log`](https://www.php.net/manual/en/errorfunc.configuration.php#ini.error-log) to `syslog`, bypassing the whole php-fpm part.
   This also fixes the target of php-fpm config `error_log` won't contain any outputs of [`error_log()`](https://www.php.net/manual/en/function.error-log.php) (php function) after [`fastcgi_finish_request()`](https://www.php.net/manual/en/function.fastcgi-finish-request.php): https://stackoverflow.com/a/66695437/12576620 https://stackoverflow.com/q/54146293/12576620 https://github.com/php/php-src/issues/12486, but IDK how many usages are in the source of php related packages.
   Usages of php config `error_log = stderr`:
	https://github.com/NixOS/nixpkgs/blob/dad186ef35cb7731b4309c1f5415c1e577e57c94/nixos/modules/services/web-apps/matomo.nix#L276
	https://github.com/NixOS/nixpkgs/blob/dad186ef35cb7731b4309c1f5415c1e577e57c94/nixos/modules/services/web-apps/movim.nix#L825
	https://github.com/NixOS/nixpkgs/blob/dad186ef35cb7731b4309c1f5415c1e577e57c94/nixos/modules/services/web-apps/grocy.nix#L45
	https://github.com/NixOS/nixpkgs/blob/dad186ef35cb7731b4309c1f5415c1e577e57c94/nixos/modules/services/web-apps/loops-server.nix#L302
	https://github.com/NixOS/nixpkgs/blob/dad186ef35cb7731b4309c1f5415c1e577e57c94/nixos/modules/services/web-apps/kanboard.nix#L124
	https://github.com/NixOS/nixpkgs/blob/dad186ef35cb7731b4309c1f5415c1e577e57c94/nixos/modules/services/web-apps/engelsystem.nix#L127
   It seems all of them should be `/dev/stderr` as in #465979:
   https://github.com/NixOS/nixpkgs/blob/dad186ef35cb7731b4309c1f5415c1e577e57c94/nixos/modules/services/mail/roundcube.nix#L242
   There's also a usage of `error_log = syslog`:
    https://github.com/NixOS/nixpkgs/blob/dad186ef35cb7731b4309c1f5415c1e577e57c94/nixos/modules/services/web-apps/flarum.nix#L314
   and a occur of `settings.log_type = "syslog"` handled by php code(?):
    https://github.com/NixOS/nixpkgs/blob/dad186ef35cb7731b4309c1f5415c1e577e57c94/nixos/modules/services/web-apps/nextcloud.nix#L955-L966

3. Wait for upstream fixes https://github.com/php/php-src/issues/25077.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.11-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20261025.1f607aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.24.1) 2.35.3`
 - nixpkgs: `/nix/store/3kdyk85p180ya894a4qnq41h8hb5b2ig-source`

### Notify maintainers

@Ma27 @aanderse @piotrkwiecinski @talyz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581292
